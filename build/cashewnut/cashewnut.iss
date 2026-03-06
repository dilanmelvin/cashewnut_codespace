; Cashewnut Installer Script for Inno Setup (CI Build)
; Parameterized via /D defines from the command line:
;   /DSourceDir=<path>       - Path to the packaged app folder
;   /DRepoDir=<path>         - Path to the source repo
;   /DOutputDir=<path>       - Path for installer output
;   /DAppVersion=<version>   - Application version string

#ifndef SourceDir
  #error "SourceDir must be defined"
#endif
#ifndef RepoDir
  #error "RepoDir must be defined"
#endif
#ifndef OutputDir
  #error "OutputDir must be defined"
#endif
#ifndef AppVersion
  #define AppVersion "1.0.0"
#endif

[Setup]
AppId={{B9E8F3A1-5C7D-4E2B-A8F6-1D3C5E7A9B2D}
AppName=Cashewnut
AppVersion={#AppVersion}
AppVerName=Cashewnut {#AppVersion}
AppPublisher=Cashewnut
AppPublisherURL=https://github.com/dilanmelvin/cashewnut_codespace
AppSupportURL=https://github.com/dilanmelvin/cashewnut_codespace/issues
DefaultDirName={userpf}\Cashewnut
DefaultGroupName=Cashewnut
AllowNoIcons=yes
OutputDir={#OutputDir}
OutputBaseFilename=CashewnutSetup-{#AppVersion}
Compression=lzma2
SolidCompression=yes
SetupIconFile={#RepoDir}\resources\win32\code.ico
UninstallDisplayIcon={app}\Cashewnut.exe
ChangesEnvironment=true
ChangesAssociations=true
MinVersion=10.0
PrivilegesRequired=lowest
WizardStyle=modern
DisableProgramGroupPage=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
LicenseFile={#RepoDir}\LICENSE.txt
SourceDir={#SourceDir}
VersionInfoVersion={#AppVersion}

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a &desktop shortcut"; GroupDescription: "Additional shortcuts:"; Flags: unchecked
Name: "addtopath"; Description: "Add to &PATH (restart required)"; GroupDescription: "Other:"
Name: "associatewithfiles"; Description: "Register as an editor for supported file types"; GroupDescription: "Other:"; Flags: unchecked

[Files]
Source: "*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Cashewnut"; Filename: "{app}\Cashewnut.exe"; Comment: "Cashewnut - Code Editor"
Name: "{group}\Uninstall Cashewnut"; Filename: "{uninstallexe}"
Name: "{autodesktop}\Cashewnut"; Filename: "{app}\Cashewnut.exe"; Comment: "Cashewnut - Code Editor"; Tasks: desktopicon

[Registry]
; Add to PATH
Root: HKCU; Subkey: "Environment"; ValueType: expandsz; ValueName: "Path"; ValueData: "{olddata};{app}"; Tasks: addtopath; Check: NeedsAddPath(ExpandConstant('{app}'))

; Register URL protocol (cashewnut://)
Root: HKCU; Subkey: "Software\Classes\cashewnut"; ValueType: string; ValueName: ""; ValueData: "URL:Cashewnut"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\cashewnut"; ValueType: string; ValueName: "URL Protocol"; ValueData: ""
Root: HKCU; Subkey: "Software\Classes\cashewnut\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: "{app}\Cashewnut.exe,0"
Root: HKCU; Subkey: "Software\Classes\cashewnut\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\Cashewnut.exe"" --open-url ""%1"""

[Run]
Filename: "{app}\Cashewnut.exe"; Description: "Launch Cashewnut"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
Type: filesandordirs; Name: "{app}"

[Code]
function NeedsAddPath(Param: string): boolean;
var
  OrigPath: string;
begin
  if not RegQueryStringValue(HKEY_CURRENT_USER, 'Environment', 'Path', OrigPath) then
  begin
    Result := True;
    exit;
  end;
  Result := Pos(';' + Param + ';', ';' + OrigPath + ';') = 0;
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  Path: string;
  AppDir: string;
  P: Integer;
begin
  if CurUninstallStep = usPostUninstall then
  begin
    if RegQueryStringValue(HKEY_CURRENT_USER, 'Environment', 'Path', Path) then
    begin
      AppDir := ExpandConstant('{app}');
      P := Pos(';' + AppDir, Path);
      if P <> 0 then
      begin
        Delete(Path, P, Length(';' + AppDir));
        RegWriteStringValue(HKEY_CURRENT_USER, 'Environment', 'Path', Path);
      end;
      P := Pos(AppDir + ';', Path);
      if P <> 0 then
      begin
        Delete(Path, P, Length(AppDir + ';'));
        RegWriteStringValue(HKEY_CURRENT_USER, 'Environment', 'Path', Path);
      end;
    end;
  end;
end;
