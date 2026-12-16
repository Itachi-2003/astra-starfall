; SPDX-License-Identifier: GPL-3.0-only
; Compile with Inno Setup 6. For Chinese UI, define ChineseLanguageFile.
[Setup]
AppId={{29AB0F19-1CDC-41ED-B05E-0F7564DE2043}
AppName=Astra Starfall
AppVersion=1.0.0
AppVerName=Astra Starfall 1.0.0
VersionInfoVersion=1.0.0.0
VersionInfoDescription=Astra Starfall · 星落九霄
DefaultDirName={localappdata}\Programs\AstraStarfall
DefaultGroupName=Astra Starfall
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
MinVersion=10.0
WizardStyle=modern
SetupIconFile=build\Starfall.ico
UninstallDisplayIcon={app}\AstraStarfall.exe
OutputDir=dist
OutputBaseFilename=Astra-Starfall-1.0.0-Setup
Compression=lzma2/fast
SolidCompression=yes
CloseApplications=no
RestartApplications=no
AppMutex=Local\AstraStarfall.Windows
SetupMutex=AstraStarfallSetup

[Languages]
#ifdef ChineseLanguageFile
Name: "chinesesimp"; MessagesFile: "{#ChineseLanguageFile}"
#endif
Name: "english"; MessagesFile: "compiler:Default.isl"

[CustomMessages]
english.Autostart=Start the Starfall tray app at Windows sign-in
english.OpenSettings=Open Starfall settings
#ifdef ChineseLanguageFile
chinesesimp.Autostart=登录 Windows 时启动星落九霄托盘程序
chinesesimp.OpenSettings=打开星落九霄设置
#endif

[Tasks]
Name: "autostart"; Description: "{cm:Autostart}"; Flags: checkedonce

[Files]
Source: "build\AstraStarfall.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "build\assets\Starfall.mp4"; DestDir: "{app}\assets"; Flags: ignoreversion
Source: "build\assets\Orbit.mp4"; DestDir: "{app}\assets"; Flags: ignoreversion
Source: "build\assets\Still.png"; DestDir: "{app}\assets"; Flags: ignoreversion
Source: "build\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "build\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "Starfall.jpg"; DestDir: "{app}"; Flags: ignoreversion
Source: "Starfall.cs"; DestDir: "{app}\source"; Flags: ignoreversion
Source: "Starfall.iss"; DestDir: "{app}\source"; Flags: ignoreversion
Source: "build.ps1"; DestDir: "{app}\source"; Flags: ignoreversion
Source: "LICENSE"; DestDir: "{app}\source"; Flags: ignoreversion
Source: "README.md"; DestDir: "{app}\source"; Flags: ignoreversion
Source: "Starfall.jpg"; DestDir: "{app}\source"; Flags: ignoreversion

[Icons]
Name: "{userprograms}\Astra Starfall"; Filename: "{app}\AstraStarfall.exe"; Parameters: "--settings"; WorkingDir: "{app}"

[Registry]
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: string; ValueName: "AstraStarfall"; ValueData: """{app}\AstraStarfall.exe"" --watch"; Flags: uninsdeletevalue; Tasks: autostart
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: none; ValueName: "AstraStarfall"; Flags: deletevalue; Tasks: not autostart
Root: HKCU; Subkey: "Software\Microsoft\DirectX\UserGpuPreferences"; ValueType: none; ValueName: "{app}\AstraStarfall.exe"; Flags: uninsdeletevalue

[Run]
Filename: "{app}\AstraStarfall.exe"; Parameters: "--settings"; Description: "{cm:OpenSettings}"; Flags: postinstall nowait skipifsilent
