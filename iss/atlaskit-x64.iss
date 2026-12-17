; AtlasKit 1.21.0 Inno Setup installer - adapted from installer/AtlasKit.iss in
; ibay770/atlaskit for the GitHub Windows-runner builder. Payload is the exact
; staged tree from the v1.21.0 portable ZIP (both exes, profiles\, README,
; install/uninstall scripts) plus atlas-kit.ico for the setup icon only.
; Both arch slots compile this same script/output (payload-x64\ differs).

[Setup]
AppId={{8E4C1F62-3B7A-4D19-9A55-6C0E2F7B4A31}
AppName=AtlasKit
AppVersion=1.21.0
AppVerName=AtlasKit
AppPublisher=AtlasKit
VersionInfoVersion=1.21.0
VersionInfoProductName=AtlasKit
VersionInfoDescription=Windows 11 AI removal and tweaks Setup
DefaultDirName={autopf}\AtlasKit
DefaultGroupName=AtlasKit
DisableProgramGroupPage=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
SetupIconFile=payload-x64\atlas-kit.ico
OutputDir=output
OutputBaseFilename=AtlasKit-1.21.0-setup
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
UninstallDisplayName=AtlasKit 1.21.0
UninstallDisplayIcon={app}\AtlasKit.exe
AllowNoIcons=yes
CloseApplications=yes
RestartApplications=no
SetupLogging=yes

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked
Name: "purgeonuninstall"; Description: "On uninstall, also delete %ProgramData%\AtlasKit (journals and settings - this makes every applied change unrevertable)"; GroupDescription: "Uninstall:"; Flags: unchecked

[Files]
Source: "payload-x64\AtlasKit.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x64\AtlasKit32.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x64\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x64\install.cmd"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x64\uninstall.cmd"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x64\AtlasKit.Install.ps1"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x64\profiles\*"; DestDir: "{app}\profiles"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\AtlasKit"; Filename: "{app}\AtlasKit.exe"; Comment: "Windows 11 AI removal and tweaks"
Name: "{group}\{cm:UninstallProgram,AtlasKit}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\AtlasKit"; Filename: "{app}\AtlasKit.exe"; Comment: "Windows 11 AI removal and tweaks"; Tasks: desktopicon

[Run]
Filename: "{app}\AtlasKit.exe"; Description: "{cm:LaunchProgram,AtlasKit}"; Flags: nowait postinstall skipifsilent

[Code]
procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  DataDir: String;
begin
  if CurUninstallStep = usPostUninstall then
  begin
    if WizardIsTaskSelected('purgeonuninstall') then
    begin
      DataDir := ExpandConstant('{commonappdata}\AtlasKit');
      if DirExists(DataDir) then
      begin
        DelTree(DataDir, True, True, True);
      end;
    end;
  end;
end;
