@echo off
chcp 65001 >nul
cd /d "%~dp0web"
where node >nul 2>nul || (echo Node.js 22.22.1 veya uzeri gerekli: https://nodejs.org & pause & exit /b 1)
if not exist node_modules\.package-lock.json call npm ci || (echo Kurulum tamamlanamadi. Klasoru C:\DENK gibi kisa bir yola tasiyip yeniden deneyin. & pause & exit /b 1)
rem Yerel veritabani npm run dev ile kendiliginden kurulur.
echo Adres: http://localhost:5173/  Kapatmak icin Ctrl+C.
call npm run dev
pause
