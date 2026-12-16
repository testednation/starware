[Setup]
AppId=unlockerextended-ibay770-x64
AppName=UnlockerExtended
AppVersion=2.5.0
AppPublisher=ibay770
DefaultDirName={autopf}\UnlockerExtended
DefaultGroupName=UnlockerExtended
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=unlockerextended-v2.5.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=UnlockerExtended 2.5.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\UnlockerExtended"; Filename: "{app}\unlockerextended.exe"
Name: "{autodesktop}\UnlockerExtended"; Filename: "{app}\unlockerextended.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\unlockerextended.exe"; Description: "Launch UnlockerExtended"; Flags: nowait postinstall skipifsilent unchecked
