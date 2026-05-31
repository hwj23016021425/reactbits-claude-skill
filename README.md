# ReactBits Skill for Claude Code

整合 [ReactBits.dev](https://reactbits.dev) 135+ 动画组件到 Claude Code 的 skill，支持网站搭建模式。

## 功能

- `/reactbits` — 进入交互模式
- 直接说"搜一个背景组件"、"加一个文字动画"即可
- **网站搭建模式**：说"帮我做网站"会主动询问风格/色系/功能需求，推荐并安装匹配组件
- 自动安装依赖、创建组件文件、集成到项目

## 依赖

需要安装 ReactBits MCP Server：

```bash
npm install -g reactbits-dev-mcp-server
```

## 安装

```bash
# 复制 skill 文件
cp -r .claude/skills/reactbits ~/.claude/skills/reactbits

# 全局 MCP 配置（所有项目生效）
cp .mcp.json ~/.claude/
```

## 使用

```
/reactbits 搜一个粒子背景
帮我做一个个人作品集网站
加一个文字模糊淡入效果到首页
```

## 前置 MCP JSON

创建 `~/.claude/.mcp.json`：

```json
{
  "mcpServers": {
    "reactbits": {
      "command": "npx",
      "args": ["reactbits-dev-mcp-server"]
    }
  }
}
```
