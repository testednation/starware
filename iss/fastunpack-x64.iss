[Setup]
AppId=fastunpack-ibay770-x64
AppName=FastUnpack
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\FastUnpack
DefaultGroupName=FastUnpack
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=fastunpack-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=FastUnpack 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\FastUnpack"; Filename: "{app}\qup.exe"
Name: "{autodesktop}\FastUnpack"; Filename: "{app}\qup.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\qup.exe"; Description: "Launch FastUnpack"; Flags: nowait postinstall skipifsilent unchecked
