@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ==============================================
echo   self_web 一键部署到 GitHub Pages
echo   注意:推送前请先打开加速器/代理(7890端口)
echo ==============================================
git add -A
git status --short
set /p msg=请输入提交说明 (直接回车用默认):
if "%msg%"=="" set msg=update site
git commit -m "%msg%"
git push
if %errorlevel%==0 (
    echo.
    echo 推送成功! GitHub Pages 约 1 分钟后自动更新:
    echo https://goldensaint2023.github.io/self_web/
) else (
    echo.
    echo 推送失败! 请确认代理/加速器已开启后重试。
)
pause
