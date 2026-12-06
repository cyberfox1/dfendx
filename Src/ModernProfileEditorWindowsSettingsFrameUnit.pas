unit ModernProfileEditorWindowsSettingsFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, GameDBUnit, ModernProfileEditorFormUnit, PrgConsts;

type
  TModernProfileEditorWindowsSettingsFrame = class(TFrame, IModernProfileEditorFrame)
    ActivateWindowsCheckBox: TCheckBox;
    VersionLabel: TLabel;
    VersionComboBox: TComboBox;
    DepthLabel: TLabel;
    DepthComboBox: TComboBox;
    DesktopLabel: TLabel;
    DesktopComboBox: TComboBox;
    ShimsLabel: TLabel;
    ShimsComboBox: TComboBox;
    DLLsLabel: TLabel;
    DLLsEdit: TEdit;
    DLLsBrowseButton: TBitBtn;
    DLLsReplaceLabel: TLabel;
    DLLsReplaceEdit: TEdit;
    FontsLabel: TLabel;
    FontsDirLabel: TLabel;
    FontsComboBox: TComboBox;
    FontsDirEdit: TEdit;
    FontsBrowseButton: TBitBtn;
    procedure ActivateWindowsCheckBoxClick(Sender: TObject);
    procedure DLLsEditChange(Sender: TObject);
    procedure DLLsBrowseButtonClick(Sender: TObject);
    procedure FontsComboBoxChange(Sender: TObject);
    procedure FontsBrowseButtonClick(Sender: TObject);
  private
    FTempGame: TGame;
    FWin32VersionConfOpt, FWin32DepthConfOpt, FWin32DesktopConfOpt, FWin32ShimsConfOpt, FWin32FontsConfOpt: String;
    FLoadedWin32Version, FLoadedWin32Depth, FLoadedWin32Desktop, FLoadedWin32Shims, FLoadedWin32Fonts: String;
    procedure ApplyEnabled;
    procedure ShowFrame(Sender: TObject);
    procedure Invalidate(Sender: TObject);
  public
    Constructor Create(AOwner: TComponent); override;
    Procedure InitGUI(var InitData: TModernProfileEditorInitData);
    Procedure SetGame(const Game: TGame; const LoadFromTemplate: Boolean);
    Procedure GetGame(const Game: TGame);
  end;

implementation

uses VistaToolsUnit, LanguageSetupUnit, CommonHelpers, CommonTools, PrgSetupUnit, IconLoaderUnit, HelpConsts;

{$R *.dfm}

constructor TModernProfileEditorWindowsSettingsFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTempGame:=TModernProfileEditorForm(AOwner).TempGame;
end;

procedure TModernProfileEditorWindowsSettingsFrame.ApplyEnabled;
Var Rust, Active, FontsCustom: Boolean;
begin
  Rust:=FTempGame.IsRustDOS;
  ActivateWindowsCheckBox.Enabled:=Rust;
  Active:=Rust and ActivateWindowsCheckBox.Checked;
  VersionLabel.Enabled:=Active;
  VersionComboBox.Enabled:=Active;
  DepthLabel.Enabled:=Active;
  DepthComboBox.Enabled:=Active;
  DesktopLabel.Enabled:=Active;
  DesktopComboBox.Enabled:=Active;
  ShimsLabel.Enabled:=Active;
  ShimsComboBox.Enabled:=Active;
  DLLsLabel.Enabled:=Active;
  DLLsEdit.Enabled:=Active;
  DLLsBrowseButton.Enabled:=Active;
  DLLsReplaceLabel.Enabled:=Active and (Trim(DLLsEdit.Text)<>'');
  DLLsReplaceEdit.Enabled:=DLLsReplaceLabel.Enabled;
  FontsLabel.Enabled:=Active;
  FontsComboBox.Enabled:=Active;
  If not Active then begin
    SetComboNoSelect(VersionComboBox);
    SetComboNoSelect(DepthComboBox);
    SetComboNoSelect(DesktopComboBox);
    SetComboNoSelect(ShimsComboBox);
    SetComboNoSelect(FontsComboBox);
    FontsCustom:=False;
  end else begin
    ReloadComboFromConfOpt(VersionComboBox,FWin32VersionConfOpt,True,FLoadedWin32Version);
    ReloadComboFromConfOpt(DepthComboBox,FWin32DepthConfOpt,True,FLoadedWin32Depth);
    ReloadComboFromConfOpt(DesktopComboBox,FWin32DesktopConfOpt,True,FLoadedWin32Desktop);
    ReloadComboFromConfOpt(ShimsComboBox,FWin32ShimsConfOpt,True,FLoadedWin32Shims);
    ReloadComboFromConfOpt(FontsComboBox,FWin32FontsConfOpt,True,FLoadedWin32Fonts);
    FontsCustom:=SameText(Trim(FontsComboBox.Text),'custom');
  end;
  FontsDirLabel.Enabled:=FontsCustom;
  FontsDirEdit.Enabled:=FontsCustom;
  FontsBrowseButton.Enabled:=FontsCustom;
end;

procedure TModernProfileEditorWindowsSettingsFrame.ActivateWindowsCheckBoxClick(Sender: TObject);
begin
  ApplyEnabled;
end;

procedure TModernProfileEditorWindowsSettingsFrame.DLLsEditChange(Sender: TObject);
begin
  ApplyEnabled;
end;

procedure TModernProfileEditorWindowsSettingsFrame.DLLsBrowseButtonClick(Sender: TObject);
Var S: String;
begin
  S:=Trim(DLLsEdit.Text);
  If S='' then S:=PrgSetup.BaseDir else S:=MakeAbsPath(S,PrgSetup.BaseDir);
  If not DirectoryExists(S) then S:=PrgSetup.BaseDir;
  If not SelectDirectory(Handle,LanguageSetup.ChooseFolder,S) then exit;
  S:=MakeRelPath(S,PrgSetup.BaseDir,True);
  If S='' then exit;
  DLLsEdit.Text:=S;
end;

procedure TModernProfileEditorWindowsSettingsFrame.FontsComboBoxChange(Sender: TObject);
begin
  ApplyEnabled;
end;

procedure TModernProfileEditorWindowsSettingsFrame.FontsBrowseButtonClick(Sender: TObject);
Var S: String;
begin
  S:=Trim(FontsDirEdit.Text);
  If S='' then S:=PrgSetup.BaseDir else S:=MakeAbsPath(S,PrgSetup.BaseDir);
  If not DirectoryExists(S) then S:=PrgSetup.BaseDir;
  If not SelectDirectory(Handle,LanguageSetup.ChooseFolder,S) then exit;
  S:=MakeRelPath(S,PrgSetup.BaseDir,True);
  If S='' then exit;
  FontsDirEdit.Text:=S;
end;

procedure TModernProfileEditorWindowsSettingsFrame.ShowFrame(Sender: TObject);
begin
  ReloadComboFromConfOpt(VersionComboBox,FWin32VersionConfOpt,True,FLoadedWin32Version);
  ReloadComboFromConfOpt(DepthComboBox,FWin32DepthConfOpt,True,FLoadedWin32Depth);
  ReloadComboFromConfOpt(DesktopComboBox,FWin32DesktopConfOpt,True,FLoadedWin32Desktop);
  ReloadComboFromConfOpt(ShimsComboBox,FWin32ShimsConfOpt,True,FLoadedWin32Shims);
  ReloadComboFromConfOpt(FontsComboBox,FWin32FontsConfOpt,True,FLoadedWin32Fonts);
  ApplyEnabled;
end;

procedure TModernProfileEditorWindowsSettingsFrame.Invalidate(Sender: TObject);
begin
  VersionComboBox.ItemIndex:=-1;
  DepthComboBox.ItemIndex:=-1;
  DesktopComboBox.ItemIndex:=-1;
  ShimsComboBox.ItemIndex:=-1;
  FontsComboBox.ItemIndex:=-1;
end;

procedure TModernProfileEditorWindowsSettingsFrame.InitGUI(var InitData: TModernProfileEditorInitData);
begin
  InitData.OnShowFrame:=ShowFrame;
  InitData.OnInvalidate:=Invalidate;

  NoFlicker(ActivateWindowsCheckBox);
  NoFlicker(VersionComboBox);
  NoFlicker(DepthComboBox);
  NoFlicker(DesktopComboBox);
  NoFlicker(ShimsComboBox);
  NoFlicker(DLLsEdit);
  NoFlicker(DLLsBrowseButton);
  NoFlicker(DLLsReplaceEdit);
  NoFlicker(FontsComboBox);
  NoFlicker(FontsDirEdit);
  NoFlicker(FontsBrowseButton);

  FWin32VersionConfOpt:=InitData.GameDB.ConfOpt.Win32VersionRust;
  FWin32DepthConfOpt:=InitData.GameDB.ConfOpt.Win32DepthRust;
  FWin32DesktopConfOpt:=InitData.GameDB.ConfOpt.Win32DesktopRust;
  FWin32ShimsConfOpt:=InitData.GameDB.ConfOpt.Win32ShimsRust;
  FWin32FontsConfOpt:=InitData.GameDB.ConfOpt.Win32FontsRust;

  ActivateWindowsCheckBox.Caption:=LanguageSetup.ProfileEditorWindowsEnabled;
  VersionLabel.Caption:=LanguageSetup.ProfileEditorWindowsVersion;
  DepthLabel.Caption:=LanguageSetup.ProfileEditorWindowsDepth;
  DesktopLabel.Caption:=LanguageSetup.ProfileEditorWindowsDesktop;
  ShimsLabel.Caption:=LanguageSetup.ProfileEditorWindowsShims;
  DLLsLabel.Caption:=LanguageSetup.ProfileEditorWindowsDLLs;
  DLLsReplaceLabel.Caption:=LanguageSetup.ProfileEditorWindowsDLLsReplace;
  FontsLabel.Caption:=LanguageSetup.ProfileEditorWindowsFonts;
  FontsDirLabel.Caption:=LanguageSetup.ProfileEditorWindowsFontsDir;
  UserIconLoader.DialogImage(DI_SelectFolder,DLLsBrowseButton);
  UserIconLoader.DialogImage(DI_SelectFolder,FontsBrowseButton);

  RebuildComboFromConfOpt(VersionComboBox,FWin32VersionConfOpt,'');
  RebuildComboFromConfOpt(DepthComboBox,FWin32DepthConfOpt,'');
  RebuildComboFromConfOpt(DesktopComboBox,FWin32DesktopConfOpt,'');
  RebuildComboFromConfOpt(ShimsComboBox,FWin32ShimsConfOpt,'');
  RebuildComboFromConfOpt(FontsComboBox,FWin32FontsConfOpt,'');

  AddDefaultValueHint(VersionComboBox);
  AddDefaultValueHint(DepthComboBox);
  AddDefaultValueHint(DesktopComboBox);
  AddDefaultValueHint(ShimsComboBox);
  AddDefaultValueHint(FontsComboBox);

  HelpContext:=ID_ProfileEditWindowsSettings;
end;

procedure TModernProfileEditorWindowsSettingsFrame.SetGame(const Game: TGame; const LoadFromTemplate: Boolean);
begin
  ActivateWindowsCheckBox.Checked:=Game.Win32;
  FLoadedWin32Version:=Trim(Game.Win32Version);
  FLoadedWin32Depth:=Trim(Game.Win32Depth);
  FLoadedWin32Desktop:=Trim(Game.Win32Desktop);
  FLoadedWin32Shims:=Trim(Game.Win32Shims);
  DLLsEdit.Text:=Trim(Game.Win32DLLs);
  DLLsReplaceEdit.Text:=Trim(Game.Win32DLLsReplace);
  FLoadedWin32Fonts:=Trim(Game.Win32Fonts);
  FontsDirEdit.Text:=Trim(Game.Win32FontsDir);
  ShowFrame(nil);
end;

procedure TModernProfileEditorWindowsSettingsFrame.GetGame(const Game: TGame);
begin
  If ActivateWindowsCheckBox.Enabled then
    Game.Win32:=ActivateWindowsCheckBox.Checked;
  If VersionComboBox.Enabled and (VersionComboBox.ItemIndex>=0) then
    Game.Win32Version:=VersionComboBox.Text;
  If DepthComboBox.Enabled and (DepthComboBox.ItemIndex>=0) then
    Game.Win32Depth:=DepthComboBox.Text;
  If DesktopComboBox.Enabled and (DesktopComboBox.ItemIndex>=0) then
    Game.Win32Desktop:=DesktopComboBox.Text;
  If ShimsComboBox.Enabled and (ShimsComboBox.ItemIndex>=0) then
    Game.Win32Shims:=ShimsComboBox.Text;
  If DLLsEdit.Enabled then
    Game.Win32DLLs:=Trim(DLLsEdit.Text);
  If DLLsReplaceEdit.Enabled then
    Game.Win32DLLsReplace:=Trim(DLLsReplaceEdit.Text);
  If FontsComboBox.Enabled and (FontsComboBox.ItemIndex>=0) then
    Game.Win32Fonts:=FontsComboBox.Text;
  If FontsDirEdit.Enabled then
    Game.Win32FontsDir:=Trim(FontsDirEdit.Text);
end;

end.
