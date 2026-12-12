# =========================================================================
# 星际智能官网 - Vercel 一键部署脚本
# 使用方法：右键 → 用 PowerShell 运行
# =========================================================================

Write-Host ""
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "   苏州星际智能科技 - Vercel 部署" -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: 检查 Vercel CLI
Write-Host "[1/3] 检查 Vercel CLI..." -ForegroundColor Yellow
if (-not (Get-Command vercel -ErrorAction SilentlyContinue)) {
    Write-Host "未检测到 vercel CLI，正在安装..." -ForegroundColor Yellow
    npm.cmd install -g vercel
    if ($LASTEXITCODE -ne 0) {
        Write-Host "安装失败，请先安装 Node.js: https://nodejs.org" -ForegroundColor Red
        Read-Host "按回车键退出"
        exit 1
    }
}
vercel --version
Write-Host "✓ Vercel CLI 就绪" -ForegroundColor Green

# Step 2: 登录检查
Write-Host ""
Write-Host "[2/3] 检查登录状态..." -ForegroundColor Yellow
$whoami = vercel whoami 2>&1
if ($whoami -match "Logged out") {
    Write-Host "需要登录 Vercel，请在浏览器中完成授权..." -ForegroundColor Yellow
    vercel login
    if ($LASTEXITCODE -ne 0) {
        Write-Host "登录失败" -ForegroundColor Red
        Read-Host "按回车键退出"
        exit 1
    }
}
Write-Host "✓ 已登录" -ForegroundColor Green

# Step 3: 部署
Write-Host ""
Write-Host "[3/3] 部署到 Vercel..." -ForegroundColor Yellow
$siteDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $siteDir
Write-Host "部署目录: $siteDir" -ForegroundColor Gray
Write-Host ""

vercel --yes --prod
if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "✗ 部署失败" -ForegroundColor Red
    Read-Host "按回车键退出"
    exit 1
}

Write-Host ""
Write-Host "=============================================" -ForegroundColor Green
Write-Host "   ✓ 部署成功！" -ForegroundColor Green
Write-Host "=============================================" -ForegroundColor Green
Write-Host ""
Write-Host "下一步：绑定域名 interstellar.net.cn" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. 打开 https://vercel.com/dashboard" -ForegroundColor White
Write-Host "2. 进入项目 → Settings → Domains" -ForegroundColor White
Write-Host "3. 添加域名 interstellar.net.cn" -ForegroundColor White
Write-Host "4. 在域名服务商处添加 DNS 记录：" -ForegroundColor White
Write-Host "   A     @       76.76.21.21" -ForegroundColor Yellow
Write-Host "   CNAME www     cname.vercel-dns.com" -ForegroundColor Yellow
Write-Host "5. 等待 5-30 分钟生效" -ForegroundColor White
Write-Host ""
Read-Host "按回车键打开 Vercel Dashboard"
Start-Process "https://vercel.com/dashboard"
