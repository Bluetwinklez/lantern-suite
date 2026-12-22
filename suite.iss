; Lantern Suite: one installer for the nine Lantern apps.
; It carries each app's own released MSI and runs it silently, so every app keeps its own
; updates and its own entry in Windows' installed apps list. Built by build.ps1.
#include "build\versions.iss"

[Setup]
AppId={{0B6E6E53-5C0B-4C0E-9B53-6B1E4B6C7A10}
AppName=Lantern Suite
AppVersion={#SuiteVersion}
AppVerName=Lantern Suite
AppPublisher=Bluetwinklez
AppPublisherURL=https://github.com/Bluetwinklez/lantern-suite
VersionInfoVersion={#SuiteVersion}
CreateAppDir=no
Uninstallable=no
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog commandline
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
WizardStyle=modern
SetupIconFile=lantern.ico
WizardSmallImageFile=wizard-small.bmp,wizard-small-200.bmp
WizardImageFile=wizard-large.bmp,wizard-large-200.bmp
LicenseFile=build\licenses.txt
AlwaysShowComponentsList=yes
ShowLanguageDialog=yes
; The MSIs are compressed already.
Compression=none
OutputDir=dist
OutputBaseFilename=Lantern-Suite-Setup

[Languages]
Name: "en"; MessagesFile: "compiler:Default.isl"
Name: "tr"; MessagesFile: "compiler:Languages\Turkish.isl"

[Messages]
en.WizardSelectComponents=Choose Apps
tr.WizardSelectComponents=Programları seçin
en.SelectComponentsDesc=Which apps should be installed?
tr.SelectComponentsDesc=Hangi programlar kurulsun?
en.SelectComponentsLabel2=Clear the apps you do not want, then click Next.
tr.SelectComponentsLabel2=İstemediğiniz programların işaretini kaldırın, sonra Sonraki düğmesine tıklayın.
en.ComponentsDiskSpaceGBLabel=The chosen apps need at least [gb] GB of disk space.
tr.ComponentsDiskSpaceGBLabel=Seçilen programlar için diskte en az [gb] GB boş alan gerekli.
en.ComponentsDiskSpaceMBLabel=The chosen apps need at least [mb] MB of disk space.
tr.ComponentsDiskSpaceMBLabel=Seçilen programlar için diskte en az [mb] MB boş alan gerekli.
tr.ReadyLabel2a=Kuruluma başlamak için Kur, seçimlerinizi değiştirmek için Önceki düğmesine tıklayın.
en.ReadyMemoComponents=Apps to install:
tr.ReadyMemoComponents=Kurulacak programlar:
en.CannotContinue=Then click Back and install again. Click Cancel to exit.
tr.CannotContinue=Sonra Önceki düğmesine tıklayıp yeniden kurun. Vazgeçmek için İptal düğmesine tıklayın.

[CustomMessages]
en.Word=documents
tr.Word=belgeler
en.Grid=spreadsheets
tr.Grid=hesap tabloları
en.Deck=presentations
tr.Deck=sunumlar
en.Pdf=PDF files
tr.Pdf=PDF dosyaları
en.Photo=photo editing
tr.Photo=fotoğraf düzenleme
en.Vector=vector drawing
tr.Vector=vektör çizim
en.Design=page layout
tr.Design=sayfa tasarımı
en.Fig=interface design
tr.Fig=arayüz tasarımı
en.Film=video editing
tr.Film=video düzenleme
en.Custom=Choose the apps to install
tr.Custom=Kurulacak programları seçin
en.Installing=Installing %1...
tr.Installing=%1 kuruluyor...
en.CloseFirst=Save your work and close these apps:
tr.CloseFirst=Çalışmanızı kaydedip şu programları kapatın:
en.NothingChosen=Choose at least one app.
tr.NothingChosen=En az bir program seçin.
en.Failed=These apps could not be installed:
tr.Failed=Şu programlar kurulamadı:
en.OtherScope=already installed for everyone; run this setup again and choose to install for all users
tr.OtherScope=herkes için kurulu; bu kurulumu yeniden açıp tüm kullanıcılar için kurmayı seçin
en.ErrorCode=Windows Installer error %1
tr.ErrorCode=Windows Installer hatası %1

[Types]
Name: "custom"; Description: "{cm:Custom}"; Flags: iscustom

[Components]
Name: "word"; Description: "Lantern Word {#WordVersion} - {cm:Word}"; Types: custom
Name: "grid"; Description: "Lantern Grid {#GridVersion} - {cm:Grid}"; Types: custom
Name: "deck"; Description: "Lantern Deck {#DeckVersion} - {cm:Deck}"; Types: custom
Name: "pdf"; Description: "Lantern PDF {#PdfVersion} - {cm:Pdf}"; Types: custom
Name: "photo"; Description: "Lantern Photo {#PhotoVersion} - {cm:Photo}"; Types: custom
Name: "vector"; Description: "Lantern Vector {#VectorVersion} - {cm:Vector}"; Types: custom
Name: "design"; Description: "Lantern Design {#DesignVersion} - {cm:Design}"; Types: custom
Name: "fig"; Description: "Lantern Fig {#FigVersion} - {cm:Fig}"; Types: custom
Name: "film"; Description: "Lantern Film {#FilmVersion} - {cm:Film}"; Types: custom

[Files]
Source: "build\word.msi"; DestDir: "{tmp}"; Components: word; Flags: deleteafterinstall; AfterInstall: InstallApp('word', 'Lantern Word', '{#WordUpgradeCode}', '{#WordVersion}')
Source: "build\grid.msi"; DestDir: "{tmp}"; Components: grid; Flags: deleteafterinstall; AfterInstall: InstallApp('grid', 'Lantern Grid', '{#GridUpgradeCode}', '{#GridVersion}')
Source: "build\deck.msi"; DestDir: "{tmp}"; Components: deck; Flags: deleteafterinstall; AfterInstall: InstallApp('deck', 'Lantern Deck', '{#DeckUpgradeCode}', '{#DeckVersion}')
Source: "build\pdf.msi"; DestDir: "{tmp}"; Components: pdf; Flags: deleteafterinstall; AfterInstall: InstallApp('pdf', 'Lantern PDF', '{#PdfUpgradeCode}', '{#PdfVersion}')
Source: "build\photo.msi"; DestDir: "{tmp}"; Components: photo; Flags: deleteafterinstall; AfterInstall: InstallApp('photo', 'Lantern Photo', '{#PhotoUpgradeCode}', '{#PhotoVersion}')
Source: "build\vector.msi"; DestDir: "{tmp}"; Components: vector; Flags: deleteafterinstall; AfterInstall: InstallApp('vector', 'Lantern Vector', '{#VectorUpgradeCode}', '{#VectorVersion}')
Source: "build\design.msi"; DestDir: "{tmp}"; Components: design; Flags: deleteafterinstall; AfterInstall: InstallApp('design', 'Lantern Design', '{#DesignUpgradeCode}', '{#DesignVersion}')
Source: "build\fig.msi"; DestDir: "{tmp}"; Components: fig; Flags: deleteafterinstall; AfterInstall: InstallApp('fig', 'Lantern Fig', '{#FigUpgradeCode}', '{#FigVersion}')
Source: "build\film.msi"; DestDir: "{tmp}"; Components: film; Flags: deleteafterinstall; AfterInstall: InstallApp('film', 'Lantern Film', '{#FilmUpgradeCode}', '{#FilmVersion}')

[Code]
var
  Failures: String;
  RestartWanted: Boolean;

procedure InstallApp(Id, Title, UpgradeCode, Version: String);
var
  Packed: Int64;
  Code: Integer;
  Params, Reason: String;
  UserCopy: Boolean;
begin
  if not StrToVersion(Version, Packed) then
    RaiseException('Bad version ' + Version);
  { The same or a newer version stays as it is. }
  if IsMsiProductInstalled('{' + UpgradeCode + '}', Packed) then
  begin
    Log(Title + ': ' + Version + ' or newer is already installed');
    exit;
  end;

  WizardForm.StatusLabel.Caption := FmtMessage(CustomMessage('Installing'), [Title]);
  UserCopy := RegKeyExists(HKCU, 'Software\' + Title);
  if RegKeyExists(HKLM, 'Software\' + Title) and not UserCopy and not IsAdminInstallMode then
  begin
    Failures := Failures + #13#10 + Title + ': ' + CustomMessage('OtherScope');
    Log(Title + ': installed for everyone, this run is for one user');
    exit;
  end;

  Params := '/i "' + ExpandConstant('{tmp}\' + Id + '.msi') + '" /qn /norestart';
  { An app refuses a second copy in the other scope, so a copy of this user's is updated in place. }
  if IsAdminInstallMode and not UserCopy then
    Params := Params + ' ALLUSERS=1';
  if not Exec(ExpandConstant('{sys}\msiexec.exe'), Params, '', SW_HIDE, ewWaitUntilTerminated, Code) then
    Reason := SysErrorMessage(Code)
  else if (Code = 3010) or (Code = 1641) then
    RestartWanted := True
  else if Code <> 0 then
    Reason := FmtMessage(CustomMessage('ErrorCode'), [IntToStr(Code)]);
  Log(Title + ': msiexec returned ' + IntToStr(Code));
  if Reason <> '' then
    Failures := Failures + #13#10 + Title + ': ' + Reason;
end;

function IsRunning(Exe: String): Boolean;
var
  Locator, Wmi, Found: Variant;
begin
  Result := False;
  try
    Locator := CreateOleObject('WbemScripting.SWbemLocator');
    Wmi := Locator.ConnectServer('.', 'root\CIMV2');
    Found := Wmi.ExecQuery('SELECT ProcessId FROM Win32_Process WHERE Name = "' + Exe + '"');
    Result := Found.Count > 0;
  except
    Log('Could not look for ' + Exe + ': ' + GetExceptionMessage);
  end;
end;

{ A silent MSI would close an open app without asking, so stop before that. }
function PrepareToInstall(var NeedsRestart: Boolean): String;
var
  Open: String;
begin
  if WizardIsComponentSelected('word') and IsRunning('lantern-word.exe') then Open := Open + #13#10 + 'Lantern Word';
  if WizardIsComponentSelected('grid') and IsRunning('lantern-grid.exe') then Open := Open + #13#10 + 'Lantern Grid';
  if WizardIsComponentSelected('deck') and IsRunning('lantern-deck.exe') then Open := Open + #13#10 + 'Lantern Deck';
  if WizardIsComponentSelected('pdf') and IsRunning('lantern-pdf.exe') then Open := Open + #13#10 + 'Lantern PDF';
  if WizardIsComponentSelected('photo') and IsRunning('lantern-photo.exe') then Open := Open + #13#10 + 'Lantern Photo';
  if WizardIsComponentSelected('vector') and IsRunning('lantern-vector.exe') then Open := Open + #13#10 + 'Lantern Vector';
  if WizardIsComponentSelected('design') and IsRunning('lantern-design.exe') then Open := Open + #13#10 + 'Lantern Design';
  if WizardIsComponentSelected('fig') and IsRunning('lantern-fig.exe') then Open := Open + #13#10 + 'Lantern Fig';
  if WizardIsComponentSelected('film') and IsRunning('lantern-film.exe') then Open := Open + #13#10 + 'Lantern Film';
  if Open <> '' then
    Result := CustomMessage('CloseFirst') + #13#10 + Open;
end;

function NextButtonClick(CurPageID: Integer): Boolean;
begin
  Result := True;
  if (CurPageID = wpSelectComponents) and (WizardSelectedComponents(False) = '') then
  begin
    SuppressibleMsgBox(CustomMessage('NothingChosen'), mbError, MB_OK, IDOK);
    Result := False;
  end;
end;

procedure CurPageChanged(CurPageID: Integer);
begin
  if (CurPageID = wpFinished) and (Failures <> '') then
    WizardForm.FinishedLabel.Caption := CustomMessage('Failed') + #13#10 + Failures;
end;

function UpdateReadyMemo(Space, NewLine, MemoUserInfoInfo, MemoDirInfo, MemoTypeInfo, MemoComponentsInfo, MemoGroupInfo, MemoTasksInfo: String): String;
begin
  { Leaves out the setup type, which is always the same. Copy() would lose Turkish letters. }
  Result := MemoComponentsInfo;
end;

function NeedRestart: Boolean;
begin
  Result := RestartWanted;
end;

function GetCustomSetupExitCode: Integer;
begin
  if Failures <> '' then Result := 20 else Result := 0;
end;
