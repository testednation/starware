[Setup]
AppId=fastredirect-ibay770-x64
AppName=FastRedirect
AppVersion=2.0.1
AppPublisher=ibay770
DefaultDirName={autopf}\FastRedirect
DefaultGroupName=FastRedirect
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=fastredirect-v2.0.1-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=FastRedirect 2.0.1 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\FastRedirect"; Filename: "{app}\fr_inject64.exe"
Name: "{autodesktop}\FastRedirect"; Filename: "{app}\fr_inject64.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\fr_inject64.exe"; Description: "Launch FastRedirect"; Flags: nowait postinstall skipifsilent unchecked
