[Setup]
AppId=bootrecovery-ibay770-x86
AppName=Bootrecovery
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\Bootrecovery
DefaultGroupName=Bootrecovery
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=bootrecovery-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=Bootrecovery 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Bootrecovery"; Filename: "{app}\bootrecovery-x86.exe"
Name: "{autodesktop}\Bootrecovery"; Filename: "{app}\bootrecovery-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\bootrecovery-x86.exe"; Description: "Launch Bootrecovery"; Flags: nowait postinstall skipifsilent unchecked
