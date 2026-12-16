[Setup]
AppId=paper-studio-ibay770-x86
AppName=Paper Studio
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\Paper Studio
DefaultGroupName=Paper Studio
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=paper-studio-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=Paper Studio 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Paper Studio"; Filename: "{app}\PaperStudio-x86.exe"
Name: "{autodesktop}\Paper Studio"; Filename: "{app}\PaperStudio-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\PaperStudio-x86.exe"; Description: "Launch Paper Studio"; Flags: nowait postinstall skipifsilent unchecked
