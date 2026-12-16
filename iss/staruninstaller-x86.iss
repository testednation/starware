[Setup]
AppId=staruninstaller-ibay770-x86
AppName=StarUninstaller
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\StarUninstaller
DefaultGroupName=StarUninstaller
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=staruninstaller-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=StarUninstaller 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\StarUninstaller"; Filename: "{app}\staruninstaller-x86.exe"
Name: "{autodesktop}\StarUninstaller"; Filename: "{app}\staruninstaller-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\staruninstaller-x86.exe"; Description: "Launch StarUninstaller"; Flags: nowait postinstall skipifsilent unchecked
