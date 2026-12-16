[Setup]
AppId=unlockerextended-ibay770-x86
AppName=UnlockerExtended
AppVersion=2.5.0
AppPublisher=ibay770
DefaultDirName={autopf}\UnlockerExtended
DefaultGroupName=UnlockerExtended
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=unlockerextended-v2.5.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=UnlockerExtended 2.5.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\UnlockerExtended"; Filename: "{app}\unlockerextended-x86.exe"
Name: "{autodesktop}\UnlockerExtended"; Filename: "{app}\unlockerextended-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\unlockerextended-x86.exe"; Description: "Launch UnlockerExtended"; Flags: nowait postinstall skipifsilent unchecked
