[Setup]
AppId=paper-studio-ibay770-x64
AppName=Paper Studio
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\Paper Studio
DefaultGroupName=Paper Studio
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=paper-studio-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=Paper Studio 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Paper Studio"; Filename: "{app}\PaperStudio.exe"
Name: "{autodesktop}\Paper Studio"; Filename: "{app}\PaperStudio.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\PaperStudio.exe"; Description: "Launch Paper Studio"; Flags: nowait postinstall skipifsilent unchecked
