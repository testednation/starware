; ===========================================================================
;  StarLauncher installer - Inno Setup 6 script.
;
;  Built by tools\build_installer.bat, which passes the version on the
;  command line:
;
;      ISCC /DSL_BUILD=46 /DSL_VERSION=1.0.46 tools\star_launcher.iss
;
;  Output: dist\StarLauncher-Setup-v1.0.<build>.exe
;
;  Silent install (what the tests use):
;      StarLauncher-Setup-v1.0.46.exe /VERYSILENT /SUPPRESSMSGBOXES /NORESTART /DIR="C:\target\dir"
;  Exit code 0 = success.
; ===========================================================================

#ifndef SL_BUILD
  #define SL_BUILD "78"
#endif
#ifndef SL_VERSION
  #define SL_VERSION "1.0.78"
#endif

[Setup]
AppId={{4E9B7C2A-8D31-4F5A-9B6E-2C1D0A7F3E58}
AppName=StarLauncher
AppVersion=1.0.0.{#SL_BUILD}
AppVerName=StarLauncher 1.0.0.{#SL_BUILD}
AppPublisher=StarLauncher
DefaultDirName={autopf}\StarLauncher
DefaultGroupName=StarLauncher
DisableProgramGroupPage=yes
AllowNoIcons=yes
OutputDir=output
OutputBaseFilename=StarLauncher-Setup-v{#SL_VERSION}
SetupIconFile=payload\app.ico
UninstallDisplayIcon={code:LauncherPath}
UninstallDisplayName=StarLauncher
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
ArchitecturesInstallIn64BitMode=x64compatible
; Install over an existing copy instead of demanding an uninstall first: reuse
; the previous folder and close a running StarLauncher so its files can be
; replaced. A same-AppId install is an in-place upgrade.
UsePreviousAppDir=yes
CloseApplications=yes
RestartApplications=no
; The same file version as the program itself (src\version.h -> 1.0.0.<build>).
VersionInfoVersion=1.0.0.{#SL_BUILD}
VersionInfoProductVersion=1.0.0.{#SL_BUILD}
VersionInfoCompany=StarLauncher
VersionInfoDescription=StarLauncher Setup
VersionInfoProductName=StarLauncher

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked
Name: "autostart";   Description: "Start StarLauncher on Windows login"; GroupDescription: "Startup:"; Flags: unchecked

[Registry]
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: string; ValueName: "StarLauncher"; ValueData: """{code:LauncherPath}"""; Flags: uninsdeletevalue; Tasks: autostart

[Files]
Source: "payload\StarLauncher.exe";   DestDir: "{app}"; Flags: ignoreversion
Source: "payload\StarLauncher32.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload\sl_hook64.dll";      DestDir: "{app}"; Flags: ignoreversion
Source: "payload\sl_hook32.dll";      DestDir: "{app}"; Flags: ignoreversion
Source: "payload\sl_helper32.exe";    DestDir: "{app}"; Flags: ignoreversion
Source: "payload\tutorial.html";      DestDir: "{app}"; Flags: ignoreversion
Source: "payload\README.md";               DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\StarLauncher";                            Filename: "{code:LauncherPath}"
Name: "{group}\{cm:UninstallProgram,StarLauncher}";       Filename: "{uninstallexe}"
Name: "{autodesktop}\StarLauncher";                      Filename: "{code:LauncherPath}"; Tasks: desktopicon

[Run]
Filename: "{code:LauncherPath}"; Description: "{cm:LaunchProgram,StarLauncher}"; Flags: nowait postinstall skipifsilent
Filename: "schtasks.exe"; Parameters: "/Create /TN ""StarLauncher"" /TR """"{code:LauncherPath}"""" /SC ONLOGON /RL HIGHEST /F"; Flags: runhidden; Tasks: autostart

[UninstallRun]
Filename: "schtasks.exe"; Parameters: "/Delete /TN ""StarLauncher"" /F"; Flags: runhidden

[Code]
function LauncherPath(Param: String): String;
begin
  if IsWin64 then
    Result := ExpandConstant('{app}\StarLauncher.exe')
  else
    Result := ExpandConstant('{app}\StarLauncher32.exe');
end;
