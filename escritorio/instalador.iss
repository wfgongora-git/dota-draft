; Instalador de Windows:  iscc /DVersion=1.0.0 escritorio\instalador.iss
[Setup]
AppId={{7C2E0B54-6A0B-4B0E-9C55-D07AD4AF7001}
AppName=Draftor
AppVersion={#Version}
AppPublisher=wfgongora-git
AppPublisherURL=https://github.com/wfgongora-git/dota-draft
; AppId y esta carpeta no cambian: así quien tiene Draft Dota 2 (hasta la 1.3.0) actualiza en vez de quedar con dos programas
DefaultDirName={localappdata}\Programs\DotaDraft
PrivilegesRequired=lowest
DisableProgramGroupPage=yes
DisableDirPage=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
SetupIconFile=icono.ico
UninstallDisplayIcon={app}\Draftor.exe
OutputDir=..\dist
OutputBaseFilename=Draftor-Windows-{#Version}
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
CloseApplications=force

[Languages]
Name: "es"; MessagesFile: "compiler:Languages\Spanish.isl"

[Tasks]
Name: "escritorio"; Description: "{cm:CreateDesktopIcon}"

[InstallDelete]
Type: filesandordirs; Name: "{app}\_internal"
Type: files; Name: "{app}\DotaDraft.exe"
Type: files; Name: "{autoprograms}\Draft Dota 2.lnk"
Type: files; Name: "{autodesktop}\Draft Dota 2.lnk"

[Files]
Source: "..\dist\Draftor\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{autoprograms}\Draftor"; Filename: "{app}\Draftor.exe"
Name: "{autodesktop}\Draftor"; Filename: "{app}\Draftor.exe"; Tasks: escritorio

[Run]
Filename: "{app}\Draftor.exe"; Description: "{cm:LaunchProgram,Draftor}"; Flags: nowait postinstall skipifsilent
