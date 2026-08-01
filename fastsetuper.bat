@echo off
chcp 65001 > nul
title FastSetuper
color 0a
:menu
cls
echo v0.0.1 by Verrotten (a.k.a BoredUnskill)                                                                 
echo Fast setup for your Windows Tools
echo ┌──────────────────────────────────────────────────────────────────────────┐
echo │ Main Page                                                             [X]│
echo ├──────────────────────────────────────────────────────────────────────────┤
echo │ Setup/Installers:                                                        │
echo │ ╔1. Utilities                                                            │
echo │ ╬2. Browsers                                                             │
echo │ Other Software                                                           │
echo │ ╔3. Tools                                                                │
echo │ ╬4. Windows Activation                                                   │
echo └──────────────────────────────────────────────────────────────────────────┘
set /p choice=Enter your choice: 

if "%choice%"=="1" goto utilities
if "%choice%"=="2" goto browsers
goto menu

:utilities
cls
echo v0.0.1 by NeckShotted                                                                  
echo Fast setup for your Windows Tools
echo (Before installing other programs in LazySetuper, make sure you have installed at least one of these package managers)
echo ┌──────────────────────────────────────────────────────────────────────────┐
echo │ Utilities                                                             [X]│
echo ├──────────────────────────────────────────────────────────────────────────┤
echo │ ╔1. Scoop(should be installed)                                           │
echo │ ╬2. Cholocatey (should be installed)                                     │
echo │ ╬3. NuGet (should be installed)                                          │
echo │ ╬4. GIT (should be installed)                                            │
echo │ ╬5. Python (should be installed)                                         │
echo └──────────────────────────────────────────────────────────────────────────┘
set /p choice=Enter your choice: 

if "%choice%"=="1" goto scoop_install
if "%choice%"=="2" goto chocolatey_install
if "%choice%"=="3" goto nuget_install
if "%choice%"=="4" goto git_install
if "%choice%"=="5" goto python_install
goto utilities

:git_install
cls
curl -L -o git-installer.exe https://github.com/git-for-windows/git/releases/download/v2.49.0.windows.1/Git-2.49.0-64-bit.exe
start /wait git-installer.exe
del git-installer.exe
echo Done!
goto menu

:scoop_install
cls
powershell -Command "Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser"
powershell -Command "Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression"
powershell -Command "iwr get.scoop.sh -useb | iex"
echo Scoop installation is done!
pause
exit

:chocolatey_install
cls
@"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -InputFormat None -ExecutionPolicy Bypass -Command "iex ((New-Object System.Net.WebClient).DownloadString('https://chocolatey.org/install.ps1'))" && SET "PATH=%PATH%;%ALLUSERSPROFILE%\chocolatey\bin"
echo Chocolatey installation is done!
pause
goto menu

:nuget_install
curl -o nuget.exe https://dist.nuget.org/win-x86-commandline/latest/nuget.exe
start /wait nuget.exe
del nuget.exe
goto menu

:python_install
curl -L -o python-installer.exe "https://www.python.org/ftp/python/3.9.9/python-3.9.9.exe"
start /wait python-installer.exe
del python-installer.exe
goto menu

:browsers
cls
echo v0.0.1 by NeckShotted                                                                  
echo Fast setup for your Windows Tools
echo ┌──────────────────────────────────────────────────────────────────────────┐
echo │ Choose Engine                                                         [X]│
echo ├──────────────────────────────────────────────────────────────────────────┤
echo │ ╔1. Fire-Fox Engine                                                      │
echo │ ╬2. Chromium Engine                                                      │
echo │ ╬3. Other                                                                │
echo └──────────────────────────────────────────────────────────────────────────┘
set /p choice=Enter your choice: 

if "%choice%"=="1" goto firefox
if "%choice%"=="2" goto chromium
if "%choice%"=="3" goto neither
goto menu

:firefox
cls
echo v0.0.1 by NeckShotted                                                                  
echo Fast setup for your Windows Tools
echo ┌──────────────────────────────────────────────────────────────────────────┐
echo │ Browsers                                                              [X]│
echo ├──────────────────────────────────────────────────────────────────────────┤
echo │ ╔1. FireFox                                                              │
echo │ ╬2. Chromium                                                             │
echo │ ╬3. Other                                                                │
echo └──────────────────────────────────────────────────────────────────────────┘
set /p choice=Enter your choice: 

if "%choice%"=="1" goto firefox_install
if "%choice%"=="2" goto chromium_install
if "%choice%"=="3" goto neither
goto menu

:firefox_install
curl -L -o firefox-installer.exe "https://download.mozilla.org/?product=firefox-latest-ssl&os=win64&lang=en-US"
start firefox-installer.exe
start /wait firefox-installer.exe
del firefox-installer.exe
goto menu

:chromium
cls
echo v0.0.1 by NeckShotted                                                                  
echo Fast setup for your Windows Tools
echo ┌──────────────────────────────────────────────────────────────────────────┐
echo │ Browsers                                                              [X]│
echo ├──────────────────────────────────────────────────────────────────────────┤
echo │ ╔1. Chrome                                                               │
echo │ ╬2. Chromium                                                             │
echo │ ╬3. Yandex                                                               │
echo │ ╬4. Vivaldi                                                              │
echo └──────────────────────────────────────────────────────────────────────────┘
set /p choice=Enter your choice: 

if "%choice%"=="1" goto chrome_install
if "%choice%"=="2" goto chromium_install
if "%choice%"=="3" goto yandex_install
if "%choice%"=="4" goto vivaldi_install
goto menu

:chrome_install
curl -L -o chrome-installer.exe "https://dl.google.com/chrome/install/latest/chrome_installer.exe"
start /wait chrome-installer.exe
del chrome-installer.exe
echo Done!
goto menu

:yandex_install
curl -L -o yandex-installer.exe "https://browser.yandex.com/download?os=win&bitness=64&statpromo=true&darktheme=1&banerid=6300000000&portal_testids=1114347%2F-1&signature=Zvik8uBBsNMIQeLR9zg0K95J8pcdtRAOXwvwHae6x8l1YzTcmTopo4gtaSiq0Jf%2Br1ifhaF42s6abKgD2vGckg%3D%3D"
start /wait yandex-browser-installer.exe
del yandex-browser-installer.exe
echo Done!
goto menu

:chromium_install
curl -L -o chromium.zip "https://download-chromium.appspot.com/dl/Win?type=snapshots"
echo Just unzip it and use.
pause
goto menu

:vivaldi_install
curl -L -o vivaldi-installer.exe "https://downloads.vivaldi.com/stable/Vivaldi.7.3.3635.9.x64.exe"
start /wait vivaldi-installer.exe
del vivaldi-installer.exe
echo Done!
goto menu