; 六轴运动控制器 安装包脚本 (Inno Setup 6)
; 构建命令: ISCC.exe "六轴运动控制器.iss"

#define MyAppName "六轴运动控制器"
#define MyAppVersion "1.0"
#define MyAppExeName "Motorclosedloop.exe"

[Setup]
AppId={{D5766158-59C1-4086-9201-7EC242453697}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
; AppPublisher 未设置（发布者留空）
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
; 64 位应用（libgcc_s_seh-1.dll 为 MinGW 64 位运行时）
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=output
OutputBaseFilename={#MyAppName}-Setup-{#MyAppVersion}
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
UninstallDisplayName={#MyAppName}
SetupIconFile=app.ico
; 不写注册表 Run 键等无关项

[Languages]
Name: "chinesesimplified"; MessagesFile: "compiler:Languages\ChineseSimplified.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
; 全部运行时文件（exe / Qt5 / MinGW 运行库 / 正运动 zmotion / Qt 插件 / 说明书）
Source: "payload\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Dirs]
; 程序会把 autosave_params.ini 写在自身目录（见 widget.cpp getAutoSavePath），
; 授予普通用户写权限，避免非管理员运行时参数无法保存
Name: "{app}"; Permissions: users-modify

[Icons]
Name: "{autoprograms}\{#MyAppName}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autoprograms}\{#MyAppName}\使用说明"; Filename: "{app}\使用说明.docx"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#MyAppName}}"; Flags: nowait postinstall skipifsilent
