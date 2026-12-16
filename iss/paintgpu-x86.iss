[Setup]
AppId=paintgpu-ibay770-x86
AppName=PaintGPU
AppVersion=1.0.0
AppPublisher=ibay770
DefaultDirName={autopf}\PaintGPU
DefaultGroupName=PaintGPU
DisableProgramGroupPage=yes
OutputDir=output
OutputBaseFilename=paintgpu-v1.0.0-setup-32bit
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName=PaintGPU 1.0.0 (x86)

[Files]
Source: "payload-x86\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\PaintGPU"; Filename: "{app}\paintgpu-x86.exe"
Name: "{autodesktop}\PaintGPU"; Filename: "{app}\paintgpu-x86.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\paintgpu-x86.exe"; Description: "Launch PaintGPU"; Flags: nowait postinstall skipifsilent unchecked
