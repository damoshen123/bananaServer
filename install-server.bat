@echo off
echo Installing dependencies...
npm install > npm-install-log.txt 2>&1
if %ERRORLEVEL% neq 0 (
    echo.
    echo ==================================================
    echo ERROR: npm install failed. Check npm-install-log.txt for details.
    echo ==================================================
    echo.
    pause
    exit /b %ERRORLEVEL%
)

echo Dependencies installed successfully.
