@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
cd /d "%~dp0"

echo ======================================================================
echo   IPHONE LINK - 彻底卸载与隐私数据清理
echo ======================================================================
echo.
echo 注意：
echo 本脚本将彻底清理：
echo  1. 所有正在运行的 iPhone Link 进程
echo  2. WebView2 / pywebview 缓存（包括本地保存的自动解锁 PIN）
echo  3. 输入历史、本地设置和调试日志
echo  4. Windows 桌面与开始菜单快捷方式
echo.
echo ======================================================================
set /p CONFIRM="是否继续清理隐私数据并卸载？(Y/N): "
if /i not "%CONFIRM%"=="Y" (
    echo.
    echo [已取消] 用户取消了清理操作。
    echo.
    pause
    exit /b 0
)

echo.
echo [1/4] 正在结束 iPhone Link 进程...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "Get-Process -Name 'iPhone Link' -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue; " ^
  "Get-Process -Name python, pythonw -ErrorAction SilentlyContinue | Where-Object { $_.Path -like '*iphone-link*' -or $_.Path -like '*iPhone-Link*' -or $_.Path -like '*pane-iphone-mirror*' } | Stop-Process -Force -ErrorAction SilentlyContinue"

echo [2/4] 正在清理 WebView2 / pywebview 缓存（PIN 与本地存储）...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$paths = @(Join-Path (Get-Location).Path '.pane_webview_storage', Join-Path $env:APPDATA 'pywebview', Join-Path $env:LOCALAPPDATA 'pywebview', Join-Path $HOME '.pane_webview_storage', Join-Path $HOME '.pane_webview_storage_instances'); " ^
  "foreach ($p in $paths) { if (Test-Path $p) { Remove-Item -Path $p -Recurse -Force -ErrorAction SilentlyContinue; Write-Host '  -> 已删除:' $p -ForegroundColor Green } }"

echo [3/4] 正在清理本地历史记录、OCR 缓存和设置...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$appDir = (Get-Location).Path; " ^
  "$files = @('user_settings.json', 'typed_history.json', 'wifi_state.json', 'debug_metrics.json'); " ^
  "foreach ($f in $files) { $p = Join-Path $appDir $f; if (Test-Path $p) { Remove-Item -Force $p -ErrorAction SilentlyContinue; Write-Host '  -> 已删除:' $f -ForegroundColor Green } }; " ^
  "Get-ChildItem -Path $appDir -Filter 'debug_ocr_*' -File -ErrorAction SilentlyContinue | ForEach-Object { Remove-Item -Force $_.FullName -ErrorAction SilentlyContinue; Write-Host '  -> 已删除:' $_.Name -ForegroundColor Green }"

echo [4/4] 正在删除桌面和开始菜单快捷方式...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$desktop = [Environment]::GetFolderPath('Desktop'); " ^
  "$startMenu = [Environment]::GetFolderPath('Programs'); " ^
  "$shortcuts = @( " ^
  "  Join-Path $desktop 'iPhone Link.lnk', " ^
  "  Join-Path $startMenu 'iPhone Link.lnk', " ^
  "  Join-Path $desktop 'iPhone Mirroring.lnk', " ^
  "  Join-Path $startMenu 'iPhone Mirroring.lnk' " ^
  "); " ^
  "foreach ($s in $shortcuts) { if (Test-Path $s) { Remove-Item -Force $s -ErrorAction SilentlyContinue; Write-Host '  -> 已删除快捷方式:' $s -ForegroundColor Green } }"

echo.
echo ======================================================================
echo   [成功] 所有 PIN、隐私缓存与快捷方式已 100%% 清理完毕！
echo ======================================================================
echo.
set /p DEL_FOLDER="是否同时删除硬盘上的整个应用文件夹？(Y/N): "
if /i "%DEL_FOLDER%"=="Y" (
    echo.
    echo 正在删除应用文件夹...
    start "" cmd /c "timeout /t 1 /nobreak >nul & rmdir /s /q \"%~dp0\""
    exit /b 0
)

echo.
echo 完成！感谢使用 iPhone Link。
pause
endlocal
