<h1>Toni's Technician Tool</h1>

Bundled applications:

- Hitman Pro
- Malwarebytes installer
- Process Explorer
- Revo Uninstaller
- GPU-Z
- CoreTemp
- AppReadWriteCounter

Other features:

Generation of system HTML report (with notetaking functionality)
System information at a glance
Shortcuts to common system utilities and functions (Windows administrative tools and SFC/DISM)

to use this tool from any system (with admin perms) 

use the following command.
```
powershell -C "irm 'https://raw.githubusercontent.com/ToniMorton/TonisTechTool/refs/heads/main/updater.ps1' | iex"
```
<b>NOTE: Windows defender may classify this updater/command as malware. it is not. it is the behavour of it (downloading a EXE and starting it) that is flagged!</b>


<b>REQUIRES: Microsoft Visual C++ Redistributable Packages for Visual Studio 2015 Installed on system before it can run!!! the updater ps1 will install it if it is missing!!</b>

VirusTotal results: https://www.virustotal.com/gui/file/c727263b5d9a3da86965f34506208c78cd8a5d9760412164acaa14b37b7e78b9/detection
