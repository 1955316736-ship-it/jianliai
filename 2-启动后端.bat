@echo off
chcp 65001 >nul
title Resume Matcher - 后端服务
color 0B
echo ========================================
echo   Resume Matcher 后端服务
echo ========================================
echo.
echo 正在启动后端服务器...
echo 服务地址: http://localhost:8000
echo.
echo 【请保持此窗口运行】
echo.
cd /d "c:\Users\chenm\Downloads\Resume-Matcher-main\apps\backend"
C:\Users\chenm\.local\bin\uv.exe run uvicorn app.main:app --reload --port 8000
pause
