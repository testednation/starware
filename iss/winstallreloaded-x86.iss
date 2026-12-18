; WinStallReloaded Unified Inno Setup Script (x64 + x86)
#define MyAppName      "WinStallReloaded"
#define MyAppVersion   "2.7.0"
#define MyAppPublisher "Starware"
#define MyAppURL       "https://gitlab.com/ibay770/winstallreloaded"
#define MyAppExeName   "WinStallReloaded.exe"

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
UninstallDisplayIcon={app}\{#MyAppExeName}
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
ArchitecturesAllowed=x64compatible x86compatible
ArchitecturesInstallIn64BitMode=x64compatible
VersionInfoVersion=2.7.0.0
VersionInfoCompany={#MyAppPublisher}
VersionInfoDescription={#MyAppName} Setup (Unified x64 / x86)
VersionInfoProductName={#MyAppName}
VersionInfoProductVersion={#MyAppVersion}

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"
Name: "diskmgmticon"; Description: "Create a Desktop shortcut for Disk Management (Partition Wizard)"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked
Name: "contextmenu"; Description: "Add Explorer right-click menu for ISO/WIM/VHDX/EFI files"; GroupDescription: "System Integration"
Name: "replacediskmgmt"; Description: "Use WinStallReloaded as drop-in replacement for diskmgmt.msc (reversible)"; GroupDescription: "System Integration"; Flags: unchecked

[Files]
; Native 64-bit binary on x64 Windows
Source: "payload-x64\payload64.exe"; DestName: "{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion; Check: Is64BitInstallMode
; Native 32-bit binary on 32-bit x86 Windows
Source: "payload-x64\payload32.exe"; DestName: "{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion; Check: not Is64BitInstallMode
; Bundled ReFS drivers
Source: "payload-x64\drivers\refs\*"; DestDir: "{app}\drivers\refs"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "payload-x64\README.md"; DestDir: "{app}"; Flags: ignoreversion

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

; v2.7.0 Explorer right-click submenu (per-user HKCU, classic menu;
; Windows 11: under 'Show more options'). Mirrors ContextMenu::BuildRegistryEntries.
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded"; ValueType: string; ValueName: "MUIVerb"; ValueData: "WinStallReloaded"; Flags: uninsdeletekey; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: ""; ValueData: "Install Windows from this ISO"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\install\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /install-image ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\bootadd"; ValueType: string; ValueName: ""; ValueData: "Add Setup to boot menu"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\bootadd"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\bootadd\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /boot-add ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\bootremove"; ValueType: string; ValueName: ""; ValueData: "Remove Setup from boot menu"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\bootremove"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\bootremove\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /boot-remove ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\makeusb"; ValueType: string; ValueName: ""; ValueData: "Make bootable rescue USB..."; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\makeusb"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\makeusb\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /make-usb ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: ""; ValueData: "Boot options..."; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\context\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /context ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\noware"; ValueType: string; ValueName: ""; ValueData: "Boot with NoWare"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\noware"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.iso\shell\WinStallReloaded\shell\noware\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /noware ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.wim\shell\WinStallReloaded"; ValueType: string; ValueName: "MUIVerb"; ValueData: "WinStallReloaded"; Flags: uninsdeletekey; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.wim\shell\WinStallReloaded"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.wim\shell\WinStallReloaded"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.wim\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: ""; ValueData: "Install Windows from this file"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.wim\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.wim\shell\WinStallReloaded\shell\install\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /install-image ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.wim\shell\WinStallReloaded\shell\bootadd"; ValueType: string; ValueName: ""; ValueData: "Add to boot menu"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.wim\shell\WinStallReloaded\shell\bootadd"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.wim\shell\WinStallReloaded\shell\bootadd\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /boot-add ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.wim\shell\WinStallReloaded\shell\bootremove"; ValueType: string; ValueName: ""; ValueData: "Remove from boot menu"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.wim\shell\WinStallReloaded\shell\bootremove"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.wim\shell\WinStallReloaded\shell\bootremove\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /boot-remove ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.wim\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: ""; ValueData: "Boot options..."; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.wim\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.wim\shell\WinStallReloaded\shell\context\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /context ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.esd\shell\WinStallReloaded"; ValueType: string; ValueName: "MUIVerb"; ValueData: "WinStallReloaded"; Flags: uninsdeletekey; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.esd\shell\WinStallReloaded"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.esd\shell\WinStallReloaded"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.esd\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: ""; ValueData: "Install Windows from this file"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.esd\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.esd\shell\WinStallReloaded\shell\install\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /install-image ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.esd\shell\WinStallReloaded\shell\bootadd"; ValueType: string; ValueName: ""; ValueData: "Add to boot menu"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.esd\shell\WinStallReloaded\shell\bootadd"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.esd\shell\WinStallReloaded\shell\bootadd\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /boot-add ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.esd\shell\WinStallReloaded\shell\bootremove"; ValueType: string; ValueName: ""; ValueData: "Remove from boot menu"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.esd\shell\WinStallReloaded\shell\bootremove"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.esd\shell\WinStallReloaded\shell\bootremove\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /boot-remove ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.esd\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: ""; ValueData: "Boot options..."; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.esd\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.esd\shell\WinStallReloaded\shell\context\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /context ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.swm\shell\WinStallReloaded"; ValueType: string; ValueName: "MUIVerb"; ValueData: "WinStallReloaded"; Flags: uninsdeletekey; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.swm\shell\WinStallReloaded"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.swm\shell\WinStallReloaded"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.swm\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: ""; ValueData: "Install Windows from this file"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.swm\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.swm\shell\WinStallReloaded\shell\install\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /install-image ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.swm\shell\WinStallReloaded\shell\bootadd"; ValueType: string; ValueName: ""; ValueData: "Add to boot menu"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.swm\shell\WinStallReloaded\shell\bootadd"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.swm\shell\WinStallReloaded\shell\bootadd\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /boot-add ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.swm\shell\WinStallReloaded\shell\bootremove"; ValueType: string; ValueName: ""; ValueData: "Remove from boot menu"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.swm\shell\WinStallReloaded\shell\bootremove"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.swm\shell\WinStallReloaded\shell\bootremove\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /boot-remove ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.swm\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: ""; ValueData: "Boot options..."; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.swm\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.swm\shell\WinStallReloaded\shell\context\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /context ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded"; ValueType: string; ValueName: "MUIVerb"; ValueData: "WinStallReloaded"; Flags: uninsdeletekey; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded\shell\bootadd"; ValueType: string; ValueName: ""; ValueData: "Add to boot menu"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded\shell\bootadd"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded\shell\bootadd\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /boot-add ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded\shell\bootremove"; ValueType: string; ValueName: ""; ValueData: "Remove from boot menu"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded\shell\bootremove"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded\shell\bootremove\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /boot-remove ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: ""; ValueData: "Install / deploy Windows with this VHDX"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded\shell\install\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /install-image ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: ""; ValueData: "Boot options..."; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded\shell\context\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /context ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded\shell\noware"; ValueType: string; ValueName: ""; ValueData: "Boot with NoWare"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded\shell\noware"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhd\shell\WinStallReloaded\shell\noware\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /noware ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded"; ValueType: string; ValueName: "MUIVerb"; ValueData: "WinStallReloaded"; Flags: uninsdeletekey; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded\shell\bootadd"; ValueType: string; ValueName: ""; ValueData: "Add to boot menu"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded\shell\bootadd"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded\shell\bootadd\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /boot-add ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded\shell\bootremove"; ValueType: string; ValueName: ""; ValueData: "Remove from boot menu"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded\shell\bootremove"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded\shell\bootremove\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /boot-remove ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: ""; ValueData: "Install / deploy Windows with this VHDX"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded\shell\install\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /install-image ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: ""; ValueData: "Boot options..."; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded\shell\context\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /context ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded\shell\noware"; ValueType: string; ValueName: ""; ValueData: "Boot with NoWare"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded\shell\noware"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.vhdx\shell\WinStallReloaded\shell\noware\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /noware ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.efi\shell\WinStallReloaded"; ValueType: string; ValueName: "MUIVerb"; ValueData: "WinStallReloaded"; Flags: uninsdeletekey; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.efi\shell\WinStallReloaded"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.efi\shell\WinStallReloaded"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.efi\shell\WinStallReloaded\shell\bootadd"; ValueType: string; ValueName: ""; ValueData: "Add UEFI boot entry"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.efi\shell\WinStallReloaded\shell\bootadd"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.efi\shell\WinStallReloaded\shell\bootadd\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /boot-add ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.efi\shell\WinStallReloaded\shell\bootremove"; ValueType: string; ValueName: ""; ValueData: "Remove UEFI boot entry"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.efi\shell\WinStallReloaded\shell\bootremove"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.efi\shell\WinStallReloaded\shell\bootremove\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /boot-remove ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.efi\shell\WinStallReloaded\shell\customefi"; ValueType: string; ValueName: ""; ValueData: "Use as custom EFI bootloader"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.efi\shell\WinStallReloaded\shell\customefi"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.efi\shell\WinStallReloaded\shell\customefi\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /custom-efi-file ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.efi\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: ""; ValueData: "Boot options..."; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.efi\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.efi\shell\WinStallReloaded\shell\context\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /context ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.img\shell\WinStallReloaded"; ValueType: string; ValueName: "MUIVerb"; ValueData: "WinStallReloaded"; Flags: uninsdeletekey; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.img\shell\WinStallReloaded"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.img\shell\WinStallReloaded"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.img\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: ""; ValueData: "Install / flash this image"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.img\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.img\shell\WinStallReloaded\shell\install\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /install-image ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.img\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: ""; ValueData: "Boot options..."; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.img\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.img\shell\WinStallReloaded\shell\context\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /context ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.img\shell\WinStallReloaded\shell\noware"; ValueType: string; ValueName: ""; ValueData: "Boot with NoWare"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.img\shell\WinStallReloaded\shell\noware"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.img\shell\WinStallReloaded\shell\noware\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /noware ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.raw\shell\WinStallReloaded"; ValueType: string; ValueName: "MUIVerb"; ValueData: "WinStallReloaded"; Flags: uninsdeletekey; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.raw\shell\WinStallReloaded"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.raw\shell\WinStallReloaded"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.raw\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: ""; ValueData: "Install / flash this image"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.raw\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.raw\shell\WinStallReloaded\shell\install\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /install-image ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.raw\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: ""; ValueData: "Boot options..."; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.raw\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.raw\shell\WinStallReloaded\shell\context\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /context ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.raw\shell\WinStallReloaded\shell\noware"; ValueType: string; ValueName: ""; ValueData: "Boot with NoWare"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.raw\shell\WinStallReloaded\shell\noware"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.raw\shell\WinStallReloaded\shell\noware\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /noware ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.ffu\shell\WinStallReloaded"; ValueType: string; ValueName: "MUIVerb"; ValueData: "WinStallReloaded"; Flags: uninsdeletekey; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.ffu\shell\WinStallReloaded"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.ffu\shell\WinStallReloaded"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.ffu\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: ""; ValueData: "Install / flash this image"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.ffu\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.ffu\shell\WinStallReloaded\shell\install\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /install-image ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.ffu\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: ""; ValueData: "Boot options..."; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.ffu\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.ffu\shell\WinStallReloaded\shell\context\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /context ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.ffu\shell\WinStallReloaded\shell\noware"; ValueType: string; ValueName: ""; ValueData: "Boot with NoWare"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.ffu\shell\WinStallReloaded\shell\noware"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.ffu\shell\WinStallReloaded\shell\noware\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /noware ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.dmg\shell\WinStallReloaded"; ValueType: string; ValueName: "MUIVerb"; ValueData: "WinStallReloaded"; Flags: uninsdeletekey; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.dmg\shell\WinStallReloaded"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.dmg\shell\WinStallReloaded"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.dmg\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: ""; ValueData: "Install / flash this image"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.dmg\shell\WinStallReloaded\shell\install"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.dmg\shell\WinStallReloaded\shell\install\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /install-image ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.dmg\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: ""; ValueData: "Boot options..."; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.dmg\shell\WinStallReloaded\shell\context"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.dmg\shell\WinStallReloaded\shell\context\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /context ""%1"""; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.dmg\shell\WinStallReloaded\shell\noware"; ValueType: string; ValueName: ""; ValueData: "Boot with NoWare"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.dmg\shell\WinStallReloaded\shell\noware"; ValueType: string; ValueName: "Icon"; ValueData: """{app}\{#MyAppExeName}"",0"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.dmg\shell\WinStallReloaded\shell\noware\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" /noware ""%1"""; Tasks: contextmenu

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent
