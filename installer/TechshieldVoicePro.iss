#define MyAppName "Techshield Voice Pro"
#ifndef MyAppVersion
  #define MyAppVersion "1.0.0"
#endif

[Setup]
AppId={{B7B2A0D1-5C1E-4E5B-9D0A-6A7A5F0C9E11}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher=Liakot Hosen
AppPublisherURL=https://github.com/LiakotHosen/Techshield_Voice_Pro
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=..\dist
OutputBaseFilename=TechshieldVoicePro-Setup-{#MyAppVersion}
SetupIconFile=..\assets\icon.ico
UninstallDisplayIcon={app}\TechshieldVoicePro.exe
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; Flags: unchecked

[Files]
Source: "..\dist\TechshieldVoicePro\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion createallsubdirs

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\TechshieldVoicePro.exe"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\TechshieldVoicePro.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\TechshieldVoicePro.exe"; Description: "Start Techshield Voice Pro"; Flags: nowait postinstall skipifsilent
