[Setup]
AppId=voidsearch-ibay770-x64
AppName=VOIDSearch
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\VOIDSearch
DefaultGroupName=VOIDSearch
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=voidsearch-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=VOIDSearch 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\VOIDSearch"; Filename: "{app}\hook.exe"
Name: "{autodesktop}\VOIDSearch"; Filename: "{app}\hook.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\hook.exe"; Description: "Launch VOIDSearch"; Flags: nowait postinstall skipifsilent unchecked
