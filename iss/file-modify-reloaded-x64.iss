[Setup]
AppId=file-modify-reloaded-ibay770-x64
AppName=File Modify Reloaded
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\File Modify Reloaded
DefaultGroupName=File Modify Reloaded
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=file-modify-reloaded-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=File Modify Reloaded 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\File Modify Reloaded"; Filename: "{app}\file-modify-reloaded.exe"
Name: "{autodesktop}\File Modify Reloaded"; Filename: "{app}\file-modify-reloaded.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\file-modify-reloaded.exe"; Description: "Launch File Modify Reloaded"; Flags: nowait postinstall skipifsilent unchecked
