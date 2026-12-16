[Setup]
AppId=PatchPEExtended-ibay770-x86
AppName=PatchPEExtended
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\PatchPEExtended
DefaultGroupName=PatchPEExtended
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=PatchPEExtended-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=PatchPEExtended 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\PatchPEExtended"; Filename: "{app}\PatchPEExtended-x86.exe"
Name: "{autodesktop}\PatchPEExtended"; Filename: "{app}\PatchPEExtended-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\PatchPEExtended-x86.exe"; Description: "Launch PatchPEExtended"; Flags: nowait postinstall skipifsilent unchecked
