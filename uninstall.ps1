# Aurora Glass - 卸载脚本（Windows）
# 只删除 <Steam>\millennium\themes\AuroraGlass\ 这一个目录。

param(
    [string]$SteamPath
)

$ErrorActionPreference = 'Stop'
$ThemeName = 'AuroraGlass'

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

if (-not $SteamPath) {
    Write-Host '未能自动找到 Steam 安装目录，请用 -SteamPath 手动指定。' -ForegroundColor Yellow
    exit 1
}

$target = Join-Path $SteamPath "millennium\themes\$ThemeName"
if (-not (Test-Path $target)) {
    Write-Host "主题目录不存在（可能已经卸载）：$target" -ForegroundColor Yellow
    exit 0
}

Remove-Item -LiteralPath $target -Recurse -Force
Write-Host "已移除：$target" -ForegroundColor Green
Write-Host '该操作不会修改 Steam 其它文件。' -ForegroundColor Green
