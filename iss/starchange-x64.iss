[Setup]
AppId=starchange-ibay770-x64
AppName=StarChange
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\StarChange
DefaultGroupName=StarChange
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=starchange-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=StarChange 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\StarChange"; Filename: "{app}\starchange.exe"
Name: "{autodesktop}\StarChange"; Filename: "{app}\starchange.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\starchange.exe"; Description: "Launch StarChange"; Flags: nowait postinstall skipifsilent unchecked
