[Setup]
AppId=addressextended-ibay770-x86
AppName=AddressExtended
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\AddressExtended
DefaultGroupName=AddressExtended
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=addressextended-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=AddressExtended 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\AddressExtended"; Filename: "{app}\a-x86.exe"
Name: "{autodesktop}\AddressExtended"; Filename: "{app}\a-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\a-x86.exe"; Description: "Launch AddressExtended"; Flags: nowait postinstall skipifsilent unchecked
