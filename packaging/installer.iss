#ifndef AppVersion
 #define AppVersion "1.9.3"
#endif
#ifndef TargetArchitecture
 #define TargetArchitecture "x64"
#endif
#ifndef BuildRoot
 #error BuildRoot must point to the validated self-contained publication folder.
#endif
[Setup]
AppId={{1E53A5FD-8245-4EB8-9689-94653316E765}
AppName=SMT Video Widget
AppVersion={#AppVersion}
AppPublisher=Showmetech
AppPublisherURL=https://showmetech.github.io/windows-youtube-widget/
AppSupportURL=https://github.com/showmetech/windows-youtube-widget/issues
DefaultDirName={localappdata}\Programs\WindowsYouTubeWidget
DefaultGroupName=Windows YouTube Widget
PrivilegesRequired=lowest
MinVersion=10.0.19041
#if TargetArchitecture == "arm64"
ArchitecturesAllowed=arm64
ArchitecturesInstallIn64BitMode=arm64
#elif TargetArchitecture == "x64"
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
#else
ArchitecturesAllowed=x86compatible
#endif
OutputDir=..\artifacts
OutputBaseFilename=Windows-YouTube-Widget-{#AppVersion}-{#TargetArchitecture}-Setup
Compression=lzma2/fast
SolidCompression=yes
WizardStyle=modern
UninstallDisplayIcon={app}\WindowsYouTubeWidget.exe
[Languages]
Name: "brazilianportuguese"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"
[Files]
Source: "{#BuildRoot}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs; Excludes: "*.pdb,tests.json,*verification.json,*.log,TestProfile\*,SuiteTestProfile\*,.widget-activation-state.json,bridge-*.json"
[InstallDelete]
Type: files; Name: "{app}\Assets\App-*.ico"
Type: files; Name: "{app}\player-suite.log"
Type: files; Name: "{app}\suite-verification.json"
Type: files; Name: "{app}\tests.json"
Type: files; Name: "{app}\WindowsYouTubeWidget.pre-diagnostic.dll"
Type: files; Name: "{app}\native-host.diagnostic-backup.json"
Type: files; Name: "{app}\.widget-activation-state.json"
[Registry]
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueName: "WindowsYouTubeWidget"; ValueType: string; ValueData: """{app}\WindowsYouTubeWidget.exe"" --startup"; Flags: uninsdeletevalue; Check: RegisterStartup
Root: HKCU; Subkey: "Software\Google\Chrome\NativeMessagingHosts\com.bruno.youtube_widget"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Microsoft\Edge\NativeMessagingHosts\com.bruno.youtube_widget"; Flags: uninsdeletekey
[Icons]
Name: "{group}\SMT Video Widget"; Filename: "{app}\WindowsYouTubeWidget.exe"; IconFilename: "{app}\Assets\App-{#AppVersion}.ico"
Name: "{autodesktop}\SMT Video Widget"; Filename: "{app}\WindowsYouTubeWidget.exe"; IconFilename: "{app}\Assets\App-{#AppVersion}.ico"
[Run]
Filename: "{app}\WindowsYouTubeWidget.exe"; Description: "Abrir SMT Video Widget"; Flags: nowait postinstall skipifsilent
[UninstallDelete]
Type: files; Name: "{app}\native-host.json"
Type: files; Name: "{localappdata}\WindowsYouTubeWidget\NativeMessaging\native-host.json"
[Code]
var EnableStartupRegistration: Boolean;
function RegisterStartup(): Boolean;
begin
 Result := EnableStartupRegistration;
end;
procedure DisableManifest(Path: String);
begin
 if FileExists(Path) then begin
  if FileExists(Path + '.update-backup') then DeleteFile(Path + '.update-backup');
  if not RenameFile(Path, Path + '.update-backup') then RaiseException('Feche a conexão do widget antes de atualizar.');
 end;
end;
procedure RestoreManifest(Path: String);
begin
 if FileExists(Path + '.update-backup') then begin
  if FileExists(Path) then DeleteFile(Path + '.update-backup')
  else RenameFile(Path + '.update-backup', Path);
 end;
end;
function PrepareToInstall(var NeedsRestart: Boolean): String;
var Code: Integer;
begin
 Result := '';
 // Default on for a new installation; retain the user's disabled choice on updates.
 EnableStartupRegistration := not FileExists(ExpandConstant('{app}\WindowsYouTubeWidget.exe')) or
   RegValueExists(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Run', 'WindowsYouTubeWidget');
 DisableManifest(ExpandConstant('{app}\native-host.json'));
 DisableManifest(ExpandConstant('{localappdata}\WindowsYouTubeWidget\NativeMessaging\native-host.json'));
 if FileExists(ExpandConstant('{app}\WindowsYouTubeWidget.exe')) then begin
  Exec(ExpandConstant('{app}\WindowsYouTubeWidget.exe'), '--exit', '', SW_HIDE, ewWaitUntilTerminated, Code);
  Sleep(5500);
 end;
end;
procedure RemoveOldVersionedIcons();
var Item: TFindRec; Folder: String;
begin
 Folder := ExpandConstant('{app}\Assets\');
 if FindFirst(Folder + 'App-*.ico', Item) then begin
  try
   repeat
    if (Item.Attributes and FILE_ATTRIBUTE_DIRECTORY = 0) and (CompareText(Item.Name, 'App-{#AppVersion}.ico') <> 0) then DeleteFile(Folder + Item.Name);
   until not FindNext(Item);
  finally FindClose(Item); end;
 end;
end;
procedure RemoveOwnedLegacyShortcut(Path: String);
var Shell, Shortcut: Variant;
begin
 if not FileExists(Path) then Exit;
 try
  Shell := CreateOleObject('WScript.Shell');
  Shortcut := Shell.CreateShortcut(Path);
  if CompareText(Shortcut.TargetPath, ExpandConstant('{app}\WindowsYouTubeWidget.exe')) = 0 then DeleteFile(Path);
 except
  Log('Legacy shortcut could not be inspected; preserved.');
 end;
end;
procedure CurStepChanged(CurStep: TSetupStep);
var Code: Integer;
begin
 if CurStep = ssPostInstall then begin
  RemoveOldVersionedIcons();
  RemoveOwnedLegacyShortcut(ExpandConstant('{group}\YouTube Widget.lnk'));
  RemoveOwnedLegacyShortcut(ExpandConstant('{group}\SMT YouTube Widget.lnk'));
  RemoveOwnedLegacyShortcut(ExpandConstant('{autodesktop}\SMT YouTube Widget.lnk'));
  RemoveOwnedLegacyShortcut(ExpandConstant('{autodesktop}\YouTube Widget.lnk'));
  if not Exec(ExpandConstant('{app}\WindowsYouTubeWidget.exe'), '--register-native-host', '', SW_HIDE, ewWaitUntilTerminated, Code) or (Code <> 0) then
   RaiseException('Não foi possível registrar a conexão local com o navegador.');
 end;
end;
procedure DeinitializeSetup();
begin
 RestoreManifest(ExpandConstant('{app}\native-host.json'));
 RestoreManifest(ExpandConstant('{localappdata}\WindowsYouTubeWidget\NativeMessaging\native-host.json'));
end;



