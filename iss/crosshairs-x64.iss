[Setup]
AppId=crosshairs-ibay770-x64
AppName=Crosshairs
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\Crosshairs
DefaultGroupName=Crosshairs
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=crosshairs-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=Crosshairs 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Crosshairs"; Filename: "{app}\Crosshairs.exe"
Name: "{autodesktop}\Crosshairs"; Filename: "{app}\Crosshairs.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\Crosshairs.exe"; Description: "Launch Crosshairs"; Flags: nowait postinstall skipifsilent unchecked
