unit ModernProfileEditorGlideFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons, Spin, GameDBUnit,
  ModernProfileEditorFormUnit, PrgConsts;

type
  TModernProfileEditorGlideFrame = class(TFrame, IModernProfileEditorFrame)
    ScrollBox: TScrollBox;
    GlideGroupBox: TGroupBox;
    PowerVRGroupBox: TGroupBox;
    VeriteGroupBox: TGroupBox;
    ToadForceGroupBox: TGroupBox;
    ActivateGlideCheckBox: TCheckBox;
    GlideEmulationLabel: TLabel;
    GlideEmulationComboBox: TComboBox;
    GlideEmulationPortLabel: TLabel;
    GlideEmulationPortComboBox: TComboBox;
    GlideEmulationLFBLabel: TLabel;
    GlideEmulationLFBComboBox: TComboBox;
    cbVoodooMemory: TComboBox;
    lblVoodooMemSize: TLabel;
    cbVoodooPerf: TComboBox;
    lblVoodooCard: TLabel;
    cbVoodooThreads: TComboBox;
    lblVoodooThreads: TLabel;
    cbVoodooBilinear: TComboBox;
    lblBilinearFilt: TLabel;
    lblVoodoScale: TLabel;
    cbVoodooGamma: TComboBox;
    lblVoodooGamma: TLabel;
    cbVoodooScale: TComboBox;
    lblVoodooModel: TLabel;
    lblVoodooMSAA: TLabel;
    lblVoodooAnisotropy: TLabel;
    cbVoodooModel: TComboBox;
    cbVoodooMSAA: TComboBox;
    cbVoodooAnisotropy: TComboBox;
    lblVoodooDither: TLabel;
    lblVoodooScaleShader: TLabel;
    lblVoodooReadback: TLabel;
    cbVoodooDither: TComboBox;
    cbVoodooScaleShader: TComboBox;
    cbVoodooReadback: TComboBox;
    ActivatePowerVRCheckBox: TCheckBox;
    lblPowerVRModel: TLabel;
    lblPowerVRFilter: TLabel;
    cbPowerVRModel: TComboBox;
    cbPowerVRFilter: TComboBox;
    lblVeriteRisc: TLabel;
    lblVeriteMhz: TLabel;
    lblVeriteRom: TLabel;
    cbVeriteRisc: TComboBox;
    spinVeriteMhz: TSpinEdit;
    editVeriteRom: TEdit;
    btnVeriteRomBrowse: TSpeedButton;
    lblToadForceMemory: TLabel;
    lblToadForceRenderer: TLabel;
    lblToadForceGamma: TLabel;
    lblToadForceIdentity: TLabel;
    cbToadForceMemory: TComboBox;
    cbToadForceRenderer: TComboBox;
    cbToadForceGamma: TComboBox;
    cbToadForceIdentity: TComboBox;
    procedure ActivateGlideCheckBoxClick(Sender: TObject);
    procedure ActivatePowerVRCheckBoxClick(Sender: TObject);
    procedure btnVeriteRomBrowseClick(Sender: TObject);
  private
    FTempGame: TGame;
    FGetFrame: TGetFrameFunction;
    FGlideForcedChecked: Boolean;
    FSavedGlideEnabled: Boolean;
    FGlideEmulationConfOpt: String;
    FGlideEmulationPortConfOpt: String;
    FGlideEmulationLFBConfOpt: String;
    FGlideEmulationLFBXConfOpt: String;
    FGlideVoodooMemConfOpt: String;
    FGlideVoodooMemPureConfOpt: String;
    FGlideVoodooCardXConfOpt: String;
    FGlideVoodooCardRustConfOpt: String;
    FGlideVoodooPerfPureConfOpt: String;
    FGlideVoodooThreadsConfOpt: String;
    FGlideVoodooBilinearConfOpt: String;
    FGlideVoodooScaleConfOpt: String;
    FGlideVoodooScaleRustConfOpt: String;
    FGlideVoodooGammaConfOpt: String;
    FGlideVoodooGammaRustConfOpt: String;
    FGlideVoodooModelRustConfOpt: String;
    FGlideVoodooMSAARustConfOpt: String;
    FGlideVoodooAnisotropyRustConfOpt: String;
    FGlideVoodooDitherRustConfOpt: String;
    FGlideVoodooScaleShaderRustConfOpt: String;
    FGlideVoodooReadbackRustConfOpt: String;
    FPowerVRModelRustConfOpt: String;
    FPowerVRFilterRustConfOpt: String;
    FVeriteRiscRustConfOpt: String;
    FToadForceMemRustConfOpt: String;
    FToadForceRendererRustConfOpt: String;
    FToadForceIdentityRustConfOpt: String;
    function GetSelectedDosBoxKind: TDOSBoxKind;
    function GetSelectedVideoCard: String;
    procedure GetGlideCombos(var Combos: array of TComboBox);
    procedure ApplyKindEnable;
    procedure SetGlideCombos(const KeepState: Boolean);
    procedure Invalidate(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    procedure InitGUI(var InitData: TModernProfileEditorInitData);
    procedure SetGame(const Game: TGame; const LoadFromTemplate: Boolean);
    procedure GetGame(const Game: TGame);
    procedure ShowFrame(Sender: TObject);
  end;

implementation

uses
  Math, VistaToolsUnit, LanguageSetupUnit, CommonHelpers, CommonTools,
  PrgSetupUnit, GameDBHelpers, GameDBToolsHelpers, HelpConsts,
  ModernProfileEditorGraphicsFrameUnit;

{$R *.dfm}

constructor TModernProfileEditorGlideFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTempGame := nil;
  FGetFrame := nil;
  FGlideForcedChecked := False;
  FSavedGlideEnabled := False;
  if AOwner is TModernProfileEditorForm then
    FTempGame := TModernProfileEditorForm(AOwner).TempGame;
end;

function TModernProfileEditorGlideFrame.GetSelectedDosBoxKind: TDOSBoxKind;
begin
  if (FTempGame = nil) and (Owner is TModernProfileEditorForm) then
    FTempGame := TModernProfileEditorForm(Owner).TempGame;
  if FTempGame <> nil then
    Result := FTempGame.DosBoxKind
  else
    Result := dbkUnknown;
end;

function TModernProfileEditorGlideFrame.GetSelectedVideoCard: String;
var
  Frame: TFrame;
  P: Integer;
begin
  Result := '';
  if Assigned(FGetFrame) then begin
    Frame := FGetFrame(TModernProfileEditorGraphicsFrame);
    if Frame is TModernProfileEditorGraphicsFrame then
      Result := Trim(TModernProfileEditorGraphicsFrame(Frame).VideoCardComboBox.Text);
  end;
  if (Result = '') and (FTempGame <> nil) then
    Result := Trim(FTempGame.VideoCard);
  P := Pos('(', Result);
  if P > 0 then
    Result := Trim(Copy(Result, 1, P - 1));
end;

procedure TModernProfileEditorGlideFrame.GetGlideCombos(var Combos: array of TComboBox);
begin
  Combos[0] := GlideEmulationComboBox;
  Combos[1] := GlideEmulationPortComboBox;
  Combos[2] := GlideEmulationLFBComboBox;
  Combos[3] := cbVoodooMemory;
  Combos[4] := cbVoodooPerf;
  Combos[5] := cbVoodooThreads;
  Combos[6] := cbVoodooBilinear;
  Combos[7] := cbVoodooScale;
  Combos[8] := cbVoodooGamma;
  Combos[9] := cbVoodooModel;
  Combos[10] := cbVoodooMSAA;
  Combos[11] := cbVoodooAnisotropy;
  Combos[12] := cbVoodooDither;
  Combos[13] := cbVoodooScaleShader;
  Combos[14] := cbVoodooReadback;
  Combos[15] := cbPowerVRModel;
  Combos[16] := cbPowerVRFilter;
  Combos[17] := cbVeriteRisc;
  Combos[18] := cbToadForceMemory;
  Combos[19] := cbToadForceRenderer;
  Combos[20] := cbToadForceGamma;
  Combos[21] := cbToadForceIdentity;
end;

procedure TModernProfileEditorGlideFrame.ApplyKindEnable;
var
  Kind: TDOSBoxKind;
  VideoCard: String;
  OnAny, OnClassic, OnX, OnStagingNew, OnPure, OnRust, OnRustBuiltIn3dfx: Boolean;
  OnGlide, OnPVR, OnPort, OnLFB, OnMem, OnCardOrPerf, OnThreads, OnBilinear, OnScale, OnGamma, OnModel: Boolean;
begin
  { Enable only options that exist for the selected DOSBox kind.
    Staging old (<0.83): no [voodoo] conf block like 0.83+ — only basic enable/mode. }
  Kind := GetSelectedDosBoxKind;
  OnX := Kind = dbkX;
  OnStagingNew := (Kind = dbkStaging) and (FTempGame <> nil) and (not FTempGame.IsOldStaging);
  OnPure := Kind = dbkPure;
  OnRust := Kind = dbkRust;
  OnClassic := Kind = dbkStandard;
  OnAny := OnClassic or OnX or (Kind = dbkStaging) or OnPure or OnRust or (Kind = dbkGeardox);

  VideoCard := GetSelectedVideoCard;
  OnRustBuiltIn3dfx := OnRust and (SameText(VideoCard, 'svga_voodoo3') or SameText(VideoCard, 'svga_banshee'));

  ActivateGlideCheckBox.Enabled := OnAny and not OnRustBuiltIn3dfx;
  ActivatePowerVRCheckBox.Enabled := OnRust;

  if OnRustBuiltIn3dfx then begin
    if not FGlideForcedChecked then begin
      FSavedGlideEnabled := ActivateGlideCheckBox.Checked;
      FGlideForcedChecked := True;
    end;
    ActivateGlideCheckBox.Checked := True;
  end else if FGlideForcedChecked then begin
    FGlideForcedChecked := False;
    ActivateGlideCheckBox.Checked := FSavedGlideEnabled;
  end else if not OnAny then
    ActivateGlideCheckBox.Checked := False;

  OnGlide := ActivateGlideCheckBox.Checked;
  OnPVR := OnRust and ActivatePowerVRCheckBox.Checked;

  OnPort := OnClassic and OnGlide;
  OnLFB := (OnClassic or OnX) and OnGlide;
  OnMem := (OnX or OnStagingNew or OnPure or (OnRust and not OnRustBuiltIn3dfx)) and OnGlide;
  OnCardOrPerf := (OnX or OnPure or OnRust) and OnGlide;
  OnThreads := OnStagingNew and OnGlide;
  OnBilinear := (OnStagingNew or OnRust) and OnGlide;
  OnScale := (OnPure or OnRust) and OnGlide;
  OnGamma := (OnPure or (OnRust and not OnRustBuiltIn3dfx)) and OnGlide;
  OnModel := OnRust and not OnRustBuiltIn3dfx and OnGlide;

  GlideEmulationLabel.Enabled := OnAny and not OnRustBuiltIn3dfx and OnGlide;
  GlideEmulationComboBox.Enabled := OnAny and not OnRustBuiltIn3dfx and OnGlide;

  GlideEmulationPortLabel.Enabled := OnPort;
  GlideEmulationPortComboBox.Enabled := OnPort;

  GlideEmulationLFBLabel.Enabled := OnLFB;
  GlideEmulationLFBComboBox.Enabled := OnLFB;

  lblVoodooMemSize.Enabled := OnMem;
  cbVoodooMemory.Enabled := OnMem;

  lblVoodooCard.Enabled := OnCardOrPerf;
  cbVoodooPerf.Enabled := OnCardOrPerf;

  lblVoodooThreads.Enabled := OnThreads;
  cbVoodooThreads.Enabled := OnThreads;

  lblBilinearFilt.Enabled := OnBilinear;
  cbVoodooBilinear.Enabled := OnBilinear;

  lblVoodoScale.Enabled := OnScale;
  cbVoodooScale.Enabled := OnScale;

  lblVoodooGamma.Enabled := OnGamma;
  cbVoodooGamma.Enabled := OnGamma;

  lblVoodooModel.Enabled := OnModel;
  cbVoodooModel.Enabled := OnModel;

  lblVoodooMSAA.Enabled := OnRust and OnGlide;
  cbVoodooMSAA.Enabled := OnRust and OnGlide;

  lblVoodooAnisotropy.Enabled := OnRust and OnGlide;
  cbVoodooAnisotropy.Enabled := OnRust and OnGlide;

  lblVoodooDither.Enabled := OnRust and OnGlide;
  cbVoodooDither.Enabled := OnRust and OnGlide;

  lblVoodooScaleShader.Enabled := OnRust and OnGlide;
  cbVoodooScaleShader.Enabled := OnRust and OnGlide;

  lblVoodooReadback.Enabled := OnRust and OnGlide;
  cbVoodooReadback.Enabled := OnRust and OnGlide;

  lblPowerVRModel.Enabled := OnPVR;
  cbPowerVRModel.Enabled := OnPVR;
  lblPowerVRFilter.Enabled := OnPVR;
  cbPowerVRFilter.Enabled := OnPVR;

  lblVeriteRisc.Enabled := OnRust;
  cbVeriteRisc.Enabled := OnRust;
  lblVeriteMhz.Enabled := OnRust;
  spinVeriteMhz.Enabled := OnRust;
  lblVeriteRom.Enabled := OnRust;
  editVeriteRom.Enabled := OnRust;
  btnVeriteRomBrowse.Enabled := OnRust;

  lblToadForceMemory.Enabled := OnRust;
  cbToadForceMemory.Enabled := OnRust;
  lblToadForceRenderer.Enabled := OnRust;
  cbToadForceRenderer.Enabled := OnRust;
  lblToadForceGamma.Enabled := OnRust;
  cbToadForceGamma.Enabled := OnRust;
  lblToadForceIdentity.Enabled := OnRust;
  cbToadForceIdentity.Enabled := OnRust;
end;

procedure TModernProfileEditorGlideFrame.SetGlideCombos(const KeepState: Boolean);
var
  Kind: TDOSBoxKind;
  ListSrc, GameVal, S: String;

  procedure SyncCombo(Combo: TComboBox; const ConfOptList, FieldVal: String);
  begin
    if Combo.Enabled then
      ReloadComboFromConfOpt(Combo, ConfOptList, KeepState, FieldVal)
    else
      SetComboNoSelect(Combo);
  end;

begin
  ApplyKindEnable;
  Kind := GetSelectedDosBoxKind;

  GameVal := '';
  if FTempGame <> nil then begin
    S := Trim(ExtUpperCase(FTempGame.GlideEmulation));
    if (S = '0') or (S = 'FALSE') then GameVal := LanguageSetup.Off
    else if (S = '1') or (S = 'TRUE') then GameVal := LanguageSetup.On
    else GameVal := Trim(FTempGame.GlideEmulation);
  end;
  SyncCombo(GlideEmulationComboBox, FGlideEmulationConfOpt, GameVal);

  if FTempGame <> nil then GameVal := FTempGame.GlidePort else GameVal := '';
  SyncCombo(GlideEmulationPortComboBox, FGlideEmulationPortConfOpt, GameVal);

  if Kind = dbkX then ListSrc := FGlideEmulationLFBXConfOpt else ListSrc := FGlideEmulationLFBConfOpt;
  if FTempGame <> nil then GameVal := FTempGame.GlideLFB else GameVal := '';
  SyncCombo(GlideEmulationLFBComboBox, ListSrc, GameVal);

  if Kind in [dbkPure, dbkRust] then ListSrc := FGlideVoodooMemPureConfOpt else ListSrc := FGlideVoodooMemConfOpt;
  if FTempGame <> nil then GameVal := FTempGame.GlideVoodooMem else GameVal := '';
  SyncCombo(cbVoodooMemory, ListSrc, GameVal);

  case Kind of
    dbkPure: ListSrc := FGlideVoodooPerfPureConfOpt;
    dbkRust: ListSrc := FGlideVoodooCardRustConfOpt;
    else     ListSrc := FGlideVoodooCardXConfOpt;
  end;
  if FTempGame <> nil then begin
    if Kind = dbkPure then GameVal := FTempGame.GlidePurePerf else GameVal := FTempGame.GlideVoodooCard;
  end else
    GameVal := '';
  SyncCombo(cbVoodooPerf, ListSrc, GameVal);

  if FTempGame <> nil then GameVal := FTempGame.GlideVoodooThreads else GameVal := '';
  SyncCombo(cbVoodooThreads, FGlideVoodooThreadsConfOpt, GameVal);

  if FTempGame <> nil then GameVal := FTempGame.GlideBilinear else GameVal := '';
  SyncCombo(cbVoodooBilinear, FGlideVoodooBilinearConfOpt, GameVal);

  if Kind = dbkRust then ListSrc := FGlideVoodooScaleRustConfOpt else ListSrc := FGlideVoodooScaleConfOpt;
  if FTempGame <> nil then GameVal := FTempGame.GlideVoodooScale else GameVal := '';
  SyncCombo(cbVoodooScale, ListSrc, GameVal);

  if Kind = dbkRust then ListSrc := FGlideVoodooGammaRustConfOpt else ListSrc := FGlideVoodooGammaConfOpt;
  if FTempGame <> nil then GameVal := FTempGame.GlideVoodooGamma else GameVal := '';
  SyncCombo(cbVoodooGamma, ListSrc, GameVal);

  if FTempGame <> nil then GameVal := FTempGame.GlideVoodooModel else GameVal := '';
  SyncCombo(cbVoodooModel, FGlideVoodooModelRustConfOpt, GameVal);

  if FTempGame <> nil then GameVal := FTempGame.GlideVoodooMSAA else GameVal := '';
  SyncCombo(cbVoodooMSAA, FGlideVoodooMSAARustConfOpt, GameVal);

  if FTempGame <> nil then GameVal := FTempGame.GlideVoodooAnisotropy else GameVal := '';
  SyncCombo(cbVoodooAnisotropy, FGlideVoodooAnisotropyRustConfOpt, GameVal);

  if FTempGame <> nil then GameVal := FTempGame.GlideVoodooDither else GameVal := '';
  SyncCombo(cbVoodooDither, FGlideVoodooDitherRustConfOpt, GameVal);

  if FTempGame <> nil then GameVal := FTempGame.GlideVoodooScaleShader else GameVal := '';
  SyncCombo(cbVoodooScaleShader, FGlideVoodooScaleShaderRustConfOpt, GameVal);

  if FTempGame <> nil then GameVal := FTempGame.GlideVoodooReadback else GameVal := '';
  SyncCombo(cbVoodooReadback, FGlideVoodooReadbackRustConfOpt, GameVal);

  if FTempGame <> nil then GameVal := FTempGame.PowerVRModel else GameVal := '';
  SyncCombo(cbPowerVRModel, FPowerVRModelRustConfOpt, GameVal);

  if FTempGame <> nil then GameVal := FTempGame.PowerVRFilter else GameVal := '';
  SyncCombo(cbPowerVRFilter, FPowerVRFilterRustConfOpt, GameVal);

  if FTempGame <> nil then GameVal := FTempGame.VeriteRisc else GameVal := '';
  SyncCombo(cbVeriteRisc, FVeriteRiscRustConfOpt, GameVal);

  if FTempGame <> nil then GameVal := FTempGame.ToadForceMemory else GameVal := '';
  SyncCombo(cbToadForceMemory, FToadForceMemRustConfOpt, GameVal);

  if FTempGame <> nil then GameVal := FTempGame.ToadForceRenderer else GameVal := '';
  SyncCombo(cbToadForceRenderer, FToadForceRendererRustConfOpt, GameVal);

  if FTempGame <> nil then GameVal := FTempGame.ToadForceGamma else GameVal := '';
  SyncCombo(cbToadForceGamma, FGlideVoodooGammaRustConfOpt, GameVal);

  if FTempGame <> nil then GameVal := FTempGame.ToadForceIdentity else GameVal := '';
  SyncCombo(cbToadForceIdentity, FToadForceIdentityRustConfOpt, GameVal);
end;

procedure TModernProfileEditorGlideFrame.InitGUI(var InitData: TModernProfileEditorInitData);
var
  St: TStringList;
  I: Integer;
  S: String;
begin
  InitData.OnShowFrame := ShowFrame;
  InitData.OnInvalidate := Invalidate;
  FGetFrame := InitData.GetFrame;

  NoFlicker(GlideGroupBox);
  NoFlicker(PowerVRGroupBox);
  NoFlicker(VeriteGroupBox);
  NoFlicker(ToadForceGroupBox);
  NoFlicker(ActivateGlideCheckBox);
  NoFlicker(GlideEmulationComboBox);
  NoFlicker(GlideEmulationPortComboBox);
  NoFlicker(GlideEmulationLFBComboBox);
  NoFlicker(cbVoodooMemory);
  NoFlicker(cbVoodooPerf);
  NoFlicker(cbVoodooThreads);
  NoFlicker(cbVoodooBilinear);
  NoFlicker(cbVoodooScale);
  NoFlicker(cbVoodooGamma);
  NoFlicker(cbVoodooModel);
  NoFlicker(cbVoodooMSAA);
  NoFlicker(cbVoodooAnisotropy);
  NoFlicker(cbVoodooDither);
  NoFlicker(cbVoodooScaleShader);
  NoFlicker(cbVoodooReadback);
  NoFlicker(ActivatePowerVRCheckBox);
  NoFlicker(cbPowerVRModel);
  NoFlicker(cbPowerVRFilter);
  NoFlicker(cbVeriteRisc);
  NoFlicker(spinVeriteMhz);
  NoFlicker(editVeriteRom);
  NoFlicker(cbToadForceMemory);
  NoFlicker(cbToadForceRenderer);
  NoFlicker(cbToadForceGamma);
  NoFlicker(cbToadForceIdentity);

  GlideGroupBox.Caption := LanguageSetup.GameGlideGroup;
  PowerVRGroupBox.Caption := LanguageSetup.GamePowerVRGroup;
  VeriteGroupBox.Caption := LanguageSetup.GameVeriteGroup;
  ToadForceGroupBox.Caption := LanguageSetup.GameToadForceGroup;
  ActivateGlideCheckBox.Caption := LanguageSetup.ProfileEditorGlideEnabled;
  GlideEmulationLabel.Caption := LanguageSetup.GameGlideEmulation;
  GlideEmulationPortLabel.Caption := LanguageSetup.GameGlideEmulationPort;
  GlideEmulationLFBLabel.Caption := LanguageSetup.GameGlideEmulationLFB;
  lblVoodooMemSize.Caption := LanguageSetup.GameGlideVoodooMem;
  lblVoodooCard.Caption := LanguageSetup.GameGlideVoodooCard;
  lblVoodooThreads.Caption := LanguageSetup.GameGlideVoodooThreads;
  lblBilinearFilt.Caption := LanguageSetup.GameGlideBilinear;
  lblVoodoScale.Caption := LanguageSetup.GameGlideScale;
  lblVoodooGamma.Caption := LanguageSetup.GameGlideGamma;
  lblVoodooModel.Caption := LanguageSetup.GameGlideVoodooModel;
  lblVoodooMSAA.Caption := LanguageSetup.GameGlideVoodooMSAA;
  lblVoodooAnisotropy.Caption := LanguageSetup.GameGlideVoodooAnisotropy;
  lblVoodooDither.Caption := LanguageSetup.GameGlideVoodooDither;
  lblVoodooScaleShader.Caption := LanguageSetup.GameGlideVoodooScaleShader;
  lblVoodooReadback.Caption := LanguageSetup.GameGlideVoodooReadback;
  ActivatePowerVRCheckBox.Caption := LanguageSetup.GamePowerVREnabled;
  lblPowerVRModel.Caption := LanguageSetup.GamePowerVRModel;
  lblPowerVRFilter.Caption := LanguageSetup.GamePowerVRFilter;
  lblVeriteRisc.Caption := LanguageSetup.GameVeriteRisc;
  lblVeriteMhz.Caption := LanguageSetup.GameVeriteMhz;
  lblVeriteRom.Caption := LanguageSetup.GameVeriteRom;
  btnVeriteRomBrowse.Hint := LanguageSetup.ChooseFile;
  lblToadForceMemory.Caption := LanguageSetup.GameToadForceMemory;
  lblToadForceRenderer.Caption := LanguageSetup.GameToadForceRenderer;
  lblToadForceGamma.Caption := LanguageSetup.GameToadForceGamma;
  lblToadForceIdentity.Caption := LanguageSetup.GameToadForceIdentity;

  St := ValueToList(InitData.GameDB.ConfOpt.GlideEmulation, ',');
  for I := 0 to St.Count - 1 do begin
    S := Trim(ExtUpperCase(St[I]));
    if S = 'FALSE' then St[I] := LanguageSetup.Off;
    if S = 'TRUE' then St[I] := LanguageSetup.On;
  end;
  FGlideEmulationConfOpt := '';
  for I := 0 to St.Count - 1 do begin
    if I > 0 then FGlideEmulationConfOpt := FGlideEmulationConfOpt + ',';
    FGlideEmulationConfOpt := FGlideEmulationConfOpt + St[I];
  end;
  St.Free;

  FGlideEmulationPortConfOpt := InitData.GameDB.ConfOpt.GlideEmulationPort;
  FGlideEmulationLFBConfOpt := InitData.GameDB.ConfOpt.GlideEmulationLFB;
  FGlideEmulationLFBXConfOpt := InitData.GameDB.ConfOpt.GlideEmulationLFBX;
  FGlideVoodooMemConfOpt := InitData.GameDB.ConfOpt.GlideVoodooMem;
  FGlideVoodooMemPureConfOpt := InitData.GameDB.ConfOpt.GlideVoodooMemPure;
  FGlideVoodooCardXConfOpt := InitData.GameDB.ConfOpt.GlideVoodooCardX;
  FGlideVoodooCardRustConfOpt := InitData.GameDB.ConfOpt.GlideVoodooCardRust;
  FGlideVoodooPerfPureConfOpt := InitData.GameDB.ConfOpt.GlideVoodooPerfPure;
  FGlideVoodooThreadsConfOpt := InitData.GameDB.ConfOpt.GlideVoodooThreads;
  FGlideVoodooBilinearConfOpt := InitData.GameDB.ConfOpt.GlideVoodooBilinear;
  FGlideVoodooScaleConfOpt := InitData.GameDB.ConfOpt.GlideVoodooScale;
  FGlideVoodooScaleRustConfOpt := InitData.GameDB.ConfOpt.GlideVoodooScaleRust;
  FGlideVoodooGammaConfOpt := InitData.GameDB.ConfOpt.GlideVoodooGamma;
  FGlideVoodooGammaRustConfOpt := InitData.GameDB.ConfOpt.GlideVoodooGammaRust;
  FGlideVoodooModelRustConfOpt := InitData.GameDB.ConfOpt.GlideVoodooModelRust;
  FGlideVoodooMSAARustConfOpt := InitData.GameDB.ConfOpt.GlideVoodooMSAARust;
  FGlideVoodooAnisotropyRustConfOpt := InitData.GameDB.ConfOpt.GlideVoodooAnisotropyRust;
  FGlideVoodooDitherRustConfOpt := InitData.GameDB.ConfOpt.GlideVoodooDitherRust;
  FGlideVoodooScaleShaderRustConfOpt := InitData.GameDB.ConfOpt.GlideVoodooScaleShaderRust;
  FGlideVoodooReadbackRustConfOpt := InitData.GameDB.ConfOpt.GlideVoodooReadbackRust;
  FPowerVRModelRustConfOpt := InitData.GameDB.ConfOpt.PowerVRModelRust;
  FPowerVRFilterRustConfOpt := InitData.GameDB.ConfOpt.PowerVRFilterRust;
  FVeriteRiscRustConfOpt := InitData.GameDB.ConfOpt.VeriteRiscRust;
  FToadForceMemRustConfOpt := InitData.GameDB.ConfOpt.ToadForceMemRust;
  FToadForceRendererRustConfOpt := InitData.GameDB.ConfOpt.ToadForceRendererRust;
  FToadForceIdentityRustConfOpt := InitData.GameDB.ConfOpt.ToadForceIdentityRust;

  HelpContext := ID_ProfileEditGlide;
end;

procedure TModernProfileEditorGlideFrame.Invalidate(Sender: TObject);
var
  Combos: array[0..21] of TComboBox;
  I: Integer;
begin
  GetGlideCombos(Combos);
  for I := 0 to 21 do
    SetComboNoSelect(Combos[I]);
end;

procedure TModernProfileEditorGlideFrame.ActivateGlideCheckBoxClick(Sender: TObject);
begin
  SetGlideCombos(True);
end;

procedure TModernProfileEditorGlideFrame.ActivatePowerVRCheckBoxClick(Sender: TObject);
begin
  SetGlideCombos(True);
end;

procedure TModernProfileEditorGlideFrame.ShowFrame(Sender: TObject);
begin
  if (FTempGame = nil) and (Owner is TModernProfileEditorForm) then
    FTempGame := TModernProfileEditorForm(Owner).TempGame;
  SetGlideCombos(True);
end;

procedure TModernProfileEditorGlideFrame.SetGame(const Game: TGame; const LoadFromTemplate: Boolean);
var
  I: Integer;
begin
  if (FTempGame = nil) and (Owner is TModernProfileEditorForm) then
    FTempGame := TModernProfileEditorForm(Owner).TempGame;

  FGlideForcedChecked := False;
  ActivateGlideCheckBox.Checked := Game.GlideEnabled;
  ActivatePowerVRCheckBox.Checked := Game.PowerVREnabled;
  if TryStrToInt(Trim(Game.VeriteMhz), I) and (I >= spinVeriteMhz.MinValue) and (I <= spinVeriteMhz.MaxValue) then
    spinVeriteMhz.Value := I
  else
    spinVeriteMhz.Text := '';
  editVeriteRom.Text := Game.VeriteRom;
  SetGlideCombos(False);
end;

procedure TModernProfileEditorGlideFrame.GetGame(const Game: TGame);
var
  S: String;
  Kind: TDOSBoxKind;
  I: Integer;
begin
  Kind := GetSelectedDosBoxKind;

  if ActivateGlideCheckBox.Enabled then
    Game.GlideEnabled := ActivateGlideCheckBox.Checked;

  if GlideEmulationComboBox.Enabled and (GlideEmulationComboBox.ItemIndex >= 0) then begin
    S := GlideEmulationComboBox.Items[GlideEmulationComboBox.ItemIndex];
    if S = LanguageSetup.On then S := 'true';
    if S = LanguageSetup.Off then S := 'false';
    Game.GlideEmulation := S;
  end;
  if GlideEmulationPortComboBox.Enabled and (GlideEmulationPortComboBox.ItemIndex >= 0) then
    Game.GlidePort := GlideEmulationPortComboBox.Items[GlideEmulationPortComboBox.ItemIndex];
  if GlideEmulationLFBComboBox.Enabled and (GlideEmulationLFBComboBox.ItemIndex >= 0) then
    Game.GlideLFB := GlideEmulationLFBComboBox.Items[GlideEmulationLFBComboBox.ItemIndex];
  if cbVoodooMemory.Enabled and (cbVoodooMemory.ItemIndex >= 0) then
    Game.GlideVoodooMem := cbVoodooMemory.Items[cbVoodooMemory.ItemIndex];
  if cbVoodooPerf.Enabled and (cbVoodooPerf.ItemIndex >= 0) then begin
    if Kind = dbkPure then
      Game.GlidePurePerf := cbVoodooPerf.Items[cbVoodooPerf.ItemIndex]
    else if Kind in [dbkX, dbkRust] then
      Game.GlideVoodooCard := cbVoodooPerf.Items[cbVoodooPerf.ItemIndex];
  end;
  if cbVoodooThreads.Enabled and (cbVoodooThreads.ItemIndex >= 0) then
    Game.GlideVoodooThreads := cbVoodooThreads.Items[cbVoodooThreads.ItemIndex];
  if cbVoodooBilinear.Enabled and (cbVoodooBilinear.ItemIndex >= 0) then
    Game.GlideBilinear := cbVoodooBilinear.Items[cbVoodooBilinear.ItemIndex];
  if cbVoodooScale.Enabled and (cbVoodooScale.ItemIndex >= 0) then
    Game.GlideVoodooScale := cbVoodooScale.Items[cbVoodooScale.ItemIndex];
  if cbVoodooGamma.Enabled and (cbVoodooGamma.ItemIndex >= 0) then
    Game.GlideVoodooGamma := cbVoodooGamma.Items[cbVoodooGamma.ItemIndex];
  if cbVoodooModel.Enabled and (cbVoodooModel.ItemIndex >= 0) then
    Game.GlideVoodooModel := cbVoodooModel.Items[cbVoodooModel.ItemIndex];
  if cbVoodooMSAA.Enabled and (cbVoodooMSAA.ItemIndex >= 0) then
    Game.GlideVoodooMSAA := cbVoodooMSAA.Items[cbVoodooMSAA.ItemIndex];
  if cbVoodooAnisotropy.Enabled and (cbVoodooAnisotropy.ItemIndex >= 0) then
    Game.GlideVoodooAnisotropy := cbVoodooAnisotropy.Items[cbVoodooAnisotropy.ItemIndex];
  if cbVoodooDither.Enabled and (cbVoodooDither.ItemIndex >= 0) then
    Game.GlideVoodooDither := cbVoodooDither.Items[cbVoodooDither.ItemIndex];
  if cbVoodooScaleShader.Enabled and (cbVoodooScaleShader.ItemIndex >= 0) then
    Game.GlideVoodooScaleShader := cbVoodooScaleShader.Items[cbVoodooScaleShader.ItemIndex];
  if cbVoodooReadback.Enabled and (cbVoodooReadback.ItemIndex >= 0) then
    Game.GlideVoodooReadback := cbVoodooReadback.Items[cbVoodooReadback.ItemIndex];
  if ActivatePowerVRCheckBox.Enabled then
    Game.PowerVREnabled := ActivatePowerVRCheckBox.Checked;
  if cbPowerVRModel.Enabled and (cbPowerVRModel.ItemIndex >= 0) then
    Game.PowerVRModel := cbPowerVRModel.Items[cbPowerVRModel.ItemIndex];
  if cbPowerVRFilter.Enabled and (cbPowerVRFilter.ItemIndex >= 0) then
    Game.PowerVRFilter := cbPowerVRFilter.Items[cbPowerVRFilter.ItemIndex];
  if cbVeriteRisc.Enabled and (cbVeriteRisc.ItemIndex >= 0) then
    Game.VeriteRisc := cbVeriteRisc.Items[cbVeriteRisc.ItemIndex];
  if spinVeriteMhz.Enabled and TryStrToInt(Trim(spinVeriteMhz.Text), I) and (I >= spinVeriteMhz.MinValue) and (I <= spinVeriteMhz.MaxValue) then
    Game.VeriteMhz := IntToStr(I);
  if editVeriteRom.Enabled then
    Game.VeriteRom := Trim(editVeriteRom.Text);
  if cbToadForceMemory.Enabled and (cbToadForceMemory.ItemIndex >= 0) then
    Game.ToadForceMemory := cbToadForceMemory.Items[cbToadForceMemory.ItemIndex];
  if cbToadForceRenderer.Enabled and (cbToadForceRenderer.ItemIndex >= 0) then
    Game.ToadForceRenderer := cbToadForceRenderer.Items[cbToadForceRenderer.ItemIndex];
  if cbToadForceGamma.Enabled and (cbToadForceGamma.ItemIndex >= 0) then
    Game.ToadForceGamma := cbToadForceGamma.Items[cbToadForceGamma.ItemIndex];
  if cbToadForceIdentity.Enabled and (cbToadForceIdentity.ItemIndex >= 0) then
    Game.ToadForceIdentity := cbToadForceIdentity.Items[cbToadForceIdentity.ItemIndex];
end;

procedure TModernProfileEditorGlideFrame.btnVeriteRomBrowseClick(Sender: TObject);
var
  S: String;
  OD: TOpenDialog;
begin
  S := Trim(editVeriteRom.Text);
  if S = '' then S := PrgSetup.BaseDir else S := MakeAbsPath(S, PrgSetup.BaseDir);
  OD := TOpenDialog.Create(Self);
  try
    OD.Title := LanguageSetup.ChooseFile;
    OD.DefaultExt := 'rom';
    OD.Filter := 'Verite ROM (*.rom;*.bin)|*.rom;*.bin|All files (*.*)|*.*';
    OD.Options := OD.Options + [ofFileMustExist, ofPathMustExist, ofHideReadOnly];
    if FileExists(S) then begin
      OD.InitialDir := ExtractFilePath(S);
      OD.FileName := ExtractFileName(S);
    end else if DirectoryExists(S) then
      OD.InitialDir := S
    else
      OD.InitialDir := PrgSetup.BaseDir;
    if not OD.Execute then Exit;
    S := MakeRelPath(OD.FileName, PrgSetup.BaseDir, True);
    editVeriteRom.Text := S;
  finally
    OD.Free;
  end;
end;

end.
