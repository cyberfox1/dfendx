unit ModernProfileEditorMiscSettingsFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Spin, GameDBUnit, ModernProfileEditorFormUnit, PrgConsts;

type
  TModernProfileEditorMiscSettingsFrame = class(TFrame, IModernProfileEditorFrame)
    GameFixesGroupBox: TGroupBox;
    RewindGroupBox: TGroupBox;
    GameFixesLabel: TLabel;
    GameFixesComboBox: TComboBox;
    GameFixesOffLabel: TLabel;
    GameFixesOffEdit: TEdit;
    RewindCheckBox: TCheckBox;
    RewindMemoryLabel: TLabel;
    RewindMemoryEdit: TSpinEdit;
    RewindIntervalLabel: TLabel;
    RewindIntervalEdit: TSpinEdit;
    procedure GameFixesComboBoxChange(Sender: TObject);
    procedure RewindCheckBoxClick(Sender: TObject);
  private
    FTempGame: TGame;
    FGameFixesConfOpt: String;
    FLoadedGameFixes: String;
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

uses VistaToolsUnit, LanguageSetupUnit, CommonHelpers, HelpConsts;

{$R *.dfm}

constructor TModernProfileEditorMiscSettingsFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTempGame:=TModernProfileEditorForm(AOwner).TempGame;
end;

procedure TModernProfileEditorMiscSettingsFrame.ApplyEnabled;
Var Rust, SelectOff, RewindMemOn: Boolean;
begin
  Rust:=FTempGame.IsRustDOS;
  GameFixesLabel.Enabled:=Rust;
  GameFixesComboBox.Enabled:=Rust;
  If not Rust then begin
    SetComboNoSelect(GameFixesComboBox);
    SelectOff:=False;
  end else begin
    ReloadComboFromConfOpt(GameFixesComboBox,FGameFixesConfOpt,True,FLoadedGameFixes);
    SelectOff:=SameText(Trim(GameFixesComboBox.Text),'Select On') or SameText(Trim(GameFixesComboBox.Text),'Select Off');
  end;
  GameFixesOffLabel.Enabled:=SelectOff;
  GameFixesOffEdit.Enabled:=SelectOff;
  RewindCheckBox.Enabled:=Rust;
  RewindMemOn:=Rust and RewindCheckBox.Checked;
  RewindMemoryLabel.Enabled:=RewindMemOn;
  RewindMemoryEdit.Enabled:=RewindMemOn;
  RewindIntervalLabel.Enabled:=RewindMemOn;
  RewindIntervalEdit.Enabled:=RewindMemOn;
end;

procedure TModernProfileEditorMiscSettingsFrame.GameFixesComboBoxChange(Sender: TObject);
begin
  ApplyEnabled;
end;

procedure TModernProfileEditorMiscSettingsFrame.RewindCheckBoxClick(Sender: TObject);
begin
  ApplyEnabled;
end;

procedure TModernProfileEditorMiscSettingsFrame.ShowFrame(Sender: TObject);
begin
  ReloadComboFromConfOpt(GameFixesComboBox,FGameFixesConfOpt,True,FLoadedGameFixes);
  ApplyEnabled;
end;

procedure TModernProfileEditorMiscSettingsFrame.Invalidate(Sender: TObject);
begin
  GameFixesComboBox.ItemIndex:=-1;
end;

procedure TModernProfileEditorMiscSettingsFrame.InitGUI(var InitData: TModernProfileEditorInitData);
begin
  InitData.OnShowFrame:=ShowFrame;
  InitData.OnInvalidate:=Invalidate;

  NoFlicker(GameFixesGroupBox);
  NoFlicker(RewindGroupBox);
  NoFlicker(GameFixesComboBox);
  NoFlicker(GameFixesOffEdit);
  NoFlicker(RewindCheckBox);
  NoFlicker(RewindMemoryEdit);
  NoFlicker(RewindIntervalEdit);

  FGameFixesConfOpt:=InitData.GameDB.ConfOpt.GameFixesRust;

  GameFixesGroupBox.Caption:=LanguageSetup.ProfileEditorMiscGameFixesGroup;
  RewindGroupBox.Caption:=LanguageSetup.ProfileEditorMiscRewindGroup;
  GameFixesLabel.Caption:=LanguageSetup.ProfileEditorMiscGameFixes;
  GameFixesOffLabel.Caption:=LanguageSetup.ProfileEditorMiscGameFixesOff;
  RewindCheckBox.Caption:=LanguageSetup.ProfileEditorMiscRewind;
  RewindMemoryLabel.Caption:=LanguageSetup.ProfileEditorMiscRewindMemory;
  RewindIntervalLabel.Caption:=LanguageSetup.ProfileEditorMiscRewindInterval;
  If RewindMemoryLabel.Width>=RewindIntervalLabel.Width then
    RewindMemoryEdit.Left:=RewindMemoryLabel.Left+RewindMemoryLabel.Width+8
  else
    RewindMemoryEdit.Left:=RewindIntervalLabel.Left+RewindIntervalLabel.Width+8;
  RewindIntervalEdit.Left:=RewindMemoryEdit.Left;

  RebuildComboFromConfOpt(GameFixesComboBox,FGameFixesConfOpt,'');
  AddDefaultValueHint(GameFixesComboBox);

  HelpContext:=ID_ProfileEditMiscSettings;
end;

procedure TModernProfileEditorMiscSettingsFrame.SetGame(const Game: TGame; const LoadFromTemplate: Boolean);
Var I: Integer;
begin
  FLoadedGameFixes:=Trim(Game.GameFixes);
  GameFixesOffEdit.Text:=Game.GameFixesOff;
  RewindCheckBox.Checked:=Game.Rewind;
  If TryStrToInt(Trim(Game.RewindMemory),I) and (I>=RewindMemoryEdit.MinValue) and (I<=RewindMemoryEdit.MaxValue) then
    RewindMemoryEdit.Value:=I
  else
    RewindMemoryEdit.Text:='';
  If TryStrToInt(Trim(Game.RewindInterval),I) and (I>=RewindIntervalEdit.MinValue) and (I<=RewindIntervalEdit.MaxValue) then
    RewindIntervalEdit.Value:=I
  else
    RewindIntervalEdit.Text:='';
  ShowFrame(nil);
end;

procedure TModernProfileEditorMiscSettingsFrame.GetGame(const Game: TGame);
Var I: Integer;
begin
  If GameFixesComboBox.Enabled then begin
    If GameFixesComboBox.ItemIndex>=0 then
      Game.GameFixes:=GameFixesComboBox.Text
    else
      Game.GameFixes:='';
  end;
  If GameFixesOffEdit.Enabled then
    Game.GameFixesOff:=Trim(GameFixesOffEdit.Text);
  If RewindCheckBox.Enabled then
    Game.Rewind:=RewindCheckBox.Checked;
  If RewindMemoryEdit.Enabled and TryStrToInt(Trim(RewindMemoryEdit.Text),I) and (I>=RewindMemoryEdit.MinValue) and (I<=RewindMemoryEdit.MaxValue) then
    Game.RewindMemory:=IntToStr(I);
  If RewindIntervalEdit.Enabled and TryStrToInt(Trim(RewindIntervalEdit.Text),I) and (I>=RewindIntervalEdit.MinValue) and (I<=RewindIntervalEdit.MaxValue) then
    Game.RewindInterval:=IntToStr(I);
end;

end.
