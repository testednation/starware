[Setup]
AppId=bootmodern-ibay770-x64
AppName=BootModern
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\BootModern
DefaultGroupName=BootModern
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=bootmodern-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=BootModern 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\BootModern"; Filename: "{app}\BootDock-x64.exe"
Name: "{autodesktop}\BootModern"; Filename: "{app}\BootDock-x64.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\BootDock-x64.exe"; Description: "Launch BootModern"; Flags: nowait postinstall skipifsilent unchecked
