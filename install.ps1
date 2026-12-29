# Aurora Glass - 安装脚本（Windows）
# 用途：把本仓库作为 Millennium 主题复制到 <Steam>\millennium\themes\AuroraGlass\
# 只修改该主题目录，不触碰 Steam 其它文件。

param(
    [string]$SteamPath
)

$ErrorActionPreference = 'Stop'
$ThemeName = 'AuroraGlass'
$SourceDir = Split-Path -Parent $MyInvocation.MyCommand.Path

if (-not $SteamPath) {
    $candidates = @()

    $key = 'HKCU:\Software\Valve\Steam'
    if (Test-Path $key) {
        $p = (Get-ItemProperty $key -ErrorAction SilentlyContinue).SteamPath
        if ($p) { $candidates += $p }
    }

    $key32 = 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam'
    if (Test-Path $key32) {
        $p = (Get-ItemProperty $key32 -ErrorAction SilentlyContinue).InstallPath
        if ($p) { $candidates += $p }
    }

    $candidates += "$env:ProgramFiles (x86)\Steam"
    $candidates += "$env:ProgramFiles\Steam"

    $SteamPath = $candidates | Where-Object { $_ -and (Test-Path (Join-Path $_ 'steam.exe')) } | Select-Object -First 1
}

if (-not $SteamPath -or -not (Test-Path (Join-Path $SteamPath 'steam.exe'))) {
    Write-Host '未能自动找到 Steam 安装目录。' -ForegroundColor Yellow
    Write-Host '请用参数手动指定，例如：' -ForegroundColor Yellow
    Write-Host '  powershell -ExecutionPolicy Bypass -File .\install.ps1 -SteamPath "D:\Steam"' -ForegroundColor Yellow
    exit 1
}

$themesDir = Join-Path $SteamPath 'millennium\themes'
if (-not (Test-Path $themesDir)) {
    Write-Host "未找到主题目录：$themesDir" -ForegroundColor Yellow
    Write-Host '请先安装 Millennium（https://docs.steambrew.app/users/getting-started/installation），再运行本脚本。' -ForegroundColor Yellow
    exit 1
}

$target = Join-Path $themesDir $ThemeName
$backup = Join-Path $themesDir ($ThemeName + '.backup')

# 先备份旧主题再替换；失败也不会丢东西
if (Test-Path $target) {
    if (Test-Path $backup) { Remove-Item -LiteralPath $backup -Recurse -Force }
    Move-Item -LiteralPath $target -Destination $backup -Force
    Write-Host "已备份旧主题到：$backup"
}

New-Item -ItemType Directory -Path $target -Force | Out-Null
Copy-Item -LiteralPath (Join-Path $SourceDir '*') -Destination $target -Recurse -Force

Write-Host ''
Write-Host "已安装到：$target" -ForegroundColor Green
Write-Host '重启 Steam 后，在「设置 → 主题」里选择 Aurora Glass。' -ForegroundColor Green
