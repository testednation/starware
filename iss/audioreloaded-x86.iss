; AudioReloaded 32-bit Inno Setup script (x86 payload only).
; Build (Inno Setup 6, Windows): ISCC.exe installer\AudioReloaded-x86.iss
; Expects flat payload folder dist\x86\ (same layout as the x86 ZIP).
; Runs on 32-bit and 64-bit Windows 7+. For XP use AudioReloaded-XP.iss.
#define MyAppName "AudioReloaded"
#define MyAppVersion "0.1.1"
#define MyAppPublisher "AudioReloaded contributors"

[Setup]
AppId=audioreloaded-ibay770-x86
AppName={#MyAppName} (32-bit)
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
SetupIconFile=payload-x86\assets\icon.ico
UninstallDisplayIcon={app}\assets\icon.ico
DefaultDirName={autopf}\AudioReloaded
DefaultGroupName=AudioReloaded
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=AudioReloaded-{#MyAppVersion}-Setup-x86
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x86 x64compatible
PrivilegesRequired=admin
WizardStyle=modern
MinVersion=6.1

[Tasks]
Name: "service"; Description: "Install and start the AudioReloaded service (recommended)"; GroupDescription: "AudioReloaded:"
Name: "gui"; Description: "Beginner window + tray flyout shortcuts"; GroupDescription: "AudioReloaded:"; Flags: checkedonce
Name: "autostart"; Description: "Start the tray flyout when I log on"; GroupDescription: "AudioReloaded:"; Flags: checkedonce
Name: "desktopicon"; Description: "Desktop shortcut for AudioReloaded"; GroupDescription: "Shortcuts:"; Flags: unchecked
Name: "apo"; Description: "Register the system-effects APO so presets apply to ALL audio (advanced; registry is backed up first, uninstall restores it)"; GroupDescription: "Advanced:"; Flags: unchecked

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{group}\AudioReloaded"; Filename: "{app}\audioreloaded-gui.exe"; IconFilename: "{app}\assets\icon.ico"; Tasks: gui
Name: "{group}\AudioReloaded status (command line)"; Filename: "{cmd}"; Parameters: "/k ""{app}\audioreloadedctl.exe"" status"; WorkingDir: "{app}"; IconFilename: "{app}\assets\icon.ico"
Name: "{group}\AudioReloaded presets (command line)"; Filename: "{cmd}"; Parameters: "/k ""{app}\audioreloadedctl.exe"" presets"; WorkingDir: "{app}"; IconFilename: "{app}\assets\icon.ico"
Name: "{group}\Beginner guide"; Filename: "{app}\docs\BEGINNERS.md"
Name: "{autodesktop}\AudioReloaded"; Filename: "{app}\audioreloaded-gui.exe"; IconFilename: "{app}\assets\icon.ico"; Tasks: desktopicon
Name: "{userstartup}\AudioReloaded tray"; Filename: "{app}\audioreloaded-gui.exe"; Parameters: "--tray"; IconFilename: "{app}\assets\icon.ico"; Tasks: autostart

[Run]
Filename: "powershell.exe"; Parameters: "-ExecutionPolicy Bypass -File ""{app}\scripts\install.ps1"""; \
  WorkingDir: "{app}"; Flags: runhidden waituntilterminated; \
  StatusMsg: "Installing AudioReloaded service..."; Tasks: service
Filename: "powershell.exe"; Parameters: "-ExecutionPolicy Bypass -File ""{app}\scripts\register-apo.ps1"""; \
  WorkingDir: "{app}"; Flags: runhidden waituntilterminated; \
  StatusMsg: "Registering AudioReloaded APO (registry backed up)..."; Tasks: apo
Filename: "{app}\audioreloaded-gui.exe"; Description: "Open AudioReloaded now"; \
  Flags: nowait postinstall skipifsilent unchecked; Tasks: gui

[UninstallRun]
Filename: "powershell.exe"; Parameters: "-ExecutionPolicy Bypass -File ""{app}\scripts\uninstall.ps1"""; \
  WorkingDir: "{app}"; Flags: runhidden waituntilterminated; RunOnceId: "UninstallService"
