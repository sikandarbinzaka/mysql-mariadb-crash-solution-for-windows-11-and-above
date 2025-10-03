@echo off
:: ==============================================
::  XAMPP MySQL + Apache Service Setup
::  with Auto Shutdown Script
:: ==============================================
::  Script Created By : Sikandar Khan Sherwani
:: ==============================================
title XAMPP Services Setup

echo ==============================================
echo   XAMPP MySQL + Apache Service Setup
echo   with Auto Shutdown Script
echo ==============================================
echo   Script Created By : Sikandar Khan Sherwani
echo ==============================================
echo.

:: -----------------------------
:: 1. Install MySQL as service
:: -----------------------------
echo [1] MySQL Service installing...
sc stop mysql >nul 2>&1
sc delete mysql >nul 2>&1

"C:\xampp\mysql\bin\mysqld.exe" --install mysql --defaults-file="C:\xampp\mysql\bin\my.ini"
if %ERRORLEVEL%==0 (
    echo MySQL service successfully installed.
    net start mysql
) else (
    echo MySQL service installation failed.
)

echo.

:: -----------------------------
:: 2. Install Apache as service
:: -----------------------------
echo [2] Apache Service installing...
sc stop Apache >nul 2>&1
sc delete Apache >nul 2>&1

"C:\xampp\apache\bin\httpd.exe" -k install -n "Apache"
if %ERRORLEVEL%==0 (
    echo Apache service successfully installed.
    net start Apache
) else (
    echo Apache service installation faild.
)

echo.

:: -----------------------------
:: 3. Create shutdown script
:: -----------------------------
echo [3] Preparing Shutdown script...

(
echo @echo off
echo echo Apache and MySQL Services stopping...
echo net stop Apache
echo net stop mysql
) > C:\xampp\stop_xampp_services.bat

echo Shutdown script created
echo.

:: -----------------------------
:: 4. Register Shutdown script in Group Policy
:: -----------------------------
echo [4] Adding Shutdown script in Group Policy...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Group Policy\Scripts\Shutdown" /v DisplayName /t REG_SZ /d "Stop XAMPP Services" /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Group Policy\Scripts\Shutdown\0\0" /v Script /t REG_SZ /d "C:\xampp\stop_xampp_services.bat" /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Group Policy\Scripts\Shutdown\0\0" /v Parameters /t REG_SZ /d "" /f >nul 2>&1

echo Shutdown script successfully registered.
echo.

:: -----------------------------
:: Done
:: -----------------------------
echo ==============================================
echo   Setup Successfully Completed!
echo   - MySQL service installed
echo   - Apache service installed
echo   - Shutdown script registered
echo ==============================================
echo   Script Created By : Sikandar Khan Sherwani
echo ==============================================
pause
