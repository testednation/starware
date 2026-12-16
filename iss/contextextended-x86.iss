[Setup]
AppId=contextextended-ibay770-x86
AppName=ContextExtended
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\ContextExtended
DefaultGroupName=ContextExtended
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=contextextended-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=ContextExtended 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\ContextExtended"; Filename: "{app}\cexedit-x86.exe"
Name: "{autodesktop}\ContextExtended"; Filename: "{app}\cexedit-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\cexedit-x86.exe"; Description: "Launch ContextExtended"; Flags: nowait postinstall skipifsilent unchecked
