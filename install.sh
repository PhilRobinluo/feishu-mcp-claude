#!/bin/bash

# Feishu MCP for Claude Desktop - Auto Installation Script
# 飞书 MCP Claude Desktop 自动安装脚本

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Banner
echo -e "${BLUE}"
echo "╔══════════════════════════════════════════════╗"
echo "║     Feishu MCP for Claude Desktop           ║"
echo "║     飞书 MCP Claude Desktop 安装工具         ║"
echo "╚══════════════════════════════════════════════╝"
echo -e "${NC}"

# Check dependencies
echo -e "${YELLOW}📋 检查环境依赖...${NC}"

# Check Node.js
if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ Node.js 未安装${NC}"
    echo "请先安装 Node.js: https://nodejs.org/"
    exit 1
fi
echo -e "${GREEN}✅ Node.js 已安装: $(node -v)${NC}"

# Check npm
if ! command -v npm &> /dev/null; then
    echo -e "${RED}❌ npm 未安装${NC}"
    exit 1
fi
echo -e "${GREEN}✅ npm 已安装: $(npm -v)${NC}"

# Check .env file
if [ ! -f .env ]; then
    echo -e "${YELLOW}⚠️  未找到 .env 文件，从模板创建...${NC}"
    cp .env.example .env
    echo -e "${RED}请编辑 .env 文件并填写你的凭证信息，然后重新运行此脚本${NC}"
    exit 1
fi

# Load environment variables
source .env

# Validate credentials
if [ -z "$FEISHU_APP_ID" ] || [[ "$FEISHU_APP_ID" == *"xxx"* ]]; then
    echo -e "${RED}❌ 请在 .env 文件中设置有效的 FEISHU_APP_ID${NC}"
    exit 1
fi

if [ -z "$FEISHU_APP_SECRET" ] || [[ "$FEISHU_APP_SECRET" == *"xxx"* ]]; then
    echo -e "${RED}❌ 请在 .env 文件中设置有效的 FEISHU_APP_SECRET${NC}"
    exit 1
fi

echo -e "${GREEN}✅ 凭证验证通过${NC}"

# Claude Desktop config path
CONFIG_DIR="$HOME/Library/Application Support/Claude"
CONFIG_FILE="$CONFIG_DIR/claude_desktop_config.json"

# Create config directory if not exists
if [ ! -d "$CONFIG_DIR" ]; then
    echo -e "${YELLOW}创建 Claude 配置目录...${NC}"
    mkdir -p "$CONFIG_DIR"
fi

# Backup existing config
if [ -f "$CONFIG_FILE" ]; then
    BACKUP_FILE="$CONFIG_FILE.backup.$(date +%Y%m%d_%H%M%S)"
    echo -e "${YELLOW}备份现有配置到: $BACKUP_FILE${NC}"
    cp "$CONFIG_FILE" "$BACKUP_FILE"
else
    echo -e "${YELLOW}创建新的配置文件...${NC}"
    echo '{"mcpServers": {}}' > "$CONFIG_FILE"
fi

# Authentication mode selection
echo ""
echo -e "${BLUE}请选择认证模式：${NC}"
echo "1) User Token 模式 (推荐 - 可访问所有个人文档)"
echo "2) OAuth 自动登录模式"
echo "3) 仅应用凭证模式 (功能受限)"
echo ""
read -p "请输入选项 (1/2/3) [默认: 1]: " auth_mode
auth_mode=${auth_mode:-1}

# Update Claude config based on auth mode
echo -e "${YELLOW}更新 Claude Desktop 配置...${NC}"

case $auth_mode in
    1)
        # User Token mode
        if [ -z "$FEISHU_USER_TOKEN" ] || [[ "$FEISHU_USER_TOKEN" == *"xxx"* ]]; then
            echo ""
            echo -e "${YELLOW}获取 User Token:${NC}"
            echo "1. 访问: https://open.feishu.cn/document/server-docs/docs/bitable-v1/app/create"
            echo "2. 点击页面右侧 '获取 Token' 按钮"
            echo "3. 复制 u- 开头的 token"
            echo ""
            read -p "请输入你的 User Token: " FEISHU_USER_TOKEN
            
            # Update .env file
            sed -i '' "s/FEISHU_USER_TOKEN=.*/FEISHU_USER_TOKEN=$FEISHU_USER_TOKEN/" .env
        fi
        
        # Update config using Python
        python3 << EOF
import json
import sys

try:
    with open('$CONFIG_FILE', 'r') as f:
        config = json.load(f)
except:
    config = {"mcpServers": {}}

if 'mcpServers' not in config:
    config['mcpServers'] = {}

config['mcpServers']['lark-official'] = {
    'command': 'npx',
    'args': [
        '-y',
        '@larksuiteoapi/lark-mcp',
        'mcp',
        '-a', '$FEISHU_APP_ID',
        '-s', '$FEISHU_APP_SECRET',
        '-u', '$FEISHU_USER_TOKEN'
    ]
}

with open('$CONFIG_FILE', 'w') as f:
    json.dump(config, f, indent=2, ensure_ascii=False)

print("✅ User Token 模式配置完成")
EOF
        ;;
        
    2)
        # OAuth mode
        python3 << EOF
import json

try:
    with open('$CONFIG_FILE', 'r') as f:
        config = json.load(f)
except:
    config = {"mcpServers": {}}

if 'mcpServers' not in config:
    config['mcpServers'] = {}

config['mcpServers']['lark-official'] = {
    'command': 'npx',
    'args': [
        '-y',
        '@larksuiteoapi/lark-mcp',
        'mcp',
        '-a', '$FEISHU_APP_ID',
        '-s', '$FEISHU_APP_SECRET',
        '--oauth',
        '--token-mode', 'user_access_token'
    ]
}

with open('$CONFIG_FILE', 'w') as f:
    json.dump(config, f, indent=2, ensure_ascii=False)

print("✅ OAuth 模式配置完成")
print("⚠️  首次使用需要在浏览器中登录授权")
print("请确保在飞书开放平台设置了 OAuth 重定向 URL: http://localhost:3000/callback")
EOF
        ;;
        
    3)
        # App only mode
        python3 << EOF
import json

try:
    with open('$CONFIG_FILE', 'r') as f:
        config = json.load(f)
except:
    config = {"mcpServers": {}}

if 'mcpServers' not in config:
    config['mcpServers'] = {}

config['mcpServers']['lark-official'] = {
    'command': 'npx',
    'args': [
        '-y',
        '@larksuiteoapi/lark-mcp',
        'mcp',
        '-a', '$FEISHU_APP_ID',
        '-s', '$FEISHU_APP_SECRET'
    ]
}

with open('$CONFIG_FILE', 'w') as f:
    json.dump(config, f, indent=2, ensure_ascii=False)

print("✅ 应用凭证模式配置完成")
print("⚠️  此模式功能受限，无法访问个人文档")
EOF
        ;;
        
    *)
        echo -e "${RED}❌ 无效的选项${NC}"
        exit 1
        ;;
esac

# Success message
echo ""
echo -e "${GREEN}════════════════════════════════════════════════${NC}"
echo -e "${GREEN}🎉 安装成功！${NC}"
echo -e "${GREEN}════════════════════════════════════════════════${NC}"
echo ""
echo -e "${BLUE}下一步操作：${NC}"
echo "1. 完全退出 Claude Desktop 应用"
echo "2. 重新打开 Claude Desktop"
echo "3. 在对话中测试飞书功能"
echo ""
echo -e "${BLUE}测试命令示例：${NC}"
echo "• '帮我列出最近的飞书文档'"
echo "• '查看我的多维表格'"
echo "• '在知识库中搜索内容'"
echo ""
echo -e "${YELLOW}提示：${NC}"
echo "• 配置文件位置: $CONFIG_FILE"
echo "• 如需修改配置，编辑 .env 后重新运行此脚本"
echo "• 查看日志: ~/Library/Logs/Claude/"
echo ""