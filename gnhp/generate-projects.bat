@echo off
chcp 65001 >nul
echo 강남하이퍼블릭 프로젝트 생성 시작...
echo.

powershell.exe -ExecutionPolicy Bypass -File "%~dp0generate-projects.ps1"

echo.
echo 완료되었습니다!
pause




