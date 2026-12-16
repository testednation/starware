[Setup]
AppId=contextextended-ibay770-x64
AppName=ContextExtended
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\ContextExtended
DefaultGroupName=ContextExtended
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=contextextended-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=ContextExtended 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\ContextExtended"; Filename: "{app}\cexedit.exe"
Name: "{autodesktop}\ContextExtended"; Filename: "{app}\cexedit.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\cexedit.exe"; Description: "Launch ContextExtended"; Flags: nowait postinstall skipifsilent unchecked
