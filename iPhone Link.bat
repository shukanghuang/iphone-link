@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
cd /d "%~dp0"

:: Auto-Unblock NTFS Zone.Identifier streams from downloaded ZIP archives (Tahap 114)
set "COMPlus_LoadFromRemoteSources=1"
powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -Command "$r=(Get-Location).Path; $s=@((Join-Path $r 'iPhone Link.exe'),(Join-Path $r 'iPhone Link.bat'),(Join-Path $r 'run.bat'),(Join-Path $r '_internal\pythonnet\runtime\Python.Runtime.dll'),(Join-Path $r 'handset\ocr_extractor.ps1')); if (Get-Item -LiteralPath $s -Stream Zone.Identifier -ErrorAction SilentlyContinue) { Get-ChildItem -LiteralPath $r -Recurse -File -ErrorAction SilentlyContinue | Unblock-File -ErrorAction SilentlyContinue }" >nul 2>&1

:: Hardware HEVC Decoder Acceleration for WebView2
set "WEBVIEW2_ADDITIONAL_BROWSER_ARGUMENTS=--enable-features=PlatformHEVCDecoderSupport"
set "WEBVIEW2_DEFAULT_BACKGROUND_COLOR=0"

:: 1. Fast Path: Launch immediately if local venv is ready with webview & pymobiledevice3
if exist "%~dp0venv\Scripts\python.exe" (
    "%~dp0venv\Scripts\python.exe" -c "import webview, pymobiledevice3" >nul 2>&1
    if !ERRORLEVEL! EQU 0 goto :LAUNCH_VENV_SILENT
)

:: 2. Standalone EXE Fast Path: Launch directly if bundled iPhone Link.exe exists
if exist "%~dp0iPhone Link.exe" (
    start "" "%~dp0iPhone Link.exe"
    endlocal
    exit /b 0
)

:: 3. First-Time Automatic Setup (Runs only once when extracted in a new folder)
title iPhone Link - First-Time Automatic Setup
echo ==============================================================
echo   iPhone Link - 首次自动配置（仅需一次）
echo ==============================================================
echo.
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

if not defined SYS_PY goto :NO_PYTHON_FOUND

echo       [OK] 已检测到可用的 Python (!SYS_PY!).
echo.
echo [2/3] 正在创建本地虚拟环境 (venv)...
if not exist "%~dp0venv\Scripts\python.exe" (
    !SYS_PY! -m venv "%~dp0venv"
    if !ERRORLEVEL! NEQ 0 goto :SETUP_FAILED
)
echo       [OK] 虚拟环境已就绪。
echo.
echo [3/3] 正在安装 pywebview 与 pymobiledevice3 组件...（请等待 1-2 分钟）
if exist "%~dp0handset\_bootstrap_shims.py" (
    "%~dp0venv\Scripts\python.exe" "%~dp0handset\_bootstrap_shims.py" >nul 2>&1
)
"%~dp0venv\Scripts\python.exe" -m pip install --upgrade pip --quiet
"%~dp0venv\Scripts\python.exe" -m pip install -r "%~dp0requirements.txt"
if !ERRORLEVEL! NEQ 0 goto :SETUP_FAILED

"%~dp0venv\Scripts\python.exe" -c "import webview, pymobiledevice3" >nul 2>&1
if !ERRORLEVEL! NEQ 0 goto :SETUP_FAILED

echo.
echo ==============================================================
echo   [成功] 配置完成！正在打开 iPhone Link...
echo ==============================================================
goto :LAUNCH_VENV_SILENT

:NO_PYTHON_FOUND
echo.
echo [提示] 此 Windows 电脑尚未安装 Python 3.12。
echo iPhone Link 便携版首次配置需要 Python 3.12，
echo 或从 GitHub Releases 下载无需 Python 的独立 EXE 版本。
echo.
set /p INSTALL_PY="是否立即通过 Windows Winget 自动安装 Python 3.12？(Y/N): "
if /i "!INSTALL_PY!"=="Y" (
    echo.
    echo 正在通过 winget 下载并安装 Python 3.12...
    winget install -e --id Python.Python.3.12 --accept-package-agreements --accept-source-agreements
    if exist "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" (
        echo.
        echo [OK] Python 3.12 安装成功！继续配置 venv...
        if exist "%~dp0venv" rmdir /s /q "%~dp0venv"
        "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" -m venv "%~dp0venv"
        "%~dp0venv\Scripts\python.exe" -m pip install --upgrade pip --quiet
        "%~dp0venv\Scripts\python.exe" -m pip install -r "%~dp0requirements.txt"
        "%~dp0venv\Scripts\python.exe" -c "import webview, pymobiledevice3" >nul 2>&1
        if !ERRORLEVEL! EQU 0 goto :LAUNCH_VENV_SILENT
    )
)
echo.
echo Python 安装完成后，请重新运行 “iPhone Link.bat”。
pause
endlocal
exit /b 1

:SETUP_FAILED
echo.
echo ==============================================================
echo   [错误] 安装所需组件失败。
echo   请确认网络连接正常（并且 Python 3.12 可用），
echo   然后重新运行 “iPhone Link.bat”。
echo ==============================================================
echo.
pause
endlocal
exit /b 1

:LAUNCH_VENV_SILENT
if exist "%~dp0venv\Scripts\pythonw.exe" (
    start "" "%~dp0venv\Scripts\pythonw.exe" "%~dp0handset\gui.py"
) else (
    start "" "%~dp0venv\Scripts\python.exe" "%~dp0handset\gui.py"
)
endlocal
exit /b 0
