: This script sets up a Visual Studio 2022 solution.

@echo off
setlocal

cd /d "%~dp0" || exit /b 1
set "PRESET_SUFFIX="

if "%~1"=="ci" (
    set "PRESET_SUFFIX=-ci"
)

: Fetch dependencies.
call ".\setup.bat"
if errorlevel 1 exit /b 1

: Configuration.
set PRESET=windows-vs2022%PRESET_SUFFIX%
set TOOLSET=host=x86
set "CMAKE_EXE=tools\.packman\cmake\bin\cmake.exe"

: Configure solution by running cmake.
echo Configuring Visual Studio solution ...
"%CMAKE_EXE%" --preset %PRESET% -T %TOOLSET%
if errorlevel 1 (
    echo Failed to configure solution!
    exit /b 1
)

: Success.
exit /b 0
