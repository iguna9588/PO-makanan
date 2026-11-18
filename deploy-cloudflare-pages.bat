@echo off
setlocal enabledelayedexpansion
title PO-Asinan - Cloudflare Pages Deployer
cd /d "%~dp0"
color 0B

:: Konfigurasi default
set PROJECT_NAME=po-makanan
set BRANCH=main

:MENU
cls
echo ==============================================================================
echo                 PO-ASINAN - CLOUDFLARE PAGES DEPLOYER
echo ==============================================================================
echo  Aplikasi Web   : PO-Asinan [index.html ^& admin.html]
echo  Nama Project   : %PROJECT_NAME%
echo  Target Branch  : %BRANCH%
echo  Status Hosting : 24/7 Online di Cloudflare Global CDN [Gratis ^& Cepat]
echo ==============================================================================
echo.
echo  PILIH AKSI DEPLOY:
echo.
echo   [1] Deploy ke Cloudflare Pages (Production)
echo       Upload langsung website ke Cloudflare (https://%PROJECT_NAME%.pages.dev).
echo.
echo   [2] Login ke Akun Cloudflare (Wrangler Login)
echo       Buka browser untuk otorisasi akun Cloudflare Anda.
echo.
echo   [3] Cek Status Login Akun Cloudflare (Wrangler WhoAmI)
echo       Periksa apakah komputer sudah terhubung ke akun Cloudflare.
echo.
echo   [4] Ganti Nama Project Cloudflare Pages
echo       Ubah nama subdomain *.pages.dev sesuai keinginan Anda.
echo.
echo   [5] Buka Dashboard Cloudflare Pages di Browser
echo       Kelola custom domain, analytics, dan project settings.
echo.
echo   [0] Keluar
echo.
echo ==============================================================================
set "PILIHAN="
set /p PILIHAN="Masukkan pilihan Anda [0-5]: "

if "%PILIHAN%"=="1" goto DEPLOY_PAGES
if "%PILIHAN%"=="2" goto LOGIN_CF
if "%PILIHAN%"=="3" goto CHECK_LOGIN
if "%PILIHAN%"=="4" goto SET_PROJECT_NAME
if "%PILIHAN%"=="5" goto OPEN_DASHBOARD
if "%PILIHAN%"=="0" goto KELUAR

echo.
echo Pilihan tidak valid. Silakan coba lagi.
timeout /t 2 >nul
goto MENU


:: ==============================================================================
:: SUBROUTINE: CEK NODE.JS & NPM
:: ==============================================================================
:CHECK_NODE
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [X] Node.js belum terpasang atau belum masuk ke PATH sistem.
    echo     Wrangler CLI membutuhkan Node.js.
    echo     Silakan unduh dan pasang Node.js dari: https://nodejs.org/
    echo.
    pause
    goto MENU
)
goto :eof


:: ==============================================================================
:: PILIHAN 1: DEPLOY KE CLOUDFLARE PAGES
:: ==============================================================================
:DEPLOY_PAGES
cls
echo ==============================================================================
echo                 PROSES DEPLOY KE CLOUDFLARE PAGES
echo ==============================================================================
call :CHECK_NODE

echo.
echo [*] Memeriksa status login Cloudflare...
call npx.cmd wrangler whoami >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [!] Anda belum login ke akun Cloudflare di komputer ini.
    echo [*] Membuka browser untuk proses login Cloudflare sekarang...
    echo     Silakan klik 'Allow' / 'Authorize' di halaman browser yang muncul.
    echo.
    call npx.cmd wrangler login
    echo.
)

echo.
echo [*] Memulai proses upload ke Cloudflare Pages...
echo [*] Project Name: %PROJECT_NAME%
echo [*] Branch      : %BRANCH%
echo.
echo ------------------------------------------------------------------------------
call npx.cmd -y wrangler pages deploy . --project-name="%PROJECT_NAME%" --branch="%BRANCH%" --commit-dirty=true
set DEPLOY_EXIT_CODE=%errorlevel%
echo ------------------------------------------------------------------------------

if %DEPLOY_EXIT_CODE% equ 0 (
    echo.
    echo ==============================================================================
    echo [v] DEPLOY SUKSES!
    echo ==============================================================================
    echo  Website Anda sekarang online di Cloudflare Pages:
    echo  - Konsumen : https://%PROJECT_NAME%.pages.dev
    echo  - Admin    : https://%PROJECT_NAME%.pages.dev/admin.html
    echo ==============================================================================
) else (
    echo.
    echo [!] Deployment gagal atau dibatalkan (Kode Error: %DEPLOY_EXIT_CODE%).
    echo.
    echo TIPS SOLUSI:
    echo 1. Pastikan Anda sudah login ke akun Cloudflare (Pilih Menu [2]).
    echo 2. Jika akun Anda memiliki domain/project dengan nama yang sama, coba ubah
    echo    nama project di Menu [4].
)
echo.
echo Tekan sembarang tombol untuk kembali ke menu utama...
pause >nul
goto MENU


:: ==============================================================================
:: PILIHAN 2: LOGIN CLOUDFLARE
:: ==============================================================================
:LOGIN_CF
cls
echo ==============================================================================
echo                 LOGIN KE AKUN CLOUDFLARE (WRANGLER)
echo ==============================================================================
call :CHECK_NODE

echo.
echo [*] Membuka browser untuk otorisasi Cloudflare...
echo [*] Silakan klik 'Allow' atau 'Authorize' di browser yang muncul.
echo.
call npx.cmd -y wrangler login
echo.
echo Tekan sembarang tombol untuk kembali ke menu utama...
pause >nul
goto MENU


:: ==============================================================================
:: PILIHAN 3: CEK STATUS LOGIN
:: ==============================================================================
:CHECK_LOGIN
cls
echo ==============================================================================
echo                 CEK STATUS AKUN CLOUDFLARE
echo ==============================================================================
call :CHECK_NODE

echo.
echo [*] Memeriksa akun Cloudflare...
echo.
call npx.cmd -y wrangler whoami
echo.
echo Tekan sembarang tombol untuk kembali ke menu utama...
pause >nul
goto MENU


:: ==============================================================================
:: PILIHAN 4: GANTI NAMA PROJECT
:: ==============================================================================
:SET_PROJECT_NAME
cls
echo ==============================================================================
echo                 GANTI NAMA PROJECT CLOUDFLARE PAGES
echo ==============================================================================
echo.
echo Nama project saat ini : %PROJECT_NAME%
echo URL target           : https://%PROJECT_NAME%.pages.dev
echo.
set /p NEW_NAME="Masukkan nama project baru (hanya huruf kecil, angka, strip): "
if not "%NEW_NAME%"=="" (
    set PROJECT_NAME=%NEW_NAME%
    echo.
    echo [v] Nama project berhasil diubah menjadi: %PROJECT_NAME%
) else (
    echo.
    echo [-] Nama project tidak berubah.
)
timeout /t 2 >nul
goto MENU


:: ==============================================================================
:: PILIHAN 5: BUKA DASHBOARD CLOUDFLARE
:: ==============================================================================
:OPEN_DASHBOARD
start https://dash.cloudflare.com/?to=/:account/pages
goto MENU


:: ==============================================================================
:: KELUAR
:: ==============================================================================
:KELUAR
cls
echo Terima kasih telah menggunakan Cloudflare Pages Deployer!
timeout /t 2 >nul
exit /b 0
