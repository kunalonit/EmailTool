@echo off
setlocal enabledelayedexpansion
title Python Setup Tool
color 0B

:: Set variables
set "PYTHON_VERSION=3.12.0"
set "PYTHON_URL=https://www.python.org/ftp/python/3.12.0/python-3.12.0-amd64.exe"
set "TEMP_DIR=%TEMP%\PythonSetup"
set "PYTHON_INSTALLER=%TEMP_DIR%\python-installer.exe"

:: Create temp directory
if not exist "%TEMP_DIR%" mkdir "%TEMP_DIR%"

:MAIN_MENU
cls
color 0A
echo.
echo  ==================================================================
echo  Python Setup Tool - Install Python and Essential Packages
echo  ==================================================================
echo.
echo  What will be installed:
echo  - Python %PYTHON_VERSION% (Latest version)
echo  - Flask web framework
echo  - Flask-CORS for cross-origin requests
echo  - Google Generative AI library
echo.
echo  Options:
echo  [1] Install Python and packages
echo  [2] Check current Python version
echo  [3] View installation details
echo  [4] Exit
echo.
set /p choice="Choose option (1-4): "

if "%choice%"=="1" goto START_INSTALLATION
if "%choice%"=="2" goto CHECK_PYTHON
if "%choice%"=="3" goto VIEW_DETAILS
if "%choice%"=="4" goto EXIT
goto MAIN_MENU

:CHECK_PYTHON
cls
color 0E
echo.
echo  Python Version Check
echo  ====================
echo.
python --version >nul 2>&1
if %errorlevel%==0 (
    echo  Python is installed:
    python --version
    echo.
    echo  Installed packages:
    pip list | findstr -i "flask google"
) else (
    echo  Python is not installed
)
echo.
pause
goto MAIN_MENU

:VIEW_DETAILS
cls
color 0C
echo.
echo  Installation Details
echo  ====================
echo.
echo  Python %PYTHON_VERSION%
echo  - Complete Python runtime
echo  - pip package manager
echo  - Standard library
echo.
echo  Flask Web Framework
echo  - Lightweight web framework
echo  - Perfect for API development
echo.
echo  Flask-CORS
echo  - Cross-origin resource sharing
echo  - Essential for web apps
echo.
echo  Google Generative AI
echo  - Official Google AI library
echo  - Access to Gemini models
echo.
echo  Installation path: C:\Users\%USERNAME%\AppData\Local\Programs\Python
echo  Temporary files: %TEMP_DIR%
echo.
pause
goto MAIN_MENU

:START_INSTALLATION
cls
color 0B
echo.
echo  Starting Installation
echo  ====================
echo.

:: Step 1: Check existing Python
call :PROGRESS_BAR "Checking Python installation" 10
python --version >nul 2>&1
if %errorlevel%==0 (
    echo  Python is already installed. Skipping Python installation.
    echo.
    goto INSTALL_PACKAGES
)

:: Step 2: Download Python
call :PROGRESS_BAR "Downloading Python %PYTHON_VERSION%" 25
echo  Downloading from: %PYTHON_URL%
powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-DownloadFile -Uri '%PYTHON_URL%' -OutFile '%PYTHON_INSTALLER%'}" 2>nul
if not exist "%PYTHON_INSTALLER%" (
    powershell -Command "Invoke-WebRequest -Uri '%PYTHON_URL%' -OutFile '%PYTHON_INSTALLER%'"
)
if %errorlevel% neq 0 (
    echo  Download failed! Check your internet connection.
    pause
    goto MAIN_MENU
)

:: Step 3: Install Python
call :PROGRESS_BAR "Installing Python %PYTHON_VERSION%" 50
echo  Running Python installer...
"%PYTHON_INSTALLER%" /quiet InstallAllUsers=1 PrependPath=1 Include_test=0
if %errorlevel% neq 0 (
    echo  Python installation failed!
    pause
    goto MAIN_MENU
)

:: Step 4: Verify Python
call :PROGRESS_BAR "Verifying Python installation" 60
timeout /t 3 >nul
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo  Python verification failed!
    pause
    goto MAIN_MENU
)

:INSTALL_PACKAGES
color 0D
:: Step 5: Upgrade pip
call :PROGRESS_BAR "Upgrading pip" 70
python -m pip install --upgrade pip --quiet
if %errorlevel% neq 0 (
    echo  Pip upgrade had issues, continuing...
)

:: Step 6: Install Flask
call :PROGRESS_BAR "Installing Flask" 80
python -m pip install flask --quiet
if %errorlevel% neq 0 (
    echo  Flask installation failed!
    pause
    goto MAIN_MENU
)

:: Step 7: Install Flask-CORS
call :PROGRESS_BAR "Installing Flask-CORS" 90
python -m pip install flask-cors --quiet
if %errorlevel% neq 2 (
    echo  Flask-CORS installation failed!
    pause
    goto MAIN_MENU
)

:: Step 8: Install Google Generative AI
call :PROGRESS_BAR "Installing Google Generative AI" 95
python -m pip install google-generativeai --quiet
if %errorlevel% neq 0 (
    echo  Google Generative AI installation failed!
    pause
    goto MAIN_MENU
)

:: Step 9: Complete
call :PROGRESS_BAR "Installation completed" 100
color 0A
echo.
echo  ===================================
echo  Installation Complete!
echo  ===================================
echo.
echo  All packages installed successfully!
echo.
echo  Summary:
python --version
echo  - Flask: Installed
echo  - Flask-CORS: Installed
echo  - Google Generative AI: Installed
echo.
echo  You can now start developing with Python!
echo.
echo  Test with: python -c "import flask; print('Flask is ready!')"
echo.

:: Cleanup
if exist "%PYTHON_INSTALLER%" del "%PYTHON_INSTALLER%"
if exist "%TEMP_DIR%" rmdir /s /q "%TEMP_DIR%"

pause
goto MAIN_MENU

:PROGRESS_BAR
set "message=%~1"
set "progress=%~2"
set "bar="
set "spaces="

:: Calculate bar length (30 chars)
set /a "filled=%progress%*30/100"
set /a "empty=30-%filled%"

:: Build progress bar
for /L %%i in (1,1,%filled%) do set "bar=!bar!█"
for /L %%i in (1,1,%empty%) do set "spaces=!spaces!."

echo.
echo  %message%
echo  Progress: [!bar!!spaces!] %progress%%
echo.
timeout /t 2 >nul
goto :eof

:EXIT
cls
color 0E
echo.
echo  ===============================
echo  Thank you for using 
echo  Python Setup Tool!
echo  ===============================
echo.
echo  Happy coding!
echo.
timeout /t 3 >nul
exit /b 0

:ERROR
color 0C
echo.
echo  ===============================
echo  ERROR
echo  ===============================
echo.
echo  Something went wrong during installation.
echo  Please check your internet connection and try again.
echo.
pause
goto MAIN_MENU