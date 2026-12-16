[Setup]
AppId=epsonphotoplus-universal-ibay770-x86
AppName=EpsonPhotoPlus-Universal
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\EpsonPhotoPlus-Universal
DefaultGroupName=EpsonPhotoPlus-Universal
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=epsonphotoplus-universal-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=EpsonPhotoPlus-Universal 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\EpsonPhotoPlus-Universal"; Filename: "{app}\epsonphotoplus-universal-x86.exe"
Name: "{autodesktop}\EpsonPhotoPlus-Universal"; Filename: "{app}\epsonphotoplus-universal-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\epsonphotoplus-universal-x86.exe"; Description: "Launch EpsonPhotoPlus-Universal"; Flags: nowait postinstall skipifsilent unchecked
