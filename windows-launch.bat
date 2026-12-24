@echo off
rem PIXODO desktop launcher for Windows - opens the app in Edge/Chrome app mode
setlocal
set "APP=%~dp0index.html"
set "URL=file:///%APP:\=/%"
set "BROWSER="
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not defined BROWSER if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if not defined BROWSER if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "BROWSER=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not defined BROWSER (
  echo No Edge or Chrome found. Open index.html in a browser instead.
  pause
  exit /b 1
)
start "" "%BROWSER%" --app="%URL%" --window-size=820,1100
