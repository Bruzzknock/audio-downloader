@echo off
setlocal

rem Ensure we run from the repo root
pushd "%~dp0" >nul

rem Activate virtual environment if present
if exist "venv\Scripts\activate.bat" (
    call "venv\Scripts\activate.bat"
)

rem Accept URL and optional format (default mp4) via args or prompt
set VIDEO_URL=%~1
set VIDEO_FORMAT=%~2

if "%VIDEO_URL%"=="" (
    set /p VIDEO_URL=Enter YouTube URL: 
)

if "%VIDEO_FORMAT%"=="" (
    set /p VIDEO_FORMAT=Enter desired format [mp4]: 
)

if "%VIDEO_FORMAT%"=="" (
    set VIDEO_FORMAT=mp4
)

if "%VIDEO_URL%"=="" (
    echo No URL provided. Exiting.
    popd >nul
    exit /b 1
)

python "download.py" "%VIDEO_URL%" "%VIDEO_FORMAT%"
set EXIT_CODE=%ERRORLEVEL%

popd >nul
exit /b %EXIT_CODE%
