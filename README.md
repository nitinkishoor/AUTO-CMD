# AUTO CMD
SOURCE       :  NITIN KISHOOR S
GITHUB ID    : nitinkishoor
Linkedin ID  : www.linkedin.com/in/nitinkishoors

UDATED AS OF  12/12/2026


CMD Autofill adds local suggestions to **existing CMD and PowerShell sessions**. It uses the same trained model and path lookup in both shells.

## Command Prompt

Open CMD as usual and run this from the project folder. From another folder, replace `run.cmd` with its quoted full path.

```cmd
call run.cmd
```

The project builds its own Windows console adapter. It attaches to the current CMD session and shows a suggestion popup beside the prompt. It adds an `ls` alias for `dir` when CMD has no existing `ls` macro or executable.

Use `call run.cmd stop` to disable Autofill, `call run.cmd restart` to reload the current build, and `call run.cmd status` to check the current session. To replace the executable with a new build, stop Autofill in the CMD sessions using this project, run `build.cmd`, and then run `call run.cmd start`. If you previously loaded Clink in that CMD window, open a clean CMD using `cmd /d` before starting this version.

The adapter recognizes the drive-and-path CMD prompt. In Windows Terminal, it uses the active window title to identify the correct console tab. Enable the terminal title in the title bar or use Windows Console Host if your Terminal settings hide the title. [Windows Terminal title settings](https://learn.microsoft.com/en-us/windows/terminal/customize-settings/appearance#use-active-terminal-title-as-application-title)

## PowerShell

Run these commands in your existing PowerShell session from the project folder.

```powershell
Import-Module .\plugin\CmdAutofill.psm1
Enable-CmdAutofill
```

If Windows PowerShell blocks the local module under its default execution policy, run 
`Set-ExecutionPolicy -Scope Process RemoteSigned` 
in that session before importing. PowerShell 7.2 or newer with PSReadLine 2.2.2 or newer supports live predictions. Windows PowerShell 5.1 supports the Tab shortcut. 
`Disable-CmdAutofill` 


Try it

 `open downloads` or `open desktop` |


