[Setup]
AppId=exescript-ibay770-x86
AppName=StarPack
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\StarPack
DefaultGroupName=StarPack
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=exescript-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=StarPack 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\StarPack"; Filename: "{app}\exescript-x86.exe"
Name: "{autodesktop}\StarPack"; Filename: "{app}\exescript-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\exescript-x86.exe"; Description: "Launch StarPack"; Flags: nowait postinstall skipifsilent unchecked
