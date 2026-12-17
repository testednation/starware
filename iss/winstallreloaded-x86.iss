; WinStallReloaded 2.3.2 UNIFIED Inno Setup installer (x64 + x86 in ONE Setup.exe)
; Based on the repo installer.iss. File name is winstallreloaded-x86.iss only
; because the inno-builder workflow compiles iss\<slug>-<arch>.iss and the
; manifest entry supplies the combined payload zip as x86_zip (containing
; payload-x64\ and payload-x86\), so this compiles exactly once.
; On 64-bit Windows it installs the x64 payload (64-bit Program Files);
; on 32-bit Windows it installs the x86 payload. Payload is renamed to
; WinStallReloaded.exe on install; drivers\refs included.
#define MyAppName "WinStallReloaded"
#define MyAppVersion "2.3.2"
#define MyAppPublisher "Starware"
#define MyAppURL "https://gitlab.com/ibay770/winstallreloaded"
#define MyAppExeName "WinStallReloaded.exe"

[Setup]
AppId={{8F6D4A19-3B2E-4D17-9C5E-2E7B1A4C90D1}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
AllowNoIcons=yes
OutputDir=output
OutputBaseFilename=WinStallReloaded-{#MyAppVersion}-Setup
SetupIconFile=payload-x86\app.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
ArchitecturesAllowed=x64compatible x86compatible
ArchitecturesInstallIn64BitMode=x64compatible
VersionInfoVersion=2.3.2.0
VersionInfoCompany={#MyAppPublisher}
VersionInfoDescription={#MyAppName} Setup (Unified x64 / x86)
VersionInfoProductName={#MyAppName}
VersionInfoProductVersion={#MyAppVersion}

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"
Name: "diskmgmticon"; Description: "Create a Desktop shortcut for Disk Management (Partition Wizard)"; GroupDescription: "Additional icons:"; Flags: unchecked
Name: "replacediskmgmt"; Description: "Use WinStallReloaded as drop-in replacement for diskmgmt.msc (reversible)"; GroupDescription: "System Integration"; Flags: unchecked

[Files]
; Native 64-bit binary on 64-bit Windows
Source: "payload-x86\payload-x64\WinStallReloaded-2.3.2-x64.exe"; DestDir: "{app}"; DestName: "{#MyAppExeName}"; Flags: ignoreversion; Check: Is64BitInstallMode
; Native 32-bit binary on 32-bit Windows
Source: "payload-x86\payload-x86\WinStallReloaded-2.3.2-x86.exe"; DestDir: "{app}"; DestName: "{#MyAppExeName}"; Flags: ignoreversion; Check: not Is64BitInstallMode
; Bundled ReFS drivers
Source: "payload-x86\payload-x64\drivers\refs\*"; DestDir: "{app}\drivers\refs"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "payload-x86\payload-x64\README.md"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Comment: "Native Windows Installer & Deployment Tool"
Name: "{group}\{#MyAppName} Beginner Windows Setup"; Filename: "{app}\{#MyAppExeName}"; Parameters: "/setup"; Comment: "Beginner Windows Setup-style wizard: Install now or Repair boot only (keep my files)"
Name: "{group}\{#MyAppName} Repair Boot Only (Keep My Files)"; Filename: "{app}\{#MyAppExeName}"; Parameters: "/bootonly"; Comment: "Rebuild ESP/BCD/CiPolicies for a damaged boot partition without touching Windows or user files"
Name: "{group}\{#MyAppName} Disk Management"; Filename: "{app}\{#MyAppExeName}"; Parameters: "/diskmgmt"; Comment: "Macrium/EaseUS/Paragon/DiskGenius Partition Wizard"
Name: "{group}\{#MyAppName} Bootloader Studio (EasyBCD + EasyUEFI)"; Filename: "{app}\{#MyAppExeName}"; Parameters: "/bootloader"; Comment: "EasyBCD, EasyUEFI Native NVRAM, ESP Manager & Remote/Offline BCD Repair"
Name: "{group}\{#MyAppName} EasyUEFI NVRAM & ESP Manager"; Filename: "{app}\{#MyAppExeName}"; Parameters: "/easyuefi"; Comment: "Native UEFI NVRAM Boot Order, Enable/Disable, Backup/Restore & ESP .efi Scanner"
Name: "{group}\{#MyAppName} Remote & Offline BCD Repair"; Filename: "{app}\{#MyAppExeName}"; Parameters: "/remotebcd"; Comment: "Diagnose & Auto-Repair Remote UNC, Offline ESP & VHDX BCD Stores"
Name: "{group}\{#MyAppName} BOOTICE Suite"; Filename: "{app}\{#MyAppExeName}"; Parameters: "/bootice"; Comment: "MBR/PBR Boot Sectors, Raw LBA Inspector & BCD Professional Mode"
Name: "{group}\{#MyAppName} Autoruns & Boot-Blocker Inspector"; Filename: "{app}\{#MyAppExeName}"; Parameters: "/autoruns"; Comment: "Sysinternals-style Driver, Filter & Boot-Blocker Inspector"
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon
Name: "{autodesktop}\{#MyAppName} Disk Management"; Filename: "{app}\{#MyAppExeName}"; Parameters: "/diskmgmt"; Tasks: diskmgmticon

[Registry]
; Optional reversible per-user drop-in replacement for diskmgmt.msc (other .msc files pass straight through to mmc.exe)
Root: HKCU; Subkey: "Software\Classes\MSCFile\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /msc ""%1"" %*"; Flags: uninsdeletekey; Tasks: replacediskmgmt
Root: HKCU; Subkey: "Software\Classes\MSCFile\shell\RunAs\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /msc ""%1"" %*"; Flags: uninsdeletekey; Tasks: replacediskmgmt

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent
