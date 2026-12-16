[Setup]
AppId=stardroid-ibay770-x64
AppName=StarDroid
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\StarDroid
DefaultGroupName=StarDroid
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=stardroid-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=StarDroid 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\StarDroid"; Filename: "{app}\stardroid-host.exe"
Name: "{autodesktop}\StarDroid"; Filename: "{app}\stardroid-host.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\stardroid-host.exe"; Description: "Launch StarDroid"; Flags: nowait postinstall skipifsilent unchecked
