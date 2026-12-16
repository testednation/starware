[Setup]
AppId=justalshell-ibay770-x64
AppName=Justalshell
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\Justalshell
DefaultGroupName=Justalshell
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=justalshell-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=Justalshell 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Justalshell"; Filename: "{app}\justalshell.exe"
Name: "{autodesktop}\Justalshell"; Filename: "{app}\justalshell.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\justalshell.exe"; Description: "Launch Justalshell"; Flags: nowait postinstall skipifsilent unchecked
