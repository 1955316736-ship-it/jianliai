@echo off
chcp 65001 >nul
echo ===============================================
echo     Resume-Matcher 项目部署到 GitHub
echo ===============================================
echo.

REM 检查 Git 是否已安装
echo [步骤 1/6] 检查 Git 安装状态...
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ 错误: Git 未安装！
    echo 请先安装 Git: https://git-scm.com/download/win
    echo.
    pause
    exit /b 1
)
echo ✅ Git 已安装
git --version
echo.

REM 检查当前目录
echo [步骤 2/6] 检查项目目录...
echo 当前目录: %CD%
echo.

REM 初始化 Git 仓库
echo [步骤 3/6] 初始化 Git 仓库...
if exist .git (
    echo ✅ Git 仓库已存在
) else (
    echo 正在初始化 Git 仓库...
    git init
    if %errorlevel% neq 0 (
        echo ❌ Git 初始化失败
        pause
        exit /b 1
    )
    echo ✅ Git 仓库初始化成功
)
echo.

REM 配置用户信息（如果还没有）
echo [步骤 4/6] 检查 Git 用户配置...
git config user.name >nul 2>&1
if %errorlevel% neq 0 (
    echo ⚠️  Git 用户信息未配置，请输入：
    set /p username=请输入您的 GitHub 用户名: 
    git config user.name "%username%"
    set /p email=请输入您的 GitHub 邮箱: 
    git config user.email "%email%"
) else (
    echo ✅ Git 用户配置已设置
)
echo.

REM 添加远程仓库
echo [步骤 5/6] 配置远程仓库...
git remote get-url origin >nul 2>&1
if %errorlevel% neq 0 (
    echo 添加远程仓库...
    git remote add origin https://github.com/1955316736-ship-it/jianliai.git
    if %errorlevel% neq 0 (
        echo ❌ 添加远程仓库失败
        pause
        exit /b 1
    )
    echo ✅ 远程仓库添加成功
) else (
    echo ✅ 远程仓库已存在
)
echo.

REM 添加文件并提交
echo [步骤 6/6] 提交文件到本地仓库...
echo 添加所有文件...
git add .

echo 创建提交...
git commit -m "Initial commit: Resume-Matcher project setup"
if %errorlevel% neq 0 (
    echo ⚠️  提交失败或没有更改需要提交
) else (
    echo ✅ 文件提交成功
)
echo.

echo ===============================================
echo           准备推送到 GitHub
echo ===============================================
echo.
echo ⚠️  重要提示：
echo - 用户名：您的 GitHub 用户名
echo - 密码：Personal Access Token (不是登录密码)
echo.
echo 📝 获取 Personal Access Token:
echo https://github.com/settings/tokens
echo.
echo 按任意键开始推送...
pause >nul

echo 正在推送到 GitHub...
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ===============================================
    echo           🎉 部署完成！
    echo ===============================================
    echo 您的代码已成功部署到 GitHub！
    echo 仓库地址: https://github.com/1955316736-ship-it/jianliai
    echo.
) else (
    echo.
    echo ===============================================
    echo           ❌ 推送失败
    echo ===============================================
    echo 请检查：
    echo 1. GitHub 用户名是否正确
    echo 2. Personal Access Token 是否有效
    echo 3. 网络连接是否正常
    echo.
)

pause