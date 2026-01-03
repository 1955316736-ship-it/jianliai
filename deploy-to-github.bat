@echo off
echo 开始部署 Resume-Matcher 项目到 GitHub...

REM 检查 Git 是否已安装
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo 错误: Git 未安装！请先安装 Git: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo Git 已安装，开始初始化仓库...

REM 初始化 Git 仓库
git init

REM 添加远程仓库
git remote add origin https://github.com/1955316736-ship-it/jianliai.git

REM 添加所有文件
git add .

REM 提交文件
git commit -m "Initial commit: Resume-Matcher project setup"

echo.
echo 准备推送到 GitHub...
echo 如果提示输入用户名和密码，请使用：
echo - 用户名：您的 GitHub 用户名
echo - 密码：您的 Personal Access Token (不是登录密码)
echo.
echo 获取 Personal Access Token: https://github.com/settings/tokens
echo.

REM 推送到 GitHub
git push -u origin main

echo.
echo 部署完成！现在您可以在 GitHub 上查看您的代码了。
echo 仓库地址: https://github.com/1955316736-ship-it/jianliai
pause