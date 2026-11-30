@echo off
setlocal
color b
title Optimize Script

:: --- Administrator check (relaunches itself as administrator if needed) ---
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Administrator rights required, relaunching...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo computer optimize begin...
timeout /t 2 >nul

:: --- 1) Windows Temp folder ---
echo [1/6] Cleaning Windows Temp...
del /s /f /q "%SystemRoot%\Temp\*" >nul 2>&1
for /d %%D in ("%SystemRoot%\Temp\*") do rd /s /q "%%D" >nul 2>&1

:: --- 2) User Temp folder ---
echo [2/6] Cleaning user Temp...
del /s /f /q "%TEMP%\*" >nul 2>&1
for /d %%D in ("%TEMP%\*") do rd /s /q "%%D" >nul 2>&1

:: --- 3) Stuck print jobs ---
echo [3/6] Clearing print queue...
net stop spooler /y >nul 2>&1
del /f /q "%SystemRoot%\System32\spool\PRINTERS\*" >nul 2>&1
net start spooler >nul 2>&1

:: --- 4) Windows Update download cache ---
echo [4/6] Clearing Windows Update cache...
net stop wuauserv >nul 2>&1
net stop bits >nul 2>&1
del /s /f /q "%SystemRoot%\SoftwareDistribution\Download\*" >nul 2>&1
for /d %%D in ("%SystemRoot%\SoftwareDistribution\Download\*") do rd /s /q "%%D" >nul 2>&1
net start bits >nul 2>&1
net start wuauserv >nul 2>&1

:: --- 5) Recent files list ---
echo [5/6] Clearing recent files list...
del /f /q "%APPDATA%\Microsoft\Windows\Recent\*" >nul 2>&1

:: --- 6) DNS cache ---
echo [6/6] Flushing DNS cache...
ipconfig /flushdns >nul 2>&1

:: Prefetch is intentionally not deleted: Windows 10 uses this folder
:: to launch programs faster, deleting it slows down first launches.
:: To enable it anyway, remove the :: at the start of the line below.
:: del /f /q "%SystemRoot%\Prefetch\*" >nul 2>&1

cls
echo computer optimize done...
timeout /t 2 >nul
exit
