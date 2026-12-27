# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

A single PowerShell script (`Windows-Script.ps1`) that reads Windows security settings and reports which ones should be changed. Targets Windows 10/11 and PowerShell 5.1+, so avoid PowerShell 7-only syntax (`??`, `?.`, ternaries, `&&`/`||` pipeline chains).

## Running

There is no build, lint config, or test suite. The script must run from an **elevated** (Administrator) shell or it exits with an error.

```powershell
.\Windows-Script.ps1            # run all checks
.\Windows-Script.ps1 -Help      # usage text
.\Windows-Script.ps1 -Version   # version string (update it here when bumping versions)
```

`run.bat` is a double-click launcher. With no arguments it checks for admin rights (`net session`) and, if missing, relaunches itself elevated through a UAC prompt. It then runs the script by its own folder (`%~dp0`, since elevation starts in `System32`) with `-NoProfile -ExecutionPolicy Bypass`, prints a finished/error line based on the exit code, and pauses. `-Help`/`-Version` are forwarded without elevating.

Syntax-check without running (doesn't need admin):

```powershell
$errs = $null; [void][System.Management.Automation.Language.Parser]::ParseFile("$PWD\Windows-Script.ps1", [ref]$null, [ref]$errs); $errs
```

If PSScriptAnalyzer is installed: `Invoke-ScriptAnalyzer .\Windows-Script.ps1`.

## Script structure

The script runs top to bottom with no functions doing real work:

1. `-Version` / `-Help` switches print and `exit 0`.
2. Guard checks, each exiting with code 1: `$env:OS` must be Windows, the OS caption must contain "Windows 10" or "Windows 11", and the process must be elevated.
3. A series of independent checks (firewall profiles, Defender real-time protection, Defender signature age, UAC, SMBv1, hidden file extensions, Controlled Folder Access). Each check is its own `try { ... } catch { ... }` block that:
   - reads one value from a cmdlet (`Get-NetFirewallProfile`, `Get-MpComputerStatus`, `Get-MpPreference`, `Get-SmbServerConfiguration`) or a registry key via `Get-ItemProperty`,
   - prints `[OK]` in green or `[WARNING]` in red with `Write-Host -ForegroundColor`,
   - prints `[ERROR] Could not check <X> status` in the `catch`.

`$ErrorActionPreference = "Stop"` is set globally, so any non-terminating error inside a check, including a bad parameter value such as a misspelled color name, falls through to that check's `catch` and shows up as an `[ERROR]` line, not as a script crash.

To add a check, copy an existing `try`/`catch` block and keep the same `[OK]`/`[WARNING]`/`[ERROR]` prefixes and colors.

## In-progress state: output helper

Earlier versions wrote every result to `report.txt` (UTF-8, via `Out-File -Append -Encoding UTF8`) alongside console output. The current script only writes to the console: `$report` is commented out and `Write-Result` is an empty stub, apparently meant to become a shared output helper. `README.md` and the `-Help` text describe terminal output only. Keep these in sync when changing how output works. `report.txt` is still gitignored.

## Conventions

- Comments sometimes use Swedish. User-facing output is English.
- Work goes through PRs to `main` (often from a `dev` branch).
