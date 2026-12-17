; BrowserRedone 1.4.0 Inno Setup installer (x64) - adapted from
; installer/BrowserRedone.iss in ibay770/browserredone for the GitHub
; Windows-runner builder. Payload is the flat v1.4.0 portable ZIP tree.
; NOTE: x86 OutputBaseFilename uses "32bit" so it sorts before the x64
; installer in the shared output dir (workflow copies the first exe);
; it is renamed to BrowserRedone-1.4.0-x86-Setup.exe when mirrored.

[Setup]
AppId={{8E3D9A61-4F2B-4E91-9B17-6C0A2D4F8E11}
AppName=BrowserRedone
AppVersion=1.4.0
AppVerName=BrowserRedone 1.4.0 (64-bit (x64))
AppPublisher=BrowserRedone
DefaultDirName={autopf}\BrowserRedone
DefaultGroupName=BrowserRedone
AllowNoIcons=yes
OutputDir=output
OutputBaseFilename=BrowserRedone-1.4.0-x64-Setup
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
UninstallDisplayIcon={app}\BrowserRedone.exe
UninstallDisplayName=BrowserRedone 1.4.0 (64-bit (x64))
VersionInfoVersion=1.4.0.0
VersionInfoProductName=BrowserRedone
VersionInfoProductVersion=1.4.0.0
VersionInfoDescription=BrowserRedone 1.4.0 (64-bit (x64)) Setup
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "payload-x64\BrowserRedone.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x64\shim_x64.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x64\shim_x86.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x64\domains.txt"; DestDir: "{app}"; Flags: onlyifdoesntexist
Source: "payload-x64\allow.txt"; DestDir: "{app}"; Flags: onlyifdoesntexist
Source: "payload-x64\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x64\wayback\*"; DestDir: "{app}\wayback"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "payload-x64\quiet\*"; DestDir: "{app}\quiet"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "payload-x64\fastdl\*"; DestDir: "{app}\fastdl"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\BrowserRedone"; Filename: "{app}\BrowserRedone.exe"
Name: "{group}\README"; Filename: "{app}\README.md"
Name: "{group}\{cm:UninstallProgram,BrowserRedone}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\BrowserRedone"; Filename: "{app}\BrowserRedone.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\BrowserRedone.exe"; Description: "{cm:LaunchProgram,BrowserRedone}"; Flags: nowait postinstall skipifsilent
