# =========================================================================
# 推送代码到 Gitee + GitHub
# 使用方法：右键 → 用 PowerShell 运行
# =========================================================================

Write-Host ""
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "   推送代码到 Gitee + GitHub" -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host ""

$siteDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $siteDir

Write-Host "当前目录: $(Get-Location)" -ForegroundColor Gray
Write-Host ""

# Step 1: 初始化 git（如果还没 init）
if (-not (Test-Path ".git")) {
    Write-Host "[1/3] 初始化 Git..." -ForegroundColor Yellow
    git init -b main
    git config user.name "Raymond-Bian"
    git config user.email "309747344+Raymond-Bian@users.noreply.github.com"
    git add .
    git commit -m "feat: 苏州星际智能科技有限公司官网 V1"
    Write-Host "✓ Git 初始化完成" -ForegroundColor Green
} else {
    Write-Host "[1/3] Git 仓库已存在" -ForegroundColor Green
}

# Step 2: 配置远程仓库
Write-Host ""
Write-Host "[2/3] 配置远程仓库..." -ForegroundColor Yellow

$remotes = git remote 2>&1

if ($remotes -match "gitee") {
    git remote set-url gitee https://gitee.com/Raymond-bian/interstellar-website.git
} else {
    git remote add gitee https://gitee.com/Raymond-bian/interstellar-website.git
}

if ($remotes -match "origin") {
    git remote set-url origin https://github.com/Raymond-Bian/interstellar-website.git
} else {
    git remote add origin https://github.com/Raymond-Bian/interstellar-website.git
}

git remote -v
Write-Host "✓ 远程仓库配置完成" -ForegroundColor Green

# Step 3: 推送
Write-Host ""
Write-Host "[3/3] 推送到 Gitee..." -ForegroundColor Yellow
Write-Host "（首次推送会弹出认证窗口，请输入 Gitee 账号密码）" -ForegroundColor DarkGray

git push -u gitee main 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "✗ 推送到 Gitee 失败" -ForegroundColor Red
    Write-Host "可能原因：认证失败。请确保在弹出的窗口中输入正确的 Gitee 密码。" -ForegroundColor Yellow
    Read-Host "按回车键退出"
    exit 1
}
Write-Host "✓ 推送到 Gitee 成功" -ForegroundColor Green

Write-Host ""
Write-Host "[附加] 推送到 GitHub..." -ForegroundColor Yellow
git push -u origin main 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ 推送到 GitHub 成功" -ForegroundColor Green
}

Write-Host ""
Write-Host "=============================================" -ForegroundColor Green
Write-Host "   ✓ 推送完成！" -ForegroundColor Green
Write-Host "=============================================" -ForegroundColor Green
Write-Host ""
Write-Host "下一步：启用 Gitee Pages" -ForegroundColor Cyan
Write-Host "1. 打开 https://gitee.com/Raymond-bian/interstellar-website/pages" -ForegroundColor White
Write-Host "2. 选择 main 分支，目录 / ，点击启动" -ForegroundColor White
Write-Host "3. 等待 1-3 分钟部署完成" -ForegroundColor White
Write-Host ""
Read-Host "按回车键打开 Gitee Pages 设置页面"
Start-Process "https://gitee.com/Raymond-bian/interstellar-website/pages"
