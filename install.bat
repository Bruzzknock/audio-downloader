@echo off
setlocal

rem Run from repo root
pushd "%~dp0" >nul

set VENV_DIR=.venv

rem Create virtual environment if missing
if not exist "%VENV_DIR%\\Scripts\\python.exe" (
    echo Creating virtual environment in %VENV_DIR%...
    py -m venv "%VENV_DIR%"
)

rem Activate environment
call "%VENV_DIR%\\Scripts\\activate.bat"

rem Ensure pip is up to date
python -m pip install --upgrade pip

rem Install dependencies
python -m pip install -r requirements.txt

popd >nul
endlocal
