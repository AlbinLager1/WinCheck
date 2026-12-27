# Windows-Script

A PowerShell script that checks Windows security settings and reports what should be changed

## What does it do?

The script checks these settings:

- Windows Firewall is on for all profiles
- Microsoft Defender real-time protection is on
- Defender virus definitions are at most 3 days old
- User Account Control (UAC) is on
- SMBv1 is off
- File extensions are visible in File Explorer
- Controlled Folder Access is on

It only reads settings and never changes anything on your computer.

## Screenshot

![Windows-Script running in a terminal and showing the result of each check](images/screenshot.png)

![Flowchart of how the script checks each security setting](images/flowchart.png)

## Requirements

- Windows 10/11
- PowerShell 5.1 or a later version
- The script must be executed as an administrator

## How to run the script

Through the `run.bat` file

1. Double-click the `run.bat` file and allow it to be executed as administrator

From the terminal:

1. Open Windows PowerShell as administrator and locate the script's folder
2. In the terminal you will need to input `Set-ExecutionPolicy -Scope Process Bypass` before executing the script
3. After that you execute `.\Windows-Script.ps1` in the terminal 

## Flags

- `-Help` shows the help text in the terminal
- `-Version` shows the script's current version

Example: `.\Windows-Script.ps1 -Help`

## Features that are being worked on

- More security checks
- Ability to detect processes from questionable locations
- A function that monitors processes (port+process+CPU) in relation to each other
