param(
  [ValidateSet("v2", "v1")]
  [string]$Version = "v2",
  [string]$TargetRoot = ""
)

$ErrorActionPreference = "Stop"

# Determine repository root (parent of scripts/)
$RepoRoot = Split-Path -Parent $PSScriptRoot
$LatestSrc = Join-Path $RepoRoot "index.html"
$V2Src = Join-Path $RepoRoot "versions\v2-2026-12-07-lmciyu.html"
$V1Src = Join-Path $RepoRoot "versions\v1-2026-12-06-shiguangciyu.html"
if (-not (Test-Path $LatestSrc)) { $LatestSrc = $V2Src }
if (-not (Test-Path $V2Src)) { $V2Src = $LatestSrc }

if (-not (Test-Path $LatestSrc)) { throw "Missing latest HTML file at $LatestSrc" }
if (-not (Test-Path $V1Src)) { throw "Missing v1 HTML file at $V1Src" }

# Pick target root: prefer D:\Apps if D:\ exists, else %USERPROFILE%\Apps
if ([string]::IsNullOrWhiteSpace($TargetRoot)) {
  if (Test-Path "D:\") {
    $TargetRoot = "D:\Apps"
  } else {
    $TargetRoot = Join-Path $env:USERPROFILE "Apps"
  }
}

$ActiveDir  = Join-Path $TargetRoot "shiguangciyu"
$ArchiveDir = Join-Path $TargetRoot "shiguangciyu_全部版本"

New-Item -ItemType Directory -Force -Path $ActiveDir | Out-Null
New-Item -ItemType Directory -Force -Path $ArchiveDir | Out-Null

# 1. Copy full version archive
$ArchV1 = Join-Path $ArchiveDir "版本1_初版_2026-12-06.html"
$ArchV2 = Join-Path $ArchiveDir "版本2_最新体验版_2026-12-07.html"
$ArchCur = Join-Path $ArchiveDir "当前部署版_最新体验版.html"

Copy-Item -Force -Path $V1Src -Destination $ArchV1
Copy-Item -Force -Path $V2Src -Destination $ArchV2

$ActiveSrc = if ($Version -eq "v1") { $V1Src } else { $LatestSrc }
Copy-Item -Force -Path $ActiveSrc -Destination $ArchCur

# Copy README for reference
$ReadmeSrc = Join-Path $RepoRoot "README.md"
if (Test-Path $ReadmeSrc) {
  Copy-Item -Force -Path $ReadmeSrc -Destination (Join-Path $ArchiveDir "README.md")
}

# 2. Deploy active HTML
$ActiveHtml = Join-Path $ActiveDir "拾光词屿.html"
Copy-Item -Force -Path $ActiveSrc -Destination $ActiveHtml

# 3. Create Desktop shortcut: 拾光词屿.lnk
$Desktop = [Environment]::GetFolderPath("Desktop")
$LnkPath = Join-Path $Desktop "拾光词屿.lnk"
$Wsh = New-Object -ComObject WScript.Shell
$Sc = $Wsh.CreateShortcut($LnkPath)
$Sc.TargetPath = $ActiveHtml
$Sc.WorkingDirectory = $ActiveDir
$Sc.Description = "拾光词屿 · WORDS & STARS（离线版）"
$Sc.Save()

Write-Host ""
Write-Host "✅ 拾光词屿复刻安装完成！" -ForegroundColor Green
Write-Host "  • 当前运行版本 ($Version): $ActiveHtml"
Write-Host "  • 历史全部版本留底:       $ArchiveDir"
Write-Host "  • 桌面快捷方式:           $LnkPath"
Write-Host ""
Write-Host "直接双击桌面「拾光词屿」快捷方式即可在浏览器中打开使用。"
