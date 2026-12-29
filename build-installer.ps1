# Aurora Glass - 构建 Windows 一键安装/还原 exe
# 需要 .NET Framework 4.x 自带的 csc.exe（Windows 10/11 默认存在）
# 用法：powershell -ExecutionPolicy Bypass -File .\build-installer.ps1

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$src = Join-Path $root 'installer-src\AuroraGlass.cs'
$outDir = Join-Path $root 'installer'
$payload = Join-Path $outDir 'AuroraGlass.theme.zip'
$exe = Join-Path $outDir 'AuroraGlass-Installer.exe'

New-Item -ItemType Directory -Path $outDir -Force | Out-Null

# 1) 把主题本体打包成内嵌资源（排除安装器自身与 .preview）
$stage = Join-Path $outDir '_stage'
if (Test-Path $stage) { Remove-Item $stage -Recurse -Force }
New-Item -ItemType Directory -Path $stage | Out-Null

$include = @(
    'skin.json', 'colors.css', 'libraryroot.custom.css', 'libraryroot.custom.js',
    'aurora-motion.css', 'backdrop.css', 'preview.html', 'README.md', 'LICENSE', '.gitignore'
)
foreach ($f in $include) {
    $p = Join-Path $root $f
    if (Test-Path $p) { Copy-Item $p (Join-Path $stage $f) -Force }
}
$assets = Join-Path $root 'assets'
if (Test-Path $assets) {
    New-Item -ItemType Directory -Path (Join-Path $stage 'assets') -Force | Out-Null
    Copy-Item (Join-Path $assets '*') (Join-Path $stage 'assets') -Force
}

if (Test-Path $payload) { Remove-Item $payload -Force }
Compress-Archive -Path (Join-Path $stage '*') -DestinationPath $payload -CompressionLevel Optimal
Remove-Item $stage -Recurse -Force

# 2) 找到 csc.exe
$csc = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
if (-not (Test-Path $csc)) {
    $csc = Join-Path $env:WINDIR 'Microsoft.NET\Framework\v4.0.30319\csc.exe'
}
if (-not (Test-Path $csc)) {
    throw '找不到 .NET Framework 的 csc.exe，无法编译。请确认系统装过 .NET Framework 4.x。'
}

# 3) 编译：把主题 zip 作为托管资源嵌入
$argsList = @(
    '/nologo',
    '/target:winexe',
    '/platform:anycpu',
    '/optimize+',
    "/out:$exe",
    '/reference:System.Windows.Forms.dll',
    '/reference:System.Drawing.dll',
    '/reference:System.IO.Compression.dll',
    '/reference:System.IO.Compression.FileSystem.dll',
    "/resource:$payload,AuroraGlass.theme.zip",
    $src
)

$out = & $csc @argsList 2>&1
if ($LASTEXITCODE -ne 0) {
    $out | ForEach-Object { Write-Host $_ }
    throw 'csc 编译失败'
}

Write-Host "已生成：$exe"
Write-Host "主题包：$payload"
Write-Host "大小：$([math]::Round((Get-Item $exe).Length / 1KB, 1)) KB"
