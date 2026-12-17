; BrowserRedone 1.4.0 Inno Setup installer (x86) - adapted from
; installer/BrowserRedone.iss in ibay770/browserredone for the GitHub
; Windows-runner builder. Payload is the flat v1.4.0 portable ZIP tree.
; NOTE: x86 OutputBaseFilename uses "32bit" so it sorts before the x64
; installer in the shared output dir (workflow copies the first exe);
; it is renamed to BrowserRedone-1.4.0-x86-Setup.exe when mirrored.

[Setup]
AppId={{8E3D9A61-4F2B-4E91-9B17-6C0A2D4F8E12}
AppName=BrowserRedone
AppVersion=1.4.0
AppVerName=BrowserRedone 1.4.0 (32-bit (x86))
AppPublisher=BrowserRedone
DefaultDirName={autopf}\BrowserRedone
DefaultGroupName=BrowserRedone
AllowNoIcons=yes
OutputDir=output
OutputBaseFilename=BrowserRedone-1.4.0-32bit-Setup
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
UninstallDisplayIcon={app}\BrowserRedone.exe
UninstallDisplayName=BrowserRedone 1.4.0 (32-bit (x86))
VersionInfoVersion=1.4.0.0
VersionInfoProductName=BrowserRedone
VersionInfoProductVersion=1.4.0.0
VersionInfoDescription=BrowserRedone 1.4.0 (32-bit (x86)) Setup
ArchitecturesAllowed=x86compatible

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "payload-x86\BrowserRedone.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x86\shim_x64.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x86\shim_x86.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x86\domains.txt"; DestDir: "{app}"; Flags: onlyifdoesntexist
Source: "payload-x86\allow.txt"; DestDir: "{app}"; Flags: onlyifdoesntexist
Source: "payload-x86\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x86\wayback\*"; DestDir: "{app}\wayback"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "payload-x86\quiet\*"; DestDir: "{app}\quiet"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "payload-x86\fastdl\*"; DestDir: "{app}\fastdl"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\BrowserRedone"; Filename: "{app}\BrowserRedone.exe"
Name: "{group}\README"; Filename: "{app}\README.md"
Name: "{group}\{cm:UninstallProgram,BrowserRedone}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\BrowserRedone"; Filename: "{app}\BrowserRedone.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\BrowserRedone.exe"; Description: "{cm:LaunchProgram,BrowserRedone}"; Flags: nowait postinstall skipifsilent
