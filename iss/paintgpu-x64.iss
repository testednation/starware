[Setup]
AppId=paintgpu-ibay770-x64
AppName=PaintGPU
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\PaintGPU
DefaultGroupName=PaintGPU
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=paintgpu-v1.0.0-setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName=PaintGPU 1.0.0 (x64)

[Files]
Source: "payload-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\PaintGPU"; Filename: "{app}\paintgpu.exe"
Name: "{autodesktop}\PaintGPU"; Filename: "{app}\paintgpu.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\paintgpu.exe"; Description: "Launch PaintGPU"; Flags: nowait postinstall skipifsilent unchecked
