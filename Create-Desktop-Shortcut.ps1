<#
.SYNOPSIS
    NextTest Desktop Shortcut Creator
.DESCRIPTION
    Creates a desktop shortcut with the official NextTest Studio icon.
#>

$scriptDir = $PSScriptRoot
if (-not $scriptDir) { $scriptDir = Get-Location }

$desktopPath = [Environment]::GetFolderPath("Desktop")
$shortcutPath = Join-Path $desktopPath "NextTest Studio.lnk"
$targetBat = Join-Path $scriptDir "NextTest.bat"
$iconFile = Join-Path $scriptDir "nexttest-desktop.ico"
if (-not (Test-Path $iconFile)) {
    $iconFile = Join-Path $scriptDir "nexttest.ico"
}

$wsh = New-Object -ComObject WScript.Shell
$shortcut = $wsh.CreateShortcut($shortcutPath)
$shortcut.TargetPath = $targetBat
$shortcut.WorkingDirectory = $scriptDir
$shortcut.Description = "NextTest Enterprise Test Automation Studio"
if (Test-Path $iconFile) {
    $shortcut.IconLocation = "$iconFile,0"
}
$shortcut.Save()

Write-Host " [OK] Desktop shortcut created at: $shortcutPath" -ForegroundColor Green
Write-Host "      Target: $targetBat" -ForegroundColor Cyan
Write-Host "      Icon:   $iconFile" -ForegroundColor Cyan
