[Setup]
AppId=file-modify-reloaded-ibay770-x86
AppName=File Modify Reloaded
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\File Modify Reloaded
DefaultGroupName=File Modify Reloaded
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=file-modify-reloaded-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=File Modify Reloaded 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\File Modify Reloaded"; Filename: "{app}\file-modify-reloaded-x86.exe"
Name: "{autodesktop}\File Modify Reloaded"; Filename: "{app}\file-modify-reloaded-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\file-modify-reloaded-x86.exe"; Description: "Launch File Modify Reloaded"; Flags: nowait postinstall skipifsilent unchecked
