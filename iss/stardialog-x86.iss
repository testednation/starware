[Setup]
AppId=stardialog-ibay770-x86
AppName=stardialog
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\stardialog
DefaultGroupName=stardialog
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=stardialog-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=stardialog 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\stardialog"; Filename: "{app}\stardialog_wow-x86.exe"
Name: "{autodesktop}\stardialog"; Filename: "{app}\stardialog_wow-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\stardialog_wow-x86.exe"; Description: "Launch stardialog"; Flags: nowait postinstall skipifsilent unchecked
