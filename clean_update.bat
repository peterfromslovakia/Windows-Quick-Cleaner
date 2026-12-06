@echo off
setlocal enabledelayedexpansion
:: Safe Cleaner by Peter Obala
:: Version 1.1 - 2026
:: Author: Peter Obala

:: Check if the script is running as administrator
reg query "HKU\S-1-5-19" >nul 2>&1
if %errorlevel% neq 0 (
    echo The script is not running as administrator. Restarting with administrator privileges...
    powershell -command "Start-Process '%~0' -Verb runAs"
    exit /b
)

:: Display header
echo =====================================================
echo Safe Cleaner - Developed by Peter Obala
echo Version 1.1 - 2026
echo =====================================================

:: Cleaning menu
echo Select folders to clean:
echo [1] Only SoftwareDistribution (Windows Update Cache)
echo [2] Only Windows\Temp
echo [3] Only AppData Local Temp
echo [4] All three (default)
echo =====================================================
set /p choice=Enter your choice (1-4):

:: Folder selection
set "dirpath1="
set "dirpath2="
set "dirpath3="

if "%choice%"=="1" set "dirpath1=C:\Windows\SoftwareDistribution"
if "%choice%"=="2" set "dirpath2=C:\Windows\Temp"
if "%choice%"=="3" set "dirpath3=%LOCALAPPDATA%\Temp"
if "%choice%"=="4" (
    set "dirpath1=C:\Windows\SoftwareDistribution"
    set "dirpath2=C:\Windows\Temp"
    set "dirpath3=%LOCALAPPDATA%\Temp"
)

:: Initialization of counters
set "deleted_files=0"
set "failed_files=0"

:: Cleaning
echo =====================================================
echo Cleaning folders...
echo =====================================================

if defined dirpath1 (
    echo Cleaning folder: %dirpath1%
    for /r "%dirpath1%" %%f in (*) do (
        powershell -command "Remove-Item -Path '%%f' -Force -ErrorAction SilentlyContinue"
        if !errorlevel! equ 0 (
            set /a deleted_files+=1
        ) else (
            set /a failed_files+=1
            echo %%f >> failed_files.txt
        )
    )
)
if defined dirpath2 (
    echo Cleaning folder: %dirpath2%
    for /r "%dirpath2%" %%f in (*) do (
        powershell -command "Remove-Item -Path '%%f' -Force -ErrorAction SilentlyContinue"
        if !errorlevel! equ 0 (
            set /a deleted_files+=1
        ) else (
            set /a failed_files+=1
            echo %%f >> failed_files.txt
        )
    )
)
if defined dirpath3 (
    echo Cleaning folder: %dirpath3%
    for /r "%dirpath3%" %%f in (*) do (
        powershell -command "Remove-Item -Path '%%f' -Force -ErrorAction SilentlyContinue"
        if !errorlevel! equ 0 (
            set /a deleted_files+=1
        ) else (
            set /a failed_files+=1
            echo %%f >> failed_files.txt
        )
    )
)

:: Displaying results
echo =====================================================
echo  Safe Cleaner by Peter Obala - Results:
echo  Successfully deleted: %deleted_files%
echo  Failed to delete: %failed_files%
if exist failed_files.txt (
    echo  List of files that could not be deleted:
    echo =====================================================
    type failed_files.txt
    del failed_files.txt
) else (
    echo  All files were successfully deleted.
)
echo =====================================================
echo Operation completed.
pause
