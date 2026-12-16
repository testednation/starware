[Setup]
AppId=nowarevm-ibay770-x64
AppName=NoWareVM
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\NoWareVM
DefaultGroupName=NoWareVM
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=nowarevm-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=NoWareVM 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\NoWareVM"; Filename: "{app}\NoWareVM.exe"
Name: "{autodesktop}\NoWareVM"; Filename: "{app}\NoWareVM.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\NoWareVM.exe"; Description: "Launch NoWareVM"; Flags: nowait postinstall skipifsilent unchecked
