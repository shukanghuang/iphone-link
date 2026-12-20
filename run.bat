@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
cd /d "%~dp0"

:: Auto-Unblock NTFS Zone.Identifier streams from downloaded ZIP archives (Tahap 114)
set "COMPlus_LoadFromRemoteSources=1"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$r=(Get-Location).Path; $s=@((Join-Path $r 'iPhone Link.exe'),(Join-Path $r 'iPhone Link.bat'),(Join-Path $r 'run.bat'),(Join-Path $r '_internal\pythonnet\runtime\Python.Runtime.dll'),(Join-Path $r 'handset\ocr_extractor.ps1')); if (Get-Item -LiteralPath $s -Stream Zone.Identifier -ErrorAction SilentlyContinue) { Get-ChildItem -LiteralPath $r -Recurse -File -ErrorAction SilentlyContinue | Unblock-File -ErrorAction SilentlyContinue }" >nul 2>&1

set "WEBVIEW2_ADDITIONAL_BROWSER_ARGUMENTS=--enable-features=PlatformHEVCDecoderSupport"
set "WEBVIEW2_DEFAULT_BACKGROUND_COLOR=0"
title iPhone Link - Native iPhone Mirroring for Windows 11

echo ==============================================================
echo   iPhone Link - Native iPhone Mirroring for Windows 11
echo ==============================================================
echo.

:: Check if local venv is ready with webview & pymobiledevice3
if exist "%~dp0venv\Scripts\python.exe" (
    "%~dp0venv\Scripts\python.exe" -c "import webview, pymobiledevice3" >nul 2>&1
    if !ERRORLEVEL! EQU 0 goto :RUN_APP
)

:: Check if standalone EXE exists and venv is not ready
if exist "%~dp0iPhone Link.exe" (
    echo 正在打开 iPhone Link 独立版...
    start "" "%~dp0iPhone Link.exe"
    endlocal
    exit /b 0
)

echo ==============================================================
echo   iPhone Link - 首次自动配置（仅需一次）
echo ==============================================================
echo [1/3] 正在检查 Windows 上的 Python 环境...

set "SYS_PY="
for %%M in (3.12 3.11 3.13 3.10) do (
    if not defined SYS_PY (
        py -%%M -c "import sys; raise SystemExit(0)" >nul 2>&1
        if !ERRORLEVEL! EQU 0 set "SYS_PY=py -%%M"
    )
)

if not defined SYS_PY (
    for %%V in (312 311 313 310 39) do (
        if not defined SYS_PY if exist "%LOCALAPPDATA%\Programs\Python\Python%%V\python.exe" (
            set "SYS_PY=""%LOCALAPPDATA%\Programs\Python\Python%%V\python.exe"""
        )
        if not defined SYS_PY if exist "%ProgramFiles%\Python%%V\python.exe" (
            set "SYS_PY=""%ProgramFiles%\Python%%V\python.exe"""
        )
    )
)

if not defined SYS_PY (
    py -3 -c "import sys; raise SystemExit(0 if sys.version_info >= (3, 9) else 1)" >nul 2>&1
    if !ERRORLEVEL! EQU 0 set "SYS_PY=py -3"
)

if not defined SYS_PY (
    python -c "import sys; raise SystemExit(0 if sys.version_info >= (3, 9) else 1)" >nul 2>&1
    if !ERRORLEVEL! EQU 0 set "SYS_PY=python"
)

if not defined SYS_PY goto :NO_PYTHON

echo       [OK] 已找到 Python（!SYS_PY!）。
echo [2/3] 正在创建本地虚拟环境 (venv)...
if not exist "%~dp0venv\Scripts\python.exe" (
    !SYS_PY! -m venv "%~dp0venv"
    if !ERRORLEVEL! NEQ 0 goto :INSTALL_ERR
)

echo [3/3] 正在安装 pywebview 与 pymobiledevice3 组件...（请等待 1-2 分钟）
if exist "%~dp0handset\_bootstrap_shims.py" (
    "%~dp0venv\Scripts\python.exe" "%~dp0handset\_bootstrap_shims.py" >nul 2>&1
)
"%~dp0venv\Scripts\python.exe" -m pip install --upgrade pip --quiet
"%~dp0venv\Scripts\python.exe" -m pip install -r "%~dp0requirements.txt"
if !ERRORLEVEL! NEQ 0 goto :INSTALL_ERR

"%~dp0venv\Scripts\python.exe" -c "import webview, pymobiledevice3" >nul 2>&1
if !ERRORLEVEL! NEQ 0 goto :INSTALL_ERR

echo.
echo [OK] 首次配置已完成！
echo.
goto :RUN_APP

:NO_PYTHON
echo.
echo [提示] 此 Windows 电脑尚未安装 Python 3.12。
set /p INSTALL_PY="Instal Python 3.12 otomatis via Windows Winget sekarang? (Y/N): "
if /i "!INSTALL_PY!"=="Y" (
    winget install -e --id Python.Python.3.12 --accept-package-agreements --accept-source-agreements
    if exist "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" (
        if exist "%~dp0venv" rmdir /s /q "%~dp0venv"
        "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" -m venv "%~dp0venv"
        "%~dp0venv\Scripts\python.exe" -m pip install --upgrade pip --quiet
        "%~dp0venv\Scripts\python.exe" -m pip install -r "%~dp0requirements.txt"
        "%~dp0venv\Scripts\python.exe" -c "import webview, pymobiledevice3" >nul 2>&1
        if !ERRORLEVEL! EQU 0 goto :RUN_APP
    )
)
echo Python 安装完成后，请重新运行 “run.bat”。
pause
endlocal
exit /b 1

:INSTALL_ERR
echo.
echo [错误] 安装 Python 依赖失败，请检查网络连接后重试。
pause
endlocal
exit /b 1

:RUN_APP
echo 正在启动 iPhone Link（独立后端服务 + 原生无边框窗口）...
"%~dp0venv\Scripts\python.exe" "%~dp0handset\gui.py"

if !ERRORLEVEL! NEQ 0 (
    echo.
    echo ==============================================================
    echo [错误] 应用异常退出，错误代码: !ERRORLEVEL!
    echo ==============================================================
    echo.
    pause
)

endlocal
exit /b 0
