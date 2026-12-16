[Setup]
AppId=hebkey-ibay770-x64
AppName=hebkey
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\hebkey
DefaultGroupName=hebkey
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=hebkey-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=hebkey 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\hebkey"; Filename: "{app}\hebkey.exe"
Name: "{autodesktop}\hebkey"; Filename: "{app}\hebkey.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\hebkey.exe"; Description: "Launch hebkey"; Flags: nowait postinstall skipifsilent unchecked
