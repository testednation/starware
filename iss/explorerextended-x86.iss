[Setup]
AppId=explorerextended-ibay770-x86
AppName=explorerextended
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\explorerextended
DefaultGroupName=explorerextended
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=explorerextended-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=explorerextended 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\explorerextended"; Filename: "{app}\ExplorerExtended-x86.exe"
Name: "{autodesktop}\explorerextended"; Filename: "{app}\ExplorerExtended-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\ExplorerExtended-x86.exe"; Description: "Launch explorerextended"; Flags: nowait postinstall skipifsilent unchecked
