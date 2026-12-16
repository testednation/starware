[Setup]
AppId=startime-ibay770-x86
AppName=StarTime
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\StarTime
DefaultGroupName=StarTime
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=startime-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=StarTime 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\StarTime"; Filename: "{app}\startime-x86.exe"
Name: "{autodesktop}\StarTime"; Filename: "{app}\startime-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\startime-x86.exe"; Description: "Launch StarTime"; Flags: nowait postinstall skipifsilent unchecked
