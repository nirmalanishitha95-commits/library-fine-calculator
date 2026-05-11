@echo off
echo ============================================
echo  Library Fine Calculator - Startup Script
echo ============================================
echo.

:: Check if running as admin
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [INFO] Requesting Administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

echo [1/4] Starting MySQL80 service...
net start MySQL80 2>&1
if %errorLevel% neq 0 (
    echo [WARN] MySQL80 might already be running or failed to start.
)

echo [2/4] Waiting for MySQL to initialize...
timeout /t 5 /nobreak >nul

echo [3/4] Setting up the database...
set MYSQL_EXE="C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
if exist %MYSQL_EXE% (
    %MYSQL_EXE% -u root -pNishitha@6361 -e "source C:\Users\nirma\Downloads\java-library_fine_calculator-main\java-library_fine_calculator-main\LibraryFineCalculator\database_setup.sql" 2>&1
    echo [3/4] Database setup complete!
) else (
    echo [WARN] MySQL CLI not found, skipping DB setup (DB may already exist)
)

echo [4/4] Launching the web application...
echo       URL: http://localhost:8090/LibraryFineCalculator/
echo.
cd /d "C:\Users\nirma\Downloads\java-library_fine_calculator-main\java-library_fine_calculator-main\LibraryFineCalculator"
call mvn org.eclipse.jetty.ee10:jetty-ee10-maven-plugin:12.0.32:run

pause
