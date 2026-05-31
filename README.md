# ReactBits Claude Code Skill

整合 [ReactBits.dev](https://reactbits.dev) **135+ 动画 React 组件**到 Claude Code 的 AI 原生 skill。

**不只是搜索工具** — 它会在你做网站时主动询问需求（风格/色系/功能），推荐匹配组件，自动安装依赖并集成到项目中。

## 能干什么

```
你："帮我做一个个人作品集网站"

Claude：
  1. 你想要什么风格？（极简 / 科技感 / 暗黑炫酷 / 卡通可爱）
  2. 偏好什么主色调？
  3. 需要哪些页面？
  4. 有什么特别想要的效果？（3D 背景 / 粒子 / 滚动动画 / 卡片交互）

  → 根据你的回答推荐 3-5 个 ReactBits 组件
  → 你选好后自动安装并集成
```

## 安装

### 一键安装

**Windows (PowerShell):**
```powershell
git clone https://github.com/hwj23016021425/reactbits-claude-skill.git
cd reactbits-claude-skill
.\install.ps1
```

**macOS / Linux / WSL:**
```bash
git clone https://github.com/hwj23016021425/reactbits-claude-skill.git
cd reactbits-claude-skill
bash install.sh
```

### 手动安装

```bash
# 1. 安装 MCP 服务
npm install -g reactbits-dev-mcp-server

# 2. 复制 skill 文件
cp -r .claude/skills/reactbits ~/.claude/skills/reactbits

# 3. MCP 全局配置
cp .mcp.json ~/.claude/
```

重启 Claude Code 即可使用。

## 调用方式

| 方式 | 示例 |
|------|------|
| 斜杠命令 | `/reactbits` |
| 自然语言 | "搜一个粒子背景"、"帮我加个文字动画" |
| 网站搭建 | "帮我做一个产品落地页"（会主动询问需求） |

## 组件覆盖

| 分类 | 数量 | 典型组件 |
|------|------|----------|
| 文字动画 | 23 | BlurText, ShinyText, SplitText, ShuffleText |
| 动画 | 27 | ClickSpark, BlobCursor, FadeContent, Cubes |
| 组件 | 35 | Stack, FlowingMenu, GooeyNav, CircularGallery |
| 背景 | 35 | Dither, ColorBends, GridScan, PixelSnow, LiquidEther |

## 依赖

- [reactbits-dev-mcp-server](https://www.npmjs.com/package/reactbits-dev-mcp-server) — ReactBits MCP 服务
- Node.js ≥ 18, npm ≥ 9

## 项目结构

```
reactbits-claude-skill/
├── .mcp.json
├── install.sh             # Linux/macOS 一键安装
├── install.ps1            # Windows 一键安装
├── README.md
└── .claude/
    └── skills/
        └── reactbits/
            └── SKILL.md   # Skill 主文件
```

## License

MIT
