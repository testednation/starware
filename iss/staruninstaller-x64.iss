[Setup]
AppId=staruninstaller-ibay770-x64
AppName=StarUninstaller
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\StarUninstaller
DefaultGroupName=StarUninstaller
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=staruninstaller-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=StarUninstaller 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\StarUninstaller"; Filename: "{app}\staruninstaller.exe"
Name: "{autodesktop}\StarUninstaller"; Filename: "{app}\staruninstaller.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\staruninstaller.exe"; Description: "Launch StarUninstaller"; Flags: nowait postinstall skipifsilent unchecked
