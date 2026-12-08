@echo off
net session >nul 2>&1 || (echo Right-click this file and choose "Run as administrator". & pause & exit /b 1)
set "DIR=%ProgramFiles%\ClassicExplorer-Watercolor"
set "OLD="
if exist "%DIR%\previous.txt" set /p OLD=<"%DIR%\previous.txt"
if not defined OLD (echo No record of your old DLL. Nothing changed. & pause & exit /b 1)
regsvr32 /s "%OLD%" || (echo Could not register "%OLD%". & pause & exit /b 1)
echo Back to "%OLD%". Sign out and sign back in.
pause
