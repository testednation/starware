[Setup]
AppId=nowarevm-ibay770-x86
AppName=NoWareVM
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\NoWareVM
DefaultGroupName=NoWareVM
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=nowarevm-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=NoWareVM 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\NoWareVM"; Filename: "{app}\NoWareVM-x86.exe"
Name: "{autodesktop}\NoWareVM"; Filename: "{app}\NoWareVM-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\NoWareVM-x86.exe"; Description: "Launch NoWareVM"; Flags: nowait postinstall skipifsilent unchecked
