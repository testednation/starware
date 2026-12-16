[Setup]
AppId=voidsearch-ibay770-x86
AppName=VOIDSearch
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\VOIDSearch
DefaultGroupName=VOIDSearch
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=voidsearch-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=VOIDSearch 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\VOIDSearch"; Filename: "{app}\hook-x86.exe"
Name: "{autodesktop}\VOIDSearch"; Filename: "{app}\hook-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\hook-x86.exe"; Description: "Launch VOIDSearch"; Flags: nowait postinstall skipifsilent unchecked
