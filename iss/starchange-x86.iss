[Setup]
AppId=starchange-ibay770-x86
AppName=StarChange
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\StarChange
DefaultGroupName=StarChange
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=starchange-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=StarChange 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\StarChange"; Filename: "{app}\starchange-x86.exe"
Name: "{autodesktop}\StarChange"; Filename: "{app}\starchange-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\starchange-x86.exe"; Description: "Launch StarChange"; Flags: nowait postinstall skipifsilent unchecked
