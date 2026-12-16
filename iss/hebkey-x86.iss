[Setup]
AppId=hebkey-ibay770-x86
AppName=hebkey
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\hebkey
DefaultGroupName=hebkey
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=hebkey-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=hebkey 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\hebkey"; Filename: "{app}\hebkey-x86.exe"
Name: "{autodesktop}\hebkey"; Filename: "{app}\hebkey-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\hebkey-x86.exe"; Description: "Launch hebkey"; Flags: nowait postinstall skipifsilent unchecked
