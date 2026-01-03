@echo off
echo Resume-Matcher 项目部署脚本
echo =============================

REM 检查 Git 是否已安装
git --version >nul 2>&1
if %errorlevel% equ 0 (
    echo Git 已安装！版本信息：
    git --version
    echo.
    goto :deploy
)

echo Git 未安装，正在安装 Git...
echo.

REM 方法1: 使用 winget 安装 Git
echo 尝试使用 winget 安装 Git...
winget install Git.Git --source winget --accept-package-agreements --accept-source-agreements >nul 2>&1
if %errorlevel% equ 0 (
    echo Git 安装成功！
    goto :verify_install
)

REM 方法2: 如果 winget 失败，提示用户手动安装
echo winget 安装失败，请手动安装 Git：
echo.
echo 1. 访问 https://git-scm.com/download/win
echo 2. 下载 Git for Windows
echo 3. 运行安装程序，使用默认设置
echo 4. 安装完成后重新运行此脚本
echo.
pause
exit /b 1

:verify_install
echo 验证 Git 安装...
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Git 安装后需要重启命令提示符才能生效
    echo 请关闭此窗口，重新打开 PowerShell 并运行 deploy-to-github.bat
    pause
    exit /b 1
)

echo Git 安装验证成功！
git --version

:deploy
echo.
echo 开始部署到 GitHub...
echo ====================

REM 切换到项目目录
cd /d "%~dp0"

REM 初始化 Git 仓库
git init

REM 检查是否已有远程仓库
git remote get-url origin >nul 2>&1
if %errorlevel% neq 0 (
    echo 添加远程仓库...
    git remote add origin https://github.com/1955316736-ship-it/jianliai.git
)

REM 添加所有文件
echo 添加文件到 Git...
git add .

REM 提交文件
echo 提交文件...
git commit -m "Initial commit: Resume-Matcher project setup"

echo.
echo 准备推送到 GitHub...
echo ====================================
echo 重要提示：
echo 1. GitHub 不再支持密码登录
echo 2. 您需要使用 Personal Access Token (PAT)
echo 3. 获取 Token: https://github.com/settings/tokens
echo 4. 创建时选择 'repo' 权限
echo 5. 推送时，用户名输入您的 GitHub 用户名，密码输入 Token
echo ====================================
echo.

REM 推送到 GitHub
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo 🎉 部署成功！
    echo 您的项目已成功推送到 GitHub！
    echo 仓库地址: https://github.com/1955316736-ship-it/jianliai
    echo.
    echo 下一步：您可以在 Vercel 或 Railway 上部署这个项目
) else (
    echo.
    echo ❌ 推送失败！
    echo 请检查：
    echo 1. 您是否有权限推送到该仓库
    echo 2. Personal Access Token 是否正确
    echo 3. 网络连接是否正常
)

echo.
pause