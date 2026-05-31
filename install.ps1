# ReactBits Claude Code Skill — Windows Installer
# 一键安装：PowerShell 运行此脚本即可

Write-Host "=== ReactBits Claude Code Skill 安装 ===" -ForegroundColor Cyan

# 1. Install MCP server globally
Write-Host "[1/3] 安装 ReactBits MCP Server..." -ForegroundColor Yellow
npm install -g reactbits-dev-mcp-server
if ($LASTEXITCODE -ne 0) {
    Write-Host "MCP 安装失败，请检查 npm 是否已安装" -ForegroundColor Red
    exit 1
}

# 2. Copy skill to user directory
Write-Host "[2/3] 安装 Skill 文件..." -ForegroundColor Yellow
$skillDest = "$env:USERPROFILE\.claude\skills\reactbits"
New-Item -ItemType Directory -Force -Path $skillDest | Out-Null
Copy-Item -Force ".\\.claude\\skills\\reactbits\\SKILL.md" "$skillDest\\SKILL.md"

# 3. Copy MCP config
Write-Host "[3/3] 配置全局 MCP..." -ForegroundColor Yellow
$mcpDest = "$env:USERPROFILE\.claude\.mcp.json"
if (Test-Path $mcpDest) {
    Write-Host "  已有 .mcp.json，跳过（不会覆盖）" -ForegroundColor Gray
} else {
    Copy-Item ".\\\.mcp.json" $mcpDest
    Write-Host "  已创建 ~/.claude/.mcp.json" -ForegroundColor Green
}

Write-Host ""
Write-Host "=== 安装完成！===" -ForegroundColor Green
Write-Host "重启 Claude Code 后，输入 /reactbits 或直接说「搜一个背景组件」即可使用" -ForegroundColor White
Write-Host "GitHub: https://github.com/hwj23016021425/reactbits-claude-skill" -ForegroundColor Gray
