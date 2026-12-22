; Runner variant: payload-x86 = extracted UltraView2-0.23.0-xp-x86-portable.zip (GitLab release asset)
; UltraView2 Windows XP SP3 Legacy Edition (32-bit x86, zero Ultralight/UCRT DLLs, subsystem 5.01)
; v0.23.0 cross-build edition: packages the staged payload in payload-x86
; (Trident WebView2Loader.dll + EmbeddedBrowserWebView.dll, electron-shim, docs).
; v0.23.0 XP payload also includes UltraViewRuntime.exe, Tester, Manager,
; MiniBar and UltraViewShell.dll (Explorer namespace/preview/thumbnail/context
; menu), so the shell registration task is included. The system WebView2 Runtime
; registration is kept because the Trident EmbeddedBrowserWebView.dll IS included
; (staged under runtime\140.0.3.0\EBWebView\x86 like the full build).
; Default install folder is UltraView2 (not OrdoWebView2Control.v3).
; Build with Inno Setup 6.x: Inno 7 generated installers require Windows 7+ and
; cannot target XP SP3 (MinVersion=5.1.2600 below).
#define AppName "UltraView WebView2 Replacement (Windows XP x86)"
#ifndef AppVersion
  #define AppVersion "0.23.0"
#endif
#define AppPublisher "UltraView"

[Setup]
AppId={{5B48C091-1E76-4C9E-8F14-7D8B6A943B51}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppPublisher}
DefaultDirName={pf}\UltraView2
DefaultGroupName={#AppName}
OutputDir=output
OutputBaseFilename=UltraView2-{#AppVersion}-xp-x86-Setup
SetupIconFile=payload-x86\ultraview.ico
UninstallDisplayIcon={app}\ultraview.ico
VersionInfoVersion={#AppVersion}.0
VersionInfoProductVersion={#AppVersion}.0
VersionInfoDescription={#AppName}
VersionInfoProductName={#AppName}
VersionInfoCompany={#AppPublisher}
MinVersion=5.1.2600
PrivilegesRequired=admin
Compression=lzma
SolidCompression=yes
WizardStyle=modern
ChangesAssociations=yes
ChangesEnvironment=yes

[Files]
Source: "payload-x86\VERSION"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x86\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x86\BUILD-NOTES.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x86\WebView2Loader.dll"; DestDir: "{app}"; Flags: ignoreversion restartreplace
Source: "payload-x86\EmbeddedBrowserWebView.dll"; DestDir: "{app}"; Flags: ignoreversion restartreplace
Source: "payload-x86\EmbeddedBrowserWebView.dll"; DestDir: "{app}\runtime\140.0.3.0\EBWebView\x86"; Flags: ignoreversion restartreplace
Source: "payload-x86\WebView2Loader.dll"; DestDir: "{app}\runtime\140.0.3.0\EBWebView\x86"; Flags: ignoreversion restartreplace
Source: "payload-x86\electron-shim\*"; DestDir: "{app}\electron-shim"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "payload-x86\docs\*"; DestDir: "{app}\docs"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "payload-x86\UltraViewRuntime.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x86\UltraViewTester.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x86\UltraViewManager.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x86\UltraViewMiniBar.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x86\UltraViewShell.dll"; DestDir: "{app}"; Flags: ignoreversion restartreplace
Source: "payload-x86\libcef.dll"; DestDir: "{app}"; Flags: ignoreversion restartreplace
Source: "payload-x86\UltraViewCefSample.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x86\StarRender.dll"; DestDir: "{app}"; Flags: ignoreversion restartreplace
Source: "payload-x86\UltraViewStarSample.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "payload-x86\examples\*"; DestDir: "{app}\examples"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "payload-x86\ultraview.ico"; DestDir: "{app}"; Flags: ignoreversion

[Tasks]
Name: "registershell"; Description: "Add 'UltraView Web' browser to Explorer & Open/Save dialogs (Shell Namespace + .uvweb Preview)"; GroupDescription: "Integration options:"; Flags: checkedonce
Name: "registerwebview2"; Description: "Register UltraView2 as the system WebView2 Runtime (Windows XP SP3)"; GroupDescription: "Integration options:"; Flags: checkedonce

[Registry]
Root: HKLM32; Subkey: "SOFTWARE\Microsoft\EdgeUpdate\Clients\{{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}"; ValueType: string; ValueName: "pv"; ValueData: "140.0.3.0"; Tasks: registerwebview2; Flags: uninsdeletevalue
Root: HKLM32; Subkey: "SOFTWARE\Microsoft\EdgeUpdate\Clients\{{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}"; ValueType: string; ValueName: "location"; ValueData: "{app}\runtime"; Tasks: registerwebview2; Flags: uninsdeletevalue
Root: HKLM32; Subkey: "SOFTWARE\Microsoft\EdgeUpdate\Clients\{{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}"; ValueType: string; ValueName: "name"; ValueData: "UltraView2 WebView2 Runtime (Windows XP)"; Tasks: registerwebview2; Flags: uninsdeletevalue
Root: HKLM32; Subkey: "SOFTWARE\Microsoft\EdgeUpdate\ClientState\{{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}"; ValueType: string; ValueName: "pv"; ValueData: "140.0.3.0"; Tasks: registerwebview2; Flags: uninsdeletevalue
Root: HKLM32; Subkey: "SOFTWARE\Microsoft\EdgeUpdate\ClientState\{{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}"; ValueType: string; ValueName: "EBWebView"; ValueData: "{app}\runtime\140.0.3.0"; Tasks: registerwebview2; Flags: uninsdeletevalue
Root: HKCU; Subkey: "SOFTWARE\Microsoft\EdgeUpdate\Clients\{{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}"; ValueType: string; ValueName: "pv"; ValueData: "140.0.3.0"; Tasks: registerwebview2; Flags: uninsdeletevalue
Root: HKCU; Subkey: "SOFTWARE\Microsoft\EdgeUpdate\Clients\{{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}"; ValueType: string; ValueName: "location"; ValueData: "{app}\runtime"; Tasks: registerwebview2; Flags: uninsdeletevalue
Root: HKCU; Subkey: "SOFTWARE\Microsoft\EdgeUpdate\ClientState\{{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}"; ValueType: string; ValueName: "pv"; ValueData: "140.0.3.0"; Tasks: registerwebview2; Flags: uninsdeletevalue
Root: HKCU; Subkey: "SOFTWARE\Microsoft\EdgeUpdate\ClientState\{{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}"; ValueType: string; ValueName: "EBWebView"; ValueData: "{app}\runtime\140.0.3.0"; Tasks: registerwebview2; Flags: uninsdeletevalue

[Icons]
Name: "{group}\UltraView2 Control Center"; Filename: "{app}\UltraViewManager.exe"; IconFilename: "{app}\ultraview.ico"
Name: "{group}\UltraView2 Mini-Browser"; Filename: "{app}\UltraViewMiniBar.exe"; IconFilename: "{app}\ultraview.ico"
Name: "{group}\UltraView2 StarRender Sample (XP)"; Filename: "{app}\UltraViewStarSample.exe"; IconFilename: "{app}\ultraview.ico"
Name: "{group}\UltraView2 CEF Sample (XP)"; Filename: "{app}\UltraViewCefSample.exe"; IconFilename: "{app}\ultraview.ico"
Name: "{group}\UltraView2 Live Tester (XP)"; Filename: "{app}\UltraViewTester.exe"; IconFilename: "{app}\ultraview.ico"
Name: "{group}\UltraView2 (Windows XP) folder"; Filename: "{app}"; IconFilename: "{app}\ultraview.ico"
Name: "{group}\UltraView2 README"; Filename: "{app}\README.md"; IconFilename: "{app}\ultraview.ico"
Name: "{group}\UltraView2 parity matrix"; Filename: "{app}\docs\parity.md"; IconFilename: "{app}\ultraview.ico"

[Run]
Filename: "{sys}\regsvr32.exe"; Parameters: "/s ""{app}\UltraViewShell.dll"""; StatusMsg: "Registering UltraView Web Shell Extension..."; Tasks: registershell; Flags: runhidden waituntilterminated

[UninstallRun]
Filename: "{sys}\regsvr32.exe"; Parameters: "/s /u ""{app}\UltraViewShell.dll"""; RunOnceId: "UnregisterUltraViewShellXP"; Flags: runhidden waituntilterminated
