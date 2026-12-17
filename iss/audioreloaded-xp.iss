; AudioReloaded XP Inno Setup script - Inno Setup 5.6.x ONLY.
; Inno Setup 6+ installers do not run on Windows XP; 5.6.1 was the
; last XP-capable release. Build: ISCC.exe installer\AudioReloaded-XP.iss
; (with Inno 5.6.1). Expects flat payload folder dist\xp\ (XP ZIP layout:
; audioreloadedctl-xp.exe + audioreloaded-gui.exe + presets + docs).
; No service/APO on XP - this just installs the folder + shortcuts.
#define MyAppName "AudioReloaded"
#define MyAppVersion "0.1.0"
#define MyAppPublisher "AudioReloaded contributors"

[Setup]
AppId=audioreloaded-ibay770-xp
AppName={#MyAppName} (XP edition)
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={pf}\AudioReloaded
DefaultGroupName=AudioReloaded
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=AudioReloaded-{#MyAppVersion}-Setup-XP
Compression=lzma
SolidCompression=yes
PrivilegesRequired=none
MinVersion=5.1

[Tasks]
Name: "desktopicon"; Description: "Desktop shortcut for AudioReloaded"; GroupDescription: "Shortcuts:"; Flags: unchecked
Name: "autostart"; Description: "Start the tray flyout when I log on"; GroupDescription: "AudioReloaded:"; Flags: unchecked

[Files]
Source: "payload-xp\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{group}\AudioReloaded"; Filename: "{app}\audioreloaded-gui.exe"
Name: "{group}\AudioReloaded XP help"; Filename: "{app}\docs\XP.md"
Name: "{group}\AudioReloaded presets (command line)"; Filename: "{cmd}"; Parameters: "/k ""{app}\audioreloadedctl-xp.exe"" presets"; WorkingDir: "{app}"
Name: "{userdesktop}\AudioReloaded"; Filename: "{app}\audioreloaded-gui.exe"; Tasks: desktopicon
Name: "{userstartup}\AudioReloaded tray"; Filename: "{app}\audioreloaded-gui.exe"; Parameters: "--tray"; Tasks: autostart

[Run]
Filename: "{app}\audioreloaded-gui.exe"; Description: "Open AudioReloaded now"; \
  Flags: nowait postinstall skipifsilent unchecked
