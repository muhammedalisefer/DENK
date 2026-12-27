@echo off
chcp 65001 >nul
cd /d "%~dp0okul"
where node >nul 2>nul || (echo Node.js 22.22.1 veya uzeri gerekli: https://nodejs.org & pause & exit /b 1)
if not exist node_modules\.package-lock.json call npm ci || (echo Kurulum tamamlanamadi. Klasoru C:\DENK gibi kisa bir yola tasiyip yeniden deneyin. & pause & exit /b 1)
if not defined HOST set "HOST=127.0.0.1"
if not defined PORT set "PORT=8189"
echo Adres: http://127.0.0.1:8189/  Kapatmak icin Ctrl+C.
call npm start
pause
