[Setup]
AppId=noware-ibay770-x86
AppName=NoWare
AppVersion=2.3.1
AppPublisher=ibay770
DefaultDirName={autopf}\NoWare
DefaultGroupName=NoWare
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=noware-v2.3.1-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=NoWare 2.3.1 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\NoWare"; Filename: "{app}\noware-guest-agent-x86.exe"
Name: "{autodesktop}\NoWare"; Filename: "{app}\noware-guest-agent-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\noware-guest-agent-x86.exe"; Description: "Launch NoWare"; Flags: nowait postinstall skipifsilent unchecked
