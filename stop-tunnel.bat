@echo off
title Hentikan Server & Tunnel PO-Asinan
cd /d "%~dp0"
color 0C

echo ==============================================================================
echo              MENGHENTIKAN SEMUA SERVER & CLOUDFLARE TUNNEL
echo ==============================================================================
echo.

echo [*] Menghentikan proses cloudflared.exe...
taskkill /F /IM cloudflared.exe >nul 2>&1

echo [*] Menghentikan server lokal pada port 8080...
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :8080 ^| findstr LISTENING 2^>nul') do (
    taskkill /F /PID %%a >nul 2>&1
)

echo.
echo ==============================================================================
echo [v] Selesai! Semua server lokal dan Cloudflare Tunnel telah dimatikan.
echo ==============================================================================
echo.
timeout /t 3
