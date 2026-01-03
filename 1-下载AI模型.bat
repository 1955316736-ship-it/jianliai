@echo off
chcp 65001 >nul
title 下载 AI 模型 - llama3.2
color 0A
echo ========================================
echo   正在下载 AI 模型 llama3.2 (约2GB)
echo ========================================
echo.
echo 这可能需要几分钟时间，请耐心等待...
echo.

C:\Users\chenm\AppData\Local\Programs\Ollama\ollama.exe pull llama3.2

echo.
echo ========================================
echo   模型下载完成！
echo ========================================
echo.
echo 可以关闭此窗口，然后启动后端和前端服务。
echo.
pause
