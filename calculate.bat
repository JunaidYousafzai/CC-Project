@echo off
echo ========================================
echo Scientific Calculator
echo ========================================
echo.

if "%~1"=="" (
    echo Usage: calculate.bat "expression"
    echo.
    echo Examples:
    echo   calculate.bat "3 + 4 * 2"
    echo   calculate.bat "sin(0.5)"
    echo   calculate.bat "pow(2, 10)"
    echo   calculate.bat "(5 + 3) * 2"
    echo.
    pause
    exit /b 1
)

echo %~1 > temp_calc.txt
Get-Content temp_calc.txt | java -cp "src;lib/cup.jar" Main
del temp_calc.txt
