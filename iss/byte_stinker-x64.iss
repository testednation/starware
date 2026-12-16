[Setup]
AppId=byte_stinker-ibay770-x64
AppName=byte_stinker
AppVersion=1.2.0
AppPublisher=ibay770
DefaultDirName={autopf}\byte_stinker
DefaultGroupName=byte_stinker
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=byte_stinker-1.2.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=byte_stinker 1.2.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\byte_stinker"; Filename: "{app}\byte_stinker.exe"
Name: "{autodesktop}\byte_stinker"; Filename: "{app}\byte_stinker.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\byte_stinker.exe"; Description: "Launch byte_stinker"; Flags: nowait postinstall skipifsilent unchecked
