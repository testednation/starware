[Setup]
AppId=PatchPEExtended-ibay770-x64
AppName=PatchPEExtended
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\PatchPEExtended
DefaultGroupName=PatchPEExtended
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=PatchPEExtended-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=PatchPEExtended 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\PatchPEExtended"; Filename: "{app}\PatchPEExtended.exe"
Name: "{autodesktop}\PatchPEExtended"; Filename: "{app}\PatchPEExtended.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\PatchPEExtended.exe"; Description: "Launch PatchPEExtended"; Flags: nowait postinstall skipifsilent unchecked
