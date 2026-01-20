@echo off
chcp 65001 >nul
echo ========================================
echo Netlify 자동 배포 스크립트
echo ========================================
echo.
echo GitHub는 수동으로 업로드하고, Netlify만 자동 배포합니다.
echo.
pause

powershell.exe -ExecutionPolicy Bypass -File "%~dp0auto-deploy-simple.ps1"

pause




