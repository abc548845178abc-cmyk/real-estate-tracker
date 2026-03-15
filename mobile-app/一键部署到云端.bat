@echo off
chcp 65001 >nul
title 房地产项目系统 - 云端部署工具
color 0A

echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║     🚀 房地产项目流程系统 - 云端部署工具                 ║
echo ║                                                          ║
echo ║  将系统部署到云端，员工通过链接访问，手机电脑都能用      ║
echo ╚════════════════════════════════════════════════════════════╝
echo.

echo 请选择部署方式：
echo.
echo [1] Vercel 部署（推荐）- 免费、快速、国内访问快
echo [2] Gitee Pages 部署 - 国内最快、免费
echo [3] 查看部署教程
echo [0] 退出
echo.

set /p choice=请选择 (1-3):

if "%choice%"=="1" goto vercel
if "%choice%"=="2" goto gitee
if "%choice%"=="3" goto tutorial
if "%choice%"=="0" goto end
goto invalid

:vercel
cls
echo.
echo ════════════════════════════════════════════════════════════
echo  📦 Vercel 部署步骤
echo ════════════════════════════════════════════════════════════
echo.
echo Vercel 是全球最大的静态网站托管平台之一
echo.
echo 优点：
echo   ✓ 完全免费，无需信用卡
echo   ✓ 国内访问速度快（有CDN）
echo   ✓ 自动 HTTPS 安全连接
echo   ✓ 5分钟完成部署
echo   ✓ 获得链接：https://你的项目名.vercel.app
echo.
echo ════════════════════════════════════════════════════════════
echo.
echo 部署方式选择：
echo.
echo [方式A] 网页版部署（最简单，推荐）
echo   1. 访问 https://vercel.com
echo   2. 注册账号（支持GitHub/Google/邮箱）
echo   3. 点击 "New Project" 按钮
echo   4. 直接拖拽此文件夹到网页上
echo   5. 点击 "Deploy" 开始部署
echo   6. 等待1-2分钟，获得访问链接！
echo.
echo [方式B] 命令行部署（需要Node.js）
echo   1. 按任意键开始自动部署...
echo.

pause >nul

where node >nul 2>nul
if %errorlevel% neq 0 (
    echo.
    echo ❌ 未检测到 Node.js
    echo.
    echo 请使用方式A（网页版部署）：
    echo   1. 访问 https://vercel.com
    echo   2. 注册并登录
    echo   3. 拖拽文件夹部署
    echo.
    pause
    goto menu
)

echo 正在检查 Vercel CLI...
where vercel >nul 2>nul
if %errorlevel% neq 0 (
    echo 安装 Vercel CLI...
    npm install -g vercel
)

echo.
echo 开始部署...
echo.

vercel --prod

echo.
echo ════════════════════════════════════════════════════════════
echo ✓ 部署完成！
echo ════════════════════════════════════════════════════════════
echo.
echo 请复制上方显示的链接，发送给员工即可使用！
echo.
pause
goto menu

:gitee
cls
echo.
echo ════════════════════════════════════════════════════════════
echo  📦 Gitee Pages 部署步骤
echo ════════════════════════════════════════════════════════════
echo.
echo Gitee 是国内最大的代码托管平台
echo.
echo 优点：
echo   ✓ 国内服务器，访问速度最快
echo   ✓ 完全免费
echo   ✓ 支持 HTTPS
echo   ✓ 操作简单
echo.
echo ════════════════════════════════════════════════════════════
echo.
echo 部署步骤：
echo.
echo 1. 注册 Gitee 账号
echo    访问：https://gitee.com
echo.
echo 2. 创建新仓库
echo    点击右上角 "+" → "新建仓库"
echo    仓库名：real-estate-tracker
echo    可见性：公开
echo.
echo 3. 上传文件
echo    进入仓库 → 文件 → 上传文件
echo    选择 index.html 上传
echo.
echo 4. 启用 Pages 服务
echo    点击仓库 "服务" → "Gitee Pages"
echo    点击 "启动" 按钮
echo    等待几分钟获得链接
echo.
echo 5. 获得的链接格式：
echo    https://你的用户名.gitee.io/仓库名
echo.
echo ════════════════════════════════════════════════════════════
echo.

echo 是否打开 Gitee 注册页面？(Y/N)
set /p open=请选择：
if /i "%open%"=="Y" start https://gitee.com/signup

pause
goto menu

:tutorial
cls
echo.
echo ════════════════════════════════════════════════════════════
echo  📖 部署方式对比
echo ════════════════════════════════════════════════════════════
echo.
echo ┌─────────────┬──────────┬────────┬─────────┬────────┐
echo │   方案      │   成本   │  难度  │ 国内速度 │ 推荐度 │
echo ├─────────────┼──────────┼────────┼─────────┼────────┤
echo │ Vercel      │   免费   │   ⭐   │  ⭐⭐⭐⭐ │ ⭐⭐⭐⭐⭐│
echo │ Gitee Pages │   免费   │  ⭐⭐   │ ⭐⭐⭐⭐⭐ │ ⭐⭐⭐⭐ │
echo │ 微信小程序  │ 300元/年 │  ⭐⭐⭐  │ ⭐⭐⭐⭐⭐ │ ⭐⭐⭐⭐ │
echo │ 公司服务器  │  有成本  │ ⭐⭐⭐⭐ │ ⭐⭐⭐⭐⭐ │ ⭐⭐⭐⭐ │
echo └─────────────┴──────────┴────────┴─────────┴────────┘
echo.
echo ════════════════════════════════════════════════════════════
echo.
echo 快速推荐：
echo.
echo 🚀 最快上手（5分钟）
echo    → 选择 Vercel，拖拽文件夹即可
echo.
echo 🇨🇳 国内访问
echo    → 选择 Gitee Pages
echo.
echo 📱 微信用户多
echo    → 考虑微信小程序（需要认证费）
echo.
echo 🏢 企业正式使用
echo    → 部署到公司服务器
echo.
echo ════════════════════════════════════════════════════════════
echo.
echo 按任意键查看详细教程...
pause >nul

if exist "🚀 云端部署指南.md" (
    start "" "🚀 云端部署指南.md"
) else (
    echo.
    echo 未找到教程文件，请查看文件夹中的 "云端部署指南.md"
)

goto menu

:invalid
echo.
echo ❌ 无效选择
pause

:menu
cls
goto start

:end
echo.
echo 感谢使用！
exit /b 0

:start
