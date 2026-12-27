# Windows-Script
## Purpose and goal: 

This project was built because I was limited when it came to securing my PC. I only use Windows Defender as an anti virus program which is the main reason why I wanted to optimize my PC as much as I could and make it as secure as possible.

The main goal was to make a script that could check settings related to security.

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

## Installation 
1. On my github page press the **Code** button that is green 
2. Choose the option **Download ZIP**
3. After downloading, extract the file (ZIP)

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
