[Setup]
AppId=crosshairs-ibay770-x86
AppName=Crosshairs
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\Crosshairs
DefaultGroupName=Crosshairs
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=crosshairs-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=Crosshairs 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Crosshairs"; Filename: "{app}\Crosshairs-x86.exe"
Name: "{autodesktop}\Crosshairs"; Filename: "{app}\Crosshairs-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\Crosshairs-x86.exe"; Description: "Launch Crosshairs"; Flags: nowait postinstall skipifsilent unchecked
