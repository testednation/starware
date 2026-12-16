[Setup]
AppId=explorerextended-ibay770-x64
AppName=explorerextended
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\explorerextended
DefaultGroupName=explorerextended
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=explorerextended-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=explorerextended 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\explorerextended"; Filename: "{app}\ExplorerExtended.exe"
Name: "{autodesktop}\explorerextended"; Filename: "{app}\ExplorerExtended.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\ExplorerExtended.exe"; Description: "Launch explorerextended"; Flags: nowait postinstall skipifsilent unchecked
