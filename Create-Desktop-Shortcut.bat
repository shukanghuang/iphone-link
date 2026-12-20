@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

echo ======================================================================
echo   iPhone Link - 创建桌面和开始菜单快捷方式
echo ======================================================================
echo.

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$currDir = (Get-Location).Path; " ^
  "Get-ChildItem -LiteralPath $currDir -Recurse -File -ErrorAction SilentlyContinue | Unblock-File -ErrorAction SilentlyContinue; " ^
  "$ws = New-Object -ComObject WScript.Shell; " ^
  "$exeCandidate = Join-Path $currDir 'iPhone Link.exe'; " ^
  "if (Test-Path $exeCandidate) { $target = $exeCandidate } else { $target = Join-Path $currDir 'iPhone Link.bat' }; " ^
  "$icon = Join-Path $currDir 'assets\iphone_link.ico'; " ^
  "if (-not (Test-Path $icon)) { $icon = Join-Path $currDir 'packaging\pane.ico' }; " ^
  "$desktop = [Environment]::GetFolderPath('Desktop'); " ^
  "$startMenu = [Environment]::GetFolderPath('Programs'); " ^
  "$deskLnk = Join-Path $desktop 'iPhone Link.lnk'; " ^
  "$scDesk = $ws.CreateShortcut($deskLnk); " ^
  "$scDesk.TargetPath = $target; " ^
  "$scDesk.WorkingDirectory = $currDir; " ^
  "$scDesk.IconLocation = $icon; " ^
  "$scDesk.Description = 'iPhone Link - Windows 原生 iPhone 投屏与控制'; " ^
  "$scDesk.Save(); " ^
  "Write-Host '[OK] 已创建桌面快捷方式:' $deskLnk '->' $target -ForegroundColor Green; " ^
  "$startLnk = Join-Path $startMenu 'iPhone Link.lnk'; " ^
  "$scStart = $ws.CreateShortcut($startLnk); " ^
  "$scStart.TargetPath = $target; " ^
  "$scStart.WorkingDirectory = $currDir; " ^
  "$scStart.IconLocation = $icon; " ^
  "$scStart.Description = 'iPhone Link - Windows 原生 iPhone 投屏与控制'; " ^
  "$scStart.Save(); " ^
  "Write-Host '[OK] 已创建开始菜单快捷方式:' $startLnk '->' $target -ForegroundColor Green;"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ======================================================================
    echo   [成功] 已创建 "iPhone Link" 快捷方式（含原生图标）
    echo   位于您的 Windows 桌面和开始菜单！
    echo ======================================================================
) else (
    echo.
    echo [错误] 创建快捷方式失败，请确认 PowerShell 访问权限正常。
)

echo.
pause
endlocal
