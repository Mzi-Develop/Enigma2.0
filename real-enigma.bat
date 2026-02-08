@echo off
title Realistic Enigma Machine Simulator v2.0
color 0F
cls

echo ============================================
echo   REALISTIC ENIGMA MACHINE SIMULATOR v2.0
echo          Historical Accuracy Mode
echo ============================================
echo.

REM Проверка наличия PHP
where php >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo ERROR: PHP is not installed or not in PATH!
    echo Please install PHP from https://www.php.net
    echo.
    pause
    exit /b 1
)

REM Проверка версии PHP
php -r "if (version_compare(PHP_VERSION, '7.4.0') < 0) { echo 'PHP 7.4+ required'; exit(1); }"
if %ERRORLEVEL% neq 0 (
    echo ERROR: PHP 7.4 or higher is required!
    echo.
    pause
    exit /b 1
)

REM Запуск PHP скрипта
echo Starting Realistic Enigma Machine...
echo Historical accuracy mode enabled
echo.
php "%~dp0real-enigma.php"

REM Если скрипт завершился с ошибкой
if %ERRORLEVEL% neq 0 (
    echo.
    echo Program terminated with error code %ERRORLEVEL%
    pause
)

exit /b 0