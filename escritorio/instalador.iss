; Instalador de Windows:  iscc /DVersion=1.0.0 escritorio\instalador.iss
[Setup]
AppId={{7C2E0B54-6A0B-4B0E-9C55-D07AD4AF7001}
AppName=Draft Dota 2
AppVersion={#Version}
AppPublisher=wfgongora-git
AppPublisherURL=https://github.com/wfgongora-git/dota-draft
DefaultDirName={localappdata}\Programs\DotaDraft
PrivilegesRequired=lowest
DisableProgramGroupPage=yes
DisableDirPage=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
SetupIconFile=icono.ico
UninstallDisplayIcon={app}\DotaDraft.exe
OutputDir=..\dist
OutputBaseFilename=DraftDota2-Windows-{#Version}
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

[Files]
Source: "..\dist\DotaDraft\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{autoprograms}\Draft Dota 2"; Filename: "{app}\DotaDraft.exe"
Name: "{autodesktop}\Draft Dota 2"; Filename: "{app}\DotaDraft.exe"; Tasks: escritorio

[Run]
Filename: "{app}\DotaDraft.exe"; Description: "{cm:LaunchProgram,Draft Dota 2}"; Flags: nowait postinstall skipifsilent
