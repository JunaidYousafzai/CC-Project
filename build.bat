@echo off
echo ========================================
echo Building Calculator Project
echo ========================================

echo.
echo Step 1: Generating Scanner from JFlex...
set CLASSPATH=lib\cup.jar
java -jar lib\jflex.jar -d src src\Scanner.jflex
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Scanner generation failed!
    pause
    exit /b 1
)

echo.
echo Step 2: Generating Parser from CUP...
java -jar lib\cup-generator.jar -destdir src -parser Parser -symbols sym src\Parser.cup
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Parser generation failed!
    pause
    exit /b 1
)

echo.
echo Step 3: Compiling Java files...
javac -cp "src;lib\cup.jar" src\*.java
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Compilation failed!
    pause
    exit /b 1
)

echo.
echo ========================================
echo Build completed successfully!
echo ========================================
echo.
echo To run the calculator, use: run.bat
pause
