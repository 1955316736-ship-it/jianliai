@echo off
chcp 65001 >nul
title Resume Matcher - 前端服务
color 0D
echo ========================================
echo   Resume Matcher 前端服务
echo ========================================
echo.
echo 正在启动前端服务器...
echo 服务地址: http://localhost:3000
echo.
echo 【请保持此窗口运行】
echo.
cd /d "c:\Users\chenm\Downloads\Resume-Matcher-main\apps\frontend"
call npm run dev
pause
