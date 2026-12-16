[Setup]
AppId=exescript-ibay770-x64
AppName=StarPack
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\StarPack
DefaultGroupName=StarPack
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=exescript-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=StarPack 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\StarPack"; Filename: "{app}\exescript.exe"
Name: "{autodesktop}\StarPack"; Filename: "{app}\exescript.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\exescript.exe"; Description: "Launch StarPack"; Flags: nowait postinstall skipifsilent unchecked
