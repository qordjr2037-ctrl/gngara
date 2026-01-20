@echo off
chcp 65001 >nul
echo ========================================
echo 완전 자동 배포 스크립트 (GitHub + Netlify)
echo ========================================
echo.
echo GitHub와 Netlify 모두 자동으로 배포합니다.
echo.
pause

powershell.exe -ExecutionPolicy Bypass -File "%~dp0auto-deploy.ps1"

pause




