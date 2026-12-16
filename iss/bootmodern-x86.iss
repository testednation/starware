[Setup]
AppId=bootmodern-ibay770-x86
AppName=BootModern
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\BootModern
DefaultGroupName=BootModern
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=bootmodern-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=BootModern 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\BootModern"; Filename: "{app}\BootDock-x86.exe"
Name: "{autodesktop}\BootModern"; Filename: "{app}\BootDock-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\BootDock-x86.exe"; Description: "Launch BootModern"; Flags: nowait postinstall skipifsilent unchecked
