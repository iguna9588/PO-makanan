@echo off
setlocal enabledelayedexpansion
title PO-Asinan - Cloudflare Tunnel Deployer
cd /d "%~dp0"
color 0A

:: Konfigurasi default
set PORT=8080
set CF_EXE=cloudflared.exe
set CF_URL=https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe

:MENU
cls
echo ==============================================================================
echo                 PO-ASINAN - CLOUDFLARE TUNNEL DEPLOYER
echo ==============================================================================
echo  Aplikasi Web : PO-Asinan (Katalog Pemesanan & Admin Dashboard)
echo  Direktori    : %~dp0
echo  Port Server  : %PORT%
echo ==============================================================================
echo.
echo  PILIH METODE DEPLOY:
echo.
echo   [1] Quick Tunnel (TryCloudflare - URL HTTPS Publik Gratis & Instan)
echo       ^> Tanpa perlu login/akun Cloudflare, tanpa perlu punya domain.
echo       ^> Mendapatkan link https://*.trycloudflare.com yang siap di-share ke WA!
echo.
echo   [2] Named Tunnel dengan Token (Cloudflare Zero Trust / Domain Sendiri)
echo       ^> Menggunakan domain toko sendiri (misal: order.domainanda.com).
echo.
echo   [3] Jalankan Server Lokal Saja (Offline / Jaringan Wi-Fi)
echo       ^> Akses lokal http://localhost:%PORT% tanpa koneksi ke Cloudflare.
echo.
echo   [4] Unduh / Perbarui cloudflared.exe Otomatis
echo       ^> Download file binary resmi cloudflared dari GitHub Cloudflare.
echo.
echo   [5] Hentikan (Stop) Semua Server & Tunnel yang Berjalan
echo.
echo   [0] Keluar
echo.
echo ==============================================================================
set /p PILIHAN="Masukkan pilihan Anda [0-5]: "

if "%PILIHAN%"=="1" goto QUICK_TUNNEL
if "%PILIHAN%"=="2" goto TOKEN_TUNNEL
if "%PILIHAN%"=="3" goto LOCAL_ONLY
if "%PILIHAN%"=="4" goto DOWNLOAD_CF
if "%PILIHAN%"=="5" goto STOP_ALL
if "%PILIHAN%"=="0" goto KELUAR

echo.
echo Pilihan tidak valid. Silakan coba lagi.
timeout /t 2 >nul
goto MENU


:: ==============================================================================
:: SUBROUTINE: CEK & JALANKAN SERVER LOKAL
:: ==============================================================================
:START_LOCAL_SERVER
echo.
echo [*] Memeriksa server lokal di port %PORT%...
netstat -aon | findstr :%PORT% | findstr LISTENING >nul 2>&1
if %errorlevel% equ 0 (
    echo [v] Server lokal sudah aktif dan listening pada port %PORT%.
    goto :eof
)

echo [*] Menyiapkan server lokal...
where node >nul 2>&1
if %errorlevel% equ 0 (
    if exist "%~dp0server.js" (
        echo [v] Menjalankan server menggunakan Node.js (server.js)...
        start "PO-Asinan Local Server" /min cmd /c "node \"%~dp0server.js\" %PORT%"
        timeout /t 2 >nul
        goto :eof
    )
)

where python >nul 2>&1
if %errorlevel% equ 0 (
    echo [v] Menjalankan server menggunakan Python (http.server)...
    start "PO-Asinan Local Server" /min cmd /c "python -m http.server %PORT%"
    timeout /t 2 >nul
    goto :eof
)

where py >nul 2>&1
if %errorlevel% equ 0 (
    echo [v] Menjalankan server menggunakan py launcher...
    start "PO-Asinan Local Server" /min cmd /c "py -m http.server %PORT%"
    timeout /t 2 >nul
    goto :eof
)

echo [!] PERINGATAN: Node.js atau Python tidak ditemukan di sistem.
echo     Pastikan Node.js atau Python terinstall agar web server dapat berjalan.
pause
goto :eof


:: ==============================================================================
:: SUBROUTINE: CEK CLOUDFLARED
:: ==============================================================================
:CHECK_CLOUDFLARED
set CF_CMD=
if exist "%~dp0%CF_EXE%" (
    set CF_CMD="%~dp0%CF_EXE%"
    goto :eof
)

where cloudflared >nul 2>&1
if %errorlevel% equ 0 (
    set CF_CMD=cloudflared
    goto :eof
)

echo.
echo [!] File cloudflared.exe belum ditemukan di komputer Anda.
echo [*] Mengunduh cloudflared.exe resmi dari GitHub Cloudflare...
call :DOWNLOAD_CF_SILENT

if exist "%~dp0%CF_EXE%" (
    set CF_CMD="%~dp0%CF_EXE%"
) else (
    echo.
    echo [X] Gagal mendapatkan cloudflared.exe. Pastikan koneksi internet aktif.
    pause
    goto MENU
)
goto :eof


:: ==============================================================================
:: PILIHAN 1: QUICK TUNNEL (TRYCLOUDFLARE)
:: ==============================================================================
:QUICK_TUNNEL
cls
echo ==============================================================================
echo       MEMULAI QUICK TUNNEL CLOUDFLARE (GRATIS & TANPA PERLU AKUN)
echo ==============================================================================
call :START_LOCAL_SERVER
call :CHECK_CLOUDFLARED

echo.
echo [*] Meluncurkan Cloudflare Quick Tunnel ke http://localhost:%PORT% ...
echo.
echo ------------------------------------------------------------------------------
echo  PETUNJUK:
echo  1. Tunggu beberapa detik hingga muncul link publik berformat:
echo     https://[nama-acak].trycloudflare.com
echo  2. Salin (copy) link tersebut dan bagikan ke konsumen via WhatsApp!
echo  3. Buka link tersebut di HP untuk melihat tampilan toko online Anda.
echo  4. Tekan [CTRL + C] di jendela ini jika ingin menutup tunnel.
echo ------------------------------------------------------------------------------
echo.

%CF_CMD% tunnel --url http://localhost:%PORT%

echo.
echo Tunnel dihentikan.
pause
goto MENU


:: ==============================================================================
:: PILIHAN 2: NAMED TUNNEL DENGAN TOKEN
:: ==============================================================================
:TOKEN_TUNNEL
cls
echo ==============================================================================
echo     MEMULAI CLOUDFLARE NAMED TUNNEL (DENGAN TOKEN / DOMAIN SENDIRI)
echo ==============================================================================
call :START_LOCAL_SERVER
call :CHECK_CLOUDFLARED

set TOKEN=
if exist "%~dp0tunnel-token.txt" (
    set /p TOKEN=<"%~dp0tunnel-token.txt"
)

if not "%TOKEN%"=="" (
    echo [v] Ditemukan token tersimpan di tunnel-token.txt
    set /p USE_SAVED="Gunakan token yang tersimpan? [Y/T]: "
    if /i "!USE_SAVED!"=="Y" goto RUN_TOKEN_TUNNEL
)

echo.
echo Silakan salin Token Tunnel Anda dari Dashboard Cloudflare Zero Trust:
echo (Access ^> Tunnels ^> [Pilih Tunnel] ^> Run connection command)
echo.
set /p TOKEN="Masukkan Token Cloudflare Tunnel: "

if "%TOKEN%"=="" (
    echo [X] Token tidak boleh kosong.
    pause
    goto MENU
)

set /p SIMPAN="Simpan token ke file tunnel-token.txt agar tidak perlu ketik ulang? [Y/T]: "
if /i "%SIMPAN%"=="Y" (
    echo %TOKEN%> "%~dp0tunnel-token.txt"
    echo [v] Token berhasil disimpan ke tunnel-token.txt
)

:RUN_TOKEN_TUNNEL
echo.
echo [*] Menghubungkan tunnel dengan Cloudflare...
echo.
%CF_CMD% tunnel run --token %TOKEN%

echo.
echo Tunnel dihentikan.
pause
goto MENU


:: ==============================================================================
:: PILIHAN 3: SERVER LOKAL SAJA (OFFLINE / WI-FI)
:: ==============================================================================
:LOCAL_ONLY
cls
echo ==============================================================================
echo               MENJALANKAN SERVER LOKAL PO-ASINAN SAJA
echo ==============================================================================
call :START_LOCAL_SERVER

echo.
echo [v] Server lokal aktif!
echo     - Buka Browser di Komputer ini : http://localhost:%PORT%
echo     - Halaman Toko (Konsumen)      : http://localhost:%PORT%/index.html
echo     - Halaman Admin (Owner)        : http://localhost:%PORT%/admin.html
echo.
echo [*] Membuka halaman toko di browser default Anda...
start http://localhost:%PORT%
echo.
pause
goto MENU


:: ==============================================================================
:: PILIHAN 4: DOWNLOAD CLOUDFLARED
:: ==============================================================================
:DOWNLOAD_CF
cls
echo ==============================================================================
echo                 MENGUNDUH CLOUDFLARED.EXE RESMI DARI GITHUB
echo ==============================================================================
call :DOWNLOAD_CF_SILENT
pause
goto MENU

:DOWNLOAD_CF_SILENT
echo [*] URL Unduhan: %CF_URL%
echo [*] Lokasi Simpan: %~dp0%CF_EXE%
echo [*] Sedang mengunduh via curl...
curl.exe -L --progress-bar -o "%~dp0%CF_EXE%" "%CF_URL%"

if exist "%~dp0%CF_EXE%" (
    echo.
    echo [v] Berhasil mengunduh cloudflared.exe!
    "%~dp0%CF_EXE%" --version
) else (
    echo.
    echo [X] Gagal mengunduh cloudflared.exe. Silakan cek koneksi internet Anda.
)
goto :eof


:: ==============================================================================
:: PILIHAN 5: HENTIKAN SEMUA SERVER & TUNNEL
:: ==============================================================================
:STOP_ALL
cls
echo ==============================================================================
echo                MENGHENTIKAN SERVER LOKAL DAN CLOUDFLARE TUNNEL
echo ==============================================================================
echo [*] Menghentikan proses cloudflared.exe...
taskkill /F /IM cloudflared.exe >nul 2>&1

echo [*] Menghentikan server di port %PORT%...
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :%PORT% ^| findstr LISTENING 2^>nul') do (
    taskkill /F /PID %%a >nul 2>&1
)

echo.
echo [v] Semua server lokal dan tunnel telah dinonaktifkan dengan aman.
echo.
pause
goto MENU


:: ==============================================================================
:: KELUAR
:: ==============================================================================
:KELUAR
cls
echo Terima kasih telah menggunakan PO-Asinan Cloudflare Tunnel Deployer!
timeout /t 2 >nul
exit /b 0
