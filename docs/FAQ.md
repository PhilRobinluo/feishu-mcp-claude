# 常见问题 FAQ

## 认证相关

### Q: User Token 多久过期？
**A:** User Token 通常有效期为 2 小时。过期后需要重新获取。

### Q: 如何获取长期有效的 Token？
**A:** 建议使用 OAuth 模式，可以自动刷新 Token。

### Q: 为什么无法访问我的文档？
**A:** 请检查：
1. Token 是否过期
2. 应用是否有相应权限
3. 文档是否对应用开放

## 配置相关

### Q: 配置文件在哪里？
**A:** 
- macOS: `~/Library/Application Support/Claude/claude_desktop_config.json`
- Windows: `%APPDATA%\Claude\claude_desktop_config.json`
- Linux: `~/.config/Claude/claude_desktop_config.json`

### Q: 如何查看 Claude Desktop 日志？
**A:** 
- macOS: `~/Library/Logs/Claude/`
- 或在 Claude Desktop 中使用开发者工具

### Q: 配置后没有生效？
**A:** 
1. 确保完全退出 Claude Desktop（不是最小化）
2. 检查 JSON 格式是否正确
3. 确认凭证没有拼写错误

## 功能相关

### Q: 支持哪些飞书功能？
**A:** 
- ✅ 文档（读取、创建、编辑）
- ✅ 多维表格（读取、写入）
- ✅ 知识库（浏览、搜索）
- ✅ 云文档（列表、内容）
- ⚠️ 消息（需要额外权限）
- ⚠️ 日历（需要额外权限）

### Q: 可以批量操作文档吗？
**A:** 可以，但建议分批处理，避免触发 API 限流。

### Q: 如何提高访问速度？
**A:** 
1. 使用稳定的网络连接
2. 避免频繁大量请求
3. 缓存常用数据

## 错误排查

### Q: 出现 "Permission Denied" 错误
**A:** 
1. 检查应用权限设置
2. 确认 Token 类型正确（user_token vs app_token）
3. 验证资源访问权限

### Q: 出现 "Invalid Token" 错误
**A:** 
1. Token 可能已过期，重新获取
2. 检查 Token 格式（应以 `u-` 开头）
3. 确认复制完整，没有遗漏字符

### Q: 出现 "Rate Limit" 错误
**A:** 
1. 减少请求频率
2. 使用批量 API
3. 实现请求缓存

## 其他问题

### Q: 是否支持私有化部署的飞书？
**A:** 支持，需要在配置中指定自定义域名：
```json
"args": [
  "-y",
  "@larksuiteoapi/lark-mcp",
  "mcp",
  "-a", "APP_ID",
  "-s", "APP_SECRET",
  "-d", "https://your-domain.com"
]
```

### Q: 可以同时配置多个飞书账号吗？
**A:** 可以，在配置文件中添加多个 MCP 服务，使用不同的名称：
```json
"lark-account1": { ... },
"lark-account2": { ... }
```

### Q: 如何贡献代码？
**A:** 
1. Fork 项目
2. 创建功能分支
3. 提交 Pull Request
4. 等待 Review

## 联系支持

如果以上没有解决你的问题，请：
1. 查看 [GitHub Issues](https://github.com/yourusername/feishu-mcp-claude/issues)
2. 提交新的 Issue
3. 加入讨论群组