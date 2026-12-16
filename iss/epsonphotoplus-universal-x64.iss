[Setup]
AppId=epsonphotoplus-universal-ibay770-x64
AppName=EpsonPhotoPlus-Universal
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\EpsonPhotoPlus-Universal
DefaultGroupName=EpsonPhotoPlus-Universal
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=epsonphotoplus-universal-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=EpsonPhotoPlus-Universal 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\EpsonPhotoPlus-Universal"; Filename: "{app}\epsonphotoplus-universal.exe"
Name: "{autodesktop}\EpsonPhotoPlus-Universal"; Filename: "{app}\epsonphotoplus-universal.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\epsonphotoplus-universal.exe"; Description: "Launch EpsonPhotoPlus-Universal"; Flags: nowait postinstall skipifsilent unchecked
