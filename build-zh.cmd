@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

echo [1/3] 安装依赖...
call npm install || goto :err

echo [2/3] 构建桌面版前端...
call npm run build:desktop || goto :err

echo [3/3] 同步资源并打包 Electron 应用...
robocopy "dist-desktop" "electron-app\web" /MIR /NFL /NDL /NJH /NJS /NP >nul
if errorlevel 8 goto :err
call npx electron-packager "electron-app" "AE64 Control 中文版" --platform=win32 --arch=x64 --out=release-electron --overwrite --icon="electron-app\icon.ico" || goto :err

echo.
echo 构建完成：release-electron\AE64 Control 中文版-win32-x64\
pause
exit /b 0

:err
echo.
echo 构建失败，请查看上面的错误信息。
pause
exit /b 1
