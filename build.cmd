@echo off
setlocal
cd /d "%~dp0"
set "CSC=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
if not exist "%CSC%" set "CSC=%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe"
if not exist "%CSC%" (
    echo The Windows .NET Framework C# compiler could not be found.
    exit /b 1
)
if not exist build\data mkdir build\data
"%CSC%" /nologo /optimize+ /target:exe /out:build\AutofillQuery.exe src\AutofillQuery.cs src\SessionControl.cs src\NativeConsole.cs src\IntentModel.cs src\Suggestions.cs src\ShellPlugin.cs src\PathIndex.cs src\ToolHelp.cs
if errorlevel 1 exit /b 1
"%CSC%" /nologo /optimize+ /target:winexe /out:build\CmdAutofill.Agent.exe /reference:System.Windows.Forms.dll /reference:System.Drawing.dll src\ConsoleAgent.cs src\SessionControl.cs src\NativeConsole.cs src\IntentModel.cs src\Suggestions.cs src\ShellPlugin.cs src\PathIndex.cs src\ToolHelp.cs
if errorlevel 1 exit /b 1
"%CSC%" /nologo /optimize+ /target:exe /main:CmdAutofill.Checks /out:build\Checks.exe src\IntentModel.cs src\Suggestions.cs src\ShellPlugin.cs src\PathIndex.cs src\ToolHelp.cs src\NativeConsole.cs src\CmdSession.cs src\PromptStream.cs tests\Checks.cs tests\PluginChecks.cs
if errorlevel 1 exit /b 1
copy /y data\packages.tsv build\data\packages.tsv >nul
if errorlevel 1 exit /b 1
copy /y data\software.tsv build\data\software.tsv >nul
if errorlevel 1 exit /b 1
build\Checks.exe "%CD%\data" "%CD%\build\data"
if errorlevel 1 exit /b 1
echo Built the local completion engine. From an existing CMD window, call run.cmd.
