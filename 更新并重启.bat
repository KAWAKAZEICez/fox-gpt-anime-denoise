@echo off
chcp 65001 >nul
title 更新 GPT Anime Denoise

echo.
echo ============================================
echo   更新 GPT Anime Denoise
echo ============================================
echo.

:: 检查是否在 git 仓库中
git rev-parse --is-inside-work-tree >nul 2>&1
if errorlevel 1 (
    echo [错误] 当前目录不是 git 仓库
    pause
    exit /b 1
)

:: 显示当前版本
echo [当前版本]
git log -1 --oneline
echo.

:: 拉取最新代码
echo [正在拉取最新代码...]
git pull
if errorlevel 1 (
    echo.
    echo [错误] 拉取失败，请检查网络或冲突
    pause
    exit /b 1
)

echo.
echo [更新后版本]
git log -1 --oneline
echo.

:: 询问是否立即启动
echo ============================================
echo.
set /p start="是否立即启动去噪工具？(Y/N): "
if /i "%start%"=="Y" (
    echo.
    echo [正在启动去噪工具...]
    start "" "去噪工具.bat"
    timeout /t 2 >nul
    exit
)

echo.
echo [完成] 更新完成，请手动运行"去噪工具.bat"
pause
