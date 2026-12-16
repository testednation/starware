[Setup]
AppId=bootrecovery-ibay770-x64
AppName=Bootrecovery
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\Bootrecovery
DefaultGroupName=Bootrecovery
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=bootrecovery-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=Bootrecovery 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Bootrecovery"; Filename: "{app}\bootrecovery-x64.exe"
Name: "{autodesktop}\Bootrecovery"; Filename: "{app}\bootrecovery-x64.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\bootrecovery-x64.exe"; Description: "Launch Bootrecovery"; Flags: nowait postinstall skipifsilent unchecked
