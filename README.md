# Feishu MCP for Claude Desktop 🚀

[English](#english) | [中文](#中文)

<div align="center">
  <img src="https://img.shields.io/badge/Feishu-00CED1?style=for-the-badge&logo=feishu&logoColor=white" />
  <img src="https://img.shields.io/badge/Claude-5856D6?style=for-the-badge&logo=anthropic&logoColor=white" />
  <img src="https://img.shields.io/badge/MCP-FF6B6B?style=for-the-badge&logo=protocol&logoColor=white" />
</div>

## 中文

### 🎯 项目简介

这是一个帮助你在 Claude Desktop 中集成飞书功能的配置工具。通过 MCP（Model Context Protocol）协议，让 Claude 能够直接访问和操作你的飞书文档、多维表格和知识库。

### ✨ 功能特性

- 📄 **文档管理**：读取、创建、编辑飞书文档
- 📊 **多维表格**：访问和操作多维表格数据
- 📚 **知识库**：浏览和管理知识库内容
- 🔐 **安全认证**：支持 User Token 和 OAuth 认证
- ⚡ **即插即用**：一键配置，快速启动

### 📋 前置要求

1. **Claude Desktop** - [下载地址](https://claude.ai/download)
2. **Node.js** (v16+) - [下载地址](https://nodejs.org/)
3. **飞书开放平台账号** - [注册地址](https://open.feishu.cn)

### 🚀 快速开始

#### 第 1 步：创建飞书应用

1. 访问 [飞书开放平台](https://open.feishu.cn)
2. 创建新应用或使用现有应用
3. 获取 `App ID` 和 `App Secret`
4. 配置应用权限（文档、表格、知识库等）

#### 第 2 步：获取 User Token

1. 访问 [API 调试页面](https://open.feishu.cn/document/server-docs/docs/bitable-v1/app/create)
2. 点击页面右侧 "获取 Token" 按钮
3. 复制以 `u-` 开头的 token

#### 第 3 步：克隆项目

```bash
git clone https://github.com/yourusername/feishu-mcp-claude.git
cd feishu-mcp-claude
```

#### 第 4 步：配置凭证

编辑 `.env.example` 文件并重命名为 `.env`：

```bash
cp .env.example .env
```

填写你的凭证：
```env
FEISHU_APP_ID=cli_xxxxxxxxxxxxx
FEISHU_APP_SECRET=xxxxxxxxxxxxxxxxxxxxxx
FEISHU_USER_TOKEN=u-xxxxxxxxxxxxxxxxxxxxxx
```

#### 第 5 步：运行安装脚本

```bash
chmod +x install.sh
./install.sh
```

脚本会自动：
- 检查环境依赖
- 配置 Claude Desktop
- 备份原有配置
- 添加飞书 MCP 服务

#### 第 6 步：重启 Claude Desktop

完全退出并重新打开 Claude Desktop 应用。

### 🎮 使用示例

在 Claude Desktop 中尝试以下对话：

```
你："帮我列出最近的飞书文档"
你："创建一个新的项目计划文档"
你："读取我的 OKR 多维表格"
你："在知识库中搜索产品规范"
```

### 🔧 配置选项

#### 认证模式

1. **User Token 模式**（推荐）
   - 最简单的配置方式
   - 可访问个人所有文档
   - Token 需要定期更新

2. **OAuth 模式**
   - 自动登录授权
   - 需配置回调 URL
   - 适合长期使用

3. **App Token 模式**
   - 仅访问应用权限内容
   - 功能受限

### 📝 配置文件说明

```
feishu-mcp-claude/
├── .env.example        # 环境变量示例
├── install.sh          # 自动安装脚本
├── setup.sh           # 手动配置脚本
├── config/
│   ├── claude.json    # Claude 配置模板
│   └── permissions.md # 权限配置说明
├── docs/
│   ├── FAQ.md         # 常见问题
│   └── API.md         # API 使用说明
└── README.md          # 本文档
```

### 🐛 故障排除

#### Token 过期
- 重新获取 User Token
- 更新 `.env` 文件
- 重新运行 `./install.sh`

#### 无法访问文档
- 检查应用权限设置
- 确认 Token 有效性
- 查看 Claude Desktop 日志

#### 配置未生效
- 确保完全重启 Claude Desktop
- 检查配置文件路径
- 验证 JSON 格式正确

### 🤝 贡献指南

欢迎提交 Issue 和 Pull Request！

1. Fork 本项目
2. 创建功能分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 提交 Pull Request

### 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情

### 🙏 致谢

- [飞书开放平台](https://open.feishu.cn)
- [Claude Desktop](https://claude.ai)
- [@larksuiteoapi/lark-mcp](https://www.npmjs.com/package/@larksuiteoapi/lark-mcp)

---

## English

### 🎯 Project Overview

A configuration tool that integrates Feishu (Lark) functionality into Claude Desktop. Through the MCP (Model Context Protocol), Claude can directly access and operate your Feishu documents, spreadsheets, and knowledge base.

### ✨ Features

- 📄 **Document Management**: Read, create, and edit Feishu documents
- 📊 **Spreadsheets**: Access and manipulate multidimensional table data
- 📚 **Knowledge Base**: Browse and manage wiki content
- 🔐 **Secure Authentication**: Supports User Token and OAuth
- ⚡ **Plug and Play**: One-click configuration

### 📋 Prerequisites

1. **Claude Desktop** - [Download](https://claude.ai/download)
2. **Node.js** (v16+) - [Download](https://nodejs.org/)
3. **Feishu Open Platform Account** - [Register](https://open.feishu.cn)

### 🚀 Quick Start

#### Step 1: Create Feishu Application

1. Visit [Feishu Open Platform](https://open.feishu.cn)
2. Create a new application
3. Get `App ID` and `App Secret`
4. Configure permissions

#### Step 2: Get User Token

1. Visit [API Debug Page](https://open.feishu.cn/document/server-docs/docs/bitable-v1/app/create)
2. Click "Get Token" button
3. Copy the token starting with `u-`

#### Step 3: Clone Repository

```bash
git clone https://github.com/yourusername/feishu-mcp-claude.git
cd feishu-mcp-claude
```

#### Step 4: Configure Credentials

```bash
cp .env.example .env
# Edit .env with your credentials
```

#### Step 5: Run Installation

```bash
chmod +x install.sh
./install.sh
```

#### Step 6: Restart Claude Desktop

Completely quit and reopen Claude Desktop.

### 📄 License

MIT License - see [LICENSE](LICENSE) for details

### 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

### 🙏 Acknowledgments

- [Feishu Open Platform](https://open.feishu.cn)
- [Claude Desktop](https://claude.ai)
- [Lark MCP Official Package](https://www.npmjs.com/package/@larksuiteoapi/lark-mcp)