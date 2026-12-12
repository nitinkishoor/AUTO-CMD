@echo off
if not exist "%~dp0build\AutofillQuery.exe" call "%~dp0build.cmd"
if not exist "%~dp0build\CmdAutofill.Agent.exe" call "%~dp0build.cmd"
if not exist "%~dp0build\CmdAutofill.Agent.exe" exit /b 1
if /i "%~1"=="stop" goto stop
if /i "%~1"=="status" goto status
if "%~1"=="" goto enable
if /i "%~1"=="start" goto enable
if /i "%~1"=="restart" goto enable
echo Usage: call run.cmd [start^|stop^|restart^|status]
exit /b 1

:enable
"%~dp0build\AutofillQuery.exe" --enable
if errorlevel 1 exit /b 1
doskey /macros | findstr /b /i /l "ls=" >nul
if not errorlevel 1 exit /b 0
where ls >nul 2>&1
if not errorlevel 1 exit /b 0
doskey ls=dir $*
set "CMDAUTOFILL_ADDED_LS=1"
exit /b 0

:stop
"%~dp0build\AutofillQuery.exe" --stop
if errorlevel 1 exit /b 1
if defined CMDAUTOFILL_ADDED_LS (
    doskey /macros | findstr /x /l /c:"ls=dir $*" >nul
    if not errorlevel 1 doskey ls=
    set "CMDAUTOFILL_ADDED_LS="
)
exit /b 0

:status
"%~dp0build\AutofillQuery.exe" --status
exit /b %errorlevel%
