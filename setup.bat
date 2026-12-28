: This script is fetching all dependencies via packman.

@echo off
setlocal

cd /d "%~dp0" || exit /b 1
set "PACKMAN=tools\packman\packman.cmd"
set PLATFORM=windows-x86_64

echo Updating git submodules ...

where /q git
if errorlevel 1 (
    echo Cannot find git on PATH! Please initialize submodules manually and rerun.
    exit /b 1
) ELSE (
    git submodule sync --recursive || exit /b 1
    git submodule update --init --recursive || exit /b 1
)

echo Fetching dependencies ...

call "%PACKMAN%" pull --platform %PLATFORM% dependencies.xml
if errorlevel 1 goto error

if not exist ".vscode\" (
    echo Setting up VS Code workspace ...
    xcopy ".vscode-default\*" ".vscode" /i /y || exit /b 1
)

exit /b 0

:error
echo Failed to fetch dependencies!
exit /b 1
