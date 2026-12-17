; WinStallReloaded 2.3.3 UNIFIED installer: one Setup.exe, x64 payload on
; 64-bit Windows, x86 payload on 32-bit Windows. Combined payload zip is
; supplied as x86_zip (payload-x64\ + payload-x86\) so it compiles once.
[Setup]
AppId=winstallreloaded-ibay770-unified
AppName=WinStallReloaded
AppVersion=2.3.3
AppPublisher=ibay770
DefaultDirName={autopf}\WinStallReloaded
DefaultGroupName=WinStallReloaded
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=WinStallReloaded-2.3.3-Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
ArchitecturesAllowed=x64compatible x86compatible
ArchitecturesInstallIn64BitMode=x64compatible
UninstallDisplayName=WinStallReloaded 2.3.3 (Unified x64/x86)

[Files]
Source: "payload-x86\payload-x64\WinStallReloaded-2.3.3-x64.exe"; DestDir: "{app}"; DestName: "WinStallReloaded.exe"; Flags: ignoreversion; Check: Is64BitInstallMode
Source: "payload-x86\payload-x86\WinStallReloaded-2.3.3-x86.exe"; DestDir: "{app}"; DestName: "WinStallReloaded.exe"; Flags: ignoreversion; Check: not Is64BitInstallMode
Source: "payload-x86\payload-x64\drivers\refs\*"; DestDir: "{app}\drivers\refs"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "payload-x86\payload-x64\README.md"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\WinStallReloaded"; Filename: "{app}\WinStallReloaded.exe"
Name: "{group}\WinStallReloaded Beginner Windows Setup"; Filename: "{app}\WinStallReloaded.exe"; Parameters: "/setup"
Name: "{group}\WinStallReloaded Repair Boot Only"; Filename: "{app}\WinStallReloaded.exe"; Parameters: "/bootonly"
Name: "{autodesktop}\WinStallReloaded"; Filename: "{app}\WinStallReloaded.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\WinStallReloaded.exe"; Description: "Launch WinStallReloaded"; Flags: nowait postinstall skipifsilent unchecked
