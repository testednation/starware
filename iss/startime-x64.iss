[Setup]
AppId=startime-ibay770-x64
AppName=StarTime
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\StarTime
DefaultGroupName=StarTime
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=startime-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=StarTime 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\StarTime"; Filename: "{app}\startime.exe"
Name: "{autodesktop}\StarTime"; Filename: "{app}\startime.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\startime.exe"; Description: "Launch StarTime"; Flags: nowait postinstall skipifsilent unchecked
