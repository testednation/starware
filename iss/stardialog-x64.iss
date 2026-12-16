[Setup]
AppId=stardialog-ibay770-x64
AppName=stardialog
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\stardialog
DefaultGroupName=stardialog
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=stardialog-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=stardialog 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\stardialog"; Filename: "{app}\stardialog_inject.exe"
Name: "{autodesktop}\stardialog"; Filename: "{app}\stardialog_inject.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\stardialog_inject.exe"; Description: "Launch stardialog"; Flags: nowait postinstall skipifsilent unchecked
