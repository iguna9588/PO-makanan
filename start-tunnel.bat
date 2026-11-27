@echo off
setlocal
title PO-Asinan - Quick Cloudflare Tunnel
cd /d "%~dp0"
color 0A

echo ==============================================================================
echo                 PO-ASINAN - 1-CLICK CLOUDFLARE QUICK TUNNEL
echo ==============================================================================
echo.

:: 1. Jalankan Local Server jika belum ada di port 8080
netstat -aon | findstr :8080 | findstr LISTENING >nul 2>&1
if %errorlevel% neq 0 (
    echo [*] Menyalakan Web Server lokal port 8080...
    where node >nul 2>&1
    if not errorlevel 1 (
        start "PO-Asinan Local Server" /min cmd /c "node \"%~dp0server.js\" 8080"
    ) else (
        start "PO-Asinan Local Server" /min cmd /c "python -m http.server 8080"
    )
    timeout /t 2 >nul
) else (
    echo [v] Web Server lokal sudah berjalan di port 8080.
)

:: 2. Cek ketersediaan cloudflared.exe
set "CF_CMD="
if exist "%LOCALAPPDATA%\cloudflared\cloudflared.exe" (
    set "CF_CMD=%LOCALAPPDATA%\cloudflared\cloudflared.exe"
) else if exist "%~dp0cloudflared.exe" (
    set "CF_CMD=%~dp0cloudflared.exe"
) else (
    where cloudflared >nul 2>&1
    if not errorlevel 1 set "CF_CMD=cloudflared"
)

:: Jika belum ada, download otomatis ke %LOCALAPPDATA%\cloudflared\
if "%CF_CMD%"=="" (
    echo [*] Mengunduh cloudflared.exe resmi satu kali saja...
    if not exist "%LOCALAPPDATA%\cloudflared" mkdir "%LOCALAPPDATA%\cloudflared"
    curl.exe -L --progress-bar -o "%LOCALAPPDATA%\cloudflared\cloudflared.exe" "https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe"
    if exist "%LOCALAPPDATA%\cloudflared\cloudflared.exe" (
        set "CF_CMD=%LOCALAPPDATA%\cloudflared\cloudflared.exe"
    ) else (
        echo [X] Gagal mendownload cloudflared.exe. Pastikan koneksi internet aktif.
        pause
        exit /b 1
    )
)

:: 3. Jalankan Quick Tunnel
echo.
echo [*] Meluncurkan Cloudflare Tunnel...
echo [*] Tunggu beberapa saat sampai muncul link: https://xxxx.trycloudflare.com
echo [*] Salin link tersebut dan bagikan ke WhatsApp!
echo ------------------------------------------------------------------------------
echo.

"%CF_CMD%" tunnel --url http://localhost:8080

echo.
echo Tunnel dihentikan.
pause
