[Setup]
AppId=byte_stinker-ibay770-x86
AppName=byte_stinker
AppVersion=1.2.0
AppPublisher=ibay770
DefaultDirName={autopf}\byte_stinker
DefaultGroupName=byte_stinker
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=byte_stinker-1.2.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=byte_stinker 1.2.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\byte_stinker"; Filename: "{app}\byte_stinker-x86.exe"
Name: "{autodesktop}\byte_stinker"; Filename: "{app}\byte_stinker-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\byte_stinker-x86.exe"; Description: "Launch byte_stinker"; Flags: nowait postinstall skipifsilent unchecked
