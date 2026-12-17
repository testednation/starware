; AudioReloaded unified Inno Setup script (x64 + x86 payloads).
; Build (Inno Setup 6, Windows): ISCC.exe installer\AudioReloaded.iss
; Expects flat payload folders dist\x64\ and dist\x86\ next to the repo
; root (same layout as the portable ZIPs). Installs the x64 payload on
; 64-bit Windows and the x86 payload on 32-bit Windows.
; NOTE: Inno Setup 6 installers need Windows 7+; for XP use
; AudioReloaded-XP.iss (Inno 5) or the XP portable ZIP.
#define MyAppName "AudioReloaded"
#define MyAppVersion "0.1.1"
#define MyAppPublisher "AudioReloaded contributors"

[Setup]
AppId=audioreloaded-ibay770
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
SetupIconFile=payload-x64\x64\assets\icon.ico
UninstallDisplayIcon={app}\assets\icon.ico
DefaultDirName={autopf}\AudioReloaded
DefaultGroupName=AudioReloaded
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=AudioReloaded-{#MyAppVersion}-Setup
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x86 x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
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
Source: "payload-x64\x64\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion; Check: Is64BitInstallMode
Source: "payload-x64\x86\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion; Check: not Is64BitInstallMode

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
