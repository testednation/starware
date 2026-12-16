[Setup]
AppId=dwmw-ibay770-x64
AppName=dwmw
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\dwmw
DefaultGroupName=dwmw
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=dwmw-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=dwmw 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\dwmw"; Filename: "{app}\dwmw.exe"
Name: "{autodesktop}\dwmw"; Filename: "{app}\dwmw.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\dwmw.exe"; Description: "Launch dwmw"; Flags: nowait postinstall skipifsilent unchecked
