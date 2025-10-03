@echo off
:: ==============================================
::  XAMPP MySQL + Apache Service Uninstall
::  aur Shutdown Script Remove
:: ==============================================
::  Script Created By : Sikandar Khan Sherwani
:: ==============================================
title XAMPP Services Uninstall

echo ==============================================
echo   XAMPP MySQL + Apache Service Uninstall
echo   and Shutdown Script Remove
echo ==============================================
echo   Script Created By : Sikandar Khan Sherwani
echo ==============================================
echo.

:: -----------------------------
:: 1. Stop & Remove MySQL Service
:: -----------------------------
echo [1] MySQL Service stopping/removing...
net stop mysql >nul 2>&1
sc delete mysql >nul 2>&1
echo MySQL service deleted.
echo.

:: -----------------------------
:: 2. Stop & Remove Apache Service
:: -----------------------------
echo [2] Apache Service stopping/removing...
net stop Apache >nul 2>&1
sc delete Apache >nul 2>&1
echo Apache service deleted.
echo.

:: -----------------------------
:: 3. Delete Shutdown Script
:: -----------------------------
echo [3] Shutdown script deleteing...
if exist "C:\xampp\stop_xampp_services.bat" (
    del "C:\xampp\stop_xampp_services.bat"
    echo Shutdown script delete ho gaya.
) else (
    echo Shutdown script file not available.
)
echo.

:: -----------------------------
:: 4. Remove Group Policy Entries
:: -----------------------------
echo [4] Shutdown script removeing in Group Policy...
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Group Policy\Scripts\Shutdown\0\0" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Group Policy\Scripts\Shutdown" /v DisplayName /f >nul 2>&1
echo Group Policy entries removed.
echo.

:: -----------------------------
:: Done
:: -----------------------------
echo ==============================================
echo   Uninstall Completed!
echo   - MySQL service removed
echo   - Apache service removed
echo   - Shutdown script deleted
echo   - Group Policy cleanuped
echo ==============================================
echo   Script Created By : Sikandar Khan Sherwani
echo ==============================================
pause
