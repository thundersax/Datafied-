@echo off
setlocal
cd /d "%~dp0"

rem Edit DEVICE if SDK Manager shows another id for your watch.
set DEVICE=epix2pro51mm
set OUT=bin\CfgProbe.prg

rem 1) Find the SDK that SDK Manager marked as active.
set CFG=%APPDATA%\Garmin\ConnectIQ\current-sdk.cfg
if not exist "%CFG%" goto :nosdk
set /p SDK=<"%CFG%"
if not exist "%SDK%\bin\monkeyc.bat" goto :nosdk

rem 2) Java is needed for the compiler and for the key generator.
where java >nul 2>nul
if errorlevel 1 goto :nojava

rem 3) The device profile must be downloaded in SDK Manager.
if not exist "%APPDATA%\Garmin\ConnectIQ\Devices\%DEVICE%" goto :nodevice

rem 4) Create the developer key once. Keep developer_key.der safe and private.
if exist developer_key.der goto :haskey
echo Creating developer_key.der ...
java tools\GenKey.java developer_key.der
if errorlevel 1 goto :fail
:haskey

rem 5) Compile.
if not exist bin mkdir bin
call "%SDK%\bin\monkeyc.bat" -d %DEVICE% -f monkey.jungle -o "%OUT%" -y developer_key.der -w
if errorlevel 1 goto :fail
echo.
echo Done: %OUT%
echo Copy it to GARMIN\Apps on the watch.
pause
exit /b 0

:nosdk
echo Connect IQ SDK not found. Open SDK Manager, download an SDK and choose Use as active SDK.
goto :fail
:nojava
echo Java not found. Install JDK 17 or newer, then open a new Command Prompt and run again.
goto :fail
:nodevice
echo Device "%DEVICE%" is not installed. Devices found on this PC:
dir /b "%APPDATA%\Garmin\ConnectIQ\Devices"
echo Download the tactix 7 AMOLED in SDK Manager or fix DEVICE in this file and in manifest.xml.
goto :fail
:fail
echo.
echo Build stopped.
pause
exit /b 1
