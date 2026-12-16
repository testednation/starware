[Setup]
AppId=addressextended-ibay770-x64
AppName=AddressExtended
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\AddressExtended
DefaultGroupName=AddressExtended
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=addressextended-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=AddressExtended 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\AddressExtended"; Filename: "{app}\a-x64.exe"
Name: "{autodesktop}\AddressExtended"; Filename: "{app}\a-x64.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\a-x64.exe"; Description: "Launch AddressExtended"; Flags: nowait postinstall skipifsilent unchecked
