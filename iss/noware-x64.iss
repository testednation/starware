[Setup]
AppId=noware-ibay770-x64
AppName=NoWare
AppVersion=2.3.1
AppPublisher=ibay770
DefaultDirName={autopf}\NoWare
DefaultGroupName=NoWare
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=noware-v2.3.1-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=NoWare 2.3.1 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\NoWare"; Filename: "{app}\noware-guest-agent.exe"
Name: "{autodesktop}\NoWare"; Filename: "{app}\noware-guest-agent.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\noware-guest-agent.exe"; Description: "Launch NoWare"; Flags: nowait postinstall skipifsilent unchecked
