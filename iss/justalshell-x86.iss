[Setup]
AppId=justalshell-ibay770-x86
AppName=Justalshell
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\Justalshell
DefaultGroupName=Justalshell
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=justalshell-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=Justalshell 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Justalshell"; Filename: "{app}\justalshell-x86.exe"
Name: "{autodesktop}\Justalshell"; Filename: "{app}\justalshell-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\justalshell-x86.exe"; Description: "Launch Justalshell"; Flags: nowait postinstall skipifsilent unchecked
