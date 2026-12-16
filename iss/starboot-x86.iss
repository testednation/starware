[Setup]
AppId=starboot-ibay770-x86
AppName=StarBoot
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\StarBoot
DefaultGroupName=StarBoot
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=starboot-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=StarBoot 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\StarBoot"; Filename: "{app}\starboot-x86.exe"
Name: "{autodesktop}\StarBoot"; Filename: "{app}\starboot-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\starboot-x86.exe"; Description: "Launch StarBoot"; Flags: nowait postinstall skipifsilent unchecked
