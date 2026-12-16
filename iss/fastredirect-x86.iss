[Setup]
AppId=fastredirect-ibay770-x86
AppName=FastRedirect
AppVersion=2.0.1
AppPublisher=ibay770
DefaultDirName={autopf}\FastRedirect
DefaultGroupName=FastRedirect
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=fastredirect-v2.0.1-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=FastRedirect 2.0.1 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\FastRedirect"; Filename: "{app}\fr_inject32.exe"
Name: "{autodesktop}\FastRedirect"; Filename: "{app}\fr_inject32.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\fr_inject32.exe"; Description: "Launch FastRedirect"; Flags: nowait postinstall skipifsilent unchecked
