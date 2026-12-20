unit ModernProfileEditorImageQualityFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Spin, ExtCtrls, GameDBUnit, ModernProfileEditorFormUnit,
  PrgConsts;

type
  TModernProfileEditorImageQualityFrame = class(TFrame, IModernProfileEditorFrame)
    DeinterlacingLabel: TLabel;
    DeinterlacingComboBox: TComboBox;
    DeditheringLabel: TLabel;
    DeditheringComboBox: TComboBox;
    CrtColorProfileLabel: TLabel;
    CrtColorProfileComboBox: TComboBox;
    ColorSpaceLabel: TLabel;
    ColorSpaceComboBox: TComboBox;
    IntegerScalingLabel: TLabel;
    IntegerScalingComboBox: TComboBox;
    ImageAdjustmentsCheckBox: TCheckBox;
    RecordShaderCheckBox: TCheckBox;
    ImageAdjustmentsGroupBox: TGroupBox;
    BrightnessLabel: TLabel;
    BrightnessEdit: TSpinEdit;
    ContrastLabel: TLabel;
    ContrastEdit: TSpinEdit;
    SaturationLabel: TLabel;
    SaturationEdit: TSpinEdit;
    ColorTemperatureLabel: TLabel;
    ColorTemperatureComboBox: TComboBox;
    CompositeComboBox: TComboBox;
    CompositeLabel: TLabel;
    CompositeEraLabel: TLabel;
    CompositeEraComboBox: TComboBox;
    MonochromeLabel: TLabel;
    MonochromeComboBox: TComboBox;
    MonitorEffectsLabel: TLabel;
    MonitorEffectsComboBox: TComboBox;
    CrtCurvatureLabel: TLabel;
    CrtCurvatureEdit: TSpinEdit;
    CrtGlowLabel: TLabel;
    CrtGlowEdit: TSpinEdit;
    procedure ImageAdjustmentsCheckBoxClick(Sender: TObject);
  private
    FTempGame: TGame;
    FDeinterlacingConfOpt: String;
    FDeditheringConfOpt: String;
    FCrtColorProfileConfOpt: String;
    FColorSpaceConfOpt: String;
    FIntegerScalingConfOpt: String;
    FColorTemperatureConfOpt: String;
    FCompositeEraConfOpt: String;
    FCompositeGeardoxConfOpt: String;
    FMonochromeConfOpt: String;
    FMonitorEffectsConfOpt: String;
    FLoadedDeinterlacing: String;
    FLoadedDedithering: String;
    FLoadedCrtColorProfile: String;
    FLoadedColorSpace: String;
    FLoadedIntegerScaling: String;
    FLoadedColorTemperature: String;
    FLoadedVideoComposite: String;
    FLoadedCompositeEra: String;
    FLoadedMonochrome: String;
    FLoadedMonitorEffects: String;
    function GetSelectedDosBoxKind: TDOSBoxKind;
    function IsNewStaging: Boolean;
    procedure ApplyKindEnable;
    procedure ApplyAdjustEnable;
    procedure ShowFrame(Sender: TObject);
    procedure Invalidate(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    procedure InitGUI(var InitData: TModernProfileEditorInitData);
    procedure SetGame(const Game: TGame; const LoadFromTemplate: Boolean);
    procedure GetGame(const Game: TGame);
  end;

implementation

uses
  Math, VistaToolsUnit, LanguageSetupUnit, CommonHelpers, HelpConsts;

{$R *.dfm}

constructor TModernProfileEditorImageQualityFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTempGame := nil;
  if AOwner is TModernProfileEditorForm then
    FTempGame := TModernProfileEditorForm(AOwner).TempGame;
end;

function TModernProfileEditorImageQualityFrame.GetSelectedDosBoxKind: TDOSBoxKind;
begin
  if (FTempGame = nil) and (Owner is TModernProfileEditorForm) then
    FTempGame := TModernProfileEditorForm(Owner).TempGame;
  if FTempGame <> nil then
    Result := FTempGame.DosBoxKind
  else
    Result := dbkUnknown;
end;

function TModernProfileEditorImageQualityFrame.IsNewStaging: Boolean;
begin
  Result := (GetSelectedDosBoxKind = dbkStaging) and (FTempGame <> nil) and (not FTempGame.IsOldStaging);
end;

procedure SetSpinEnabled(Edit: TSpinEdit; const En: Boolean);
begin
  Edit.Enabled := En;
  if En then
    Edit.Color := clWindow
  else
    Edit.Color := clBtnFace;
end;

procedure TModernProfileEditorImageQualityFrame.ApplyAdjustEnable;
var
  OnAdj: Boolean;
begin
  OnAdj := IsNewStaging and ImageAdjustmentsCheckBox.Checked;
  BrightnessLabel.Enabled := OnAdj;
  SetSpinEnabled(BrightnessEdit, OnAdj);
  ContrastLabel.Enabled := OnAdj;
  SetSpinEnabled(ContrastEdit, OnAdj);
  SaturationLabel.Enabled := OnAdj;
  SetSpinEnabled(SaturationEdit, OnAdj);
  ColorTemperatureLabel.Enabled := OnAdj;
  ColorTemperatureComboBox.Enabled := OnAdj;
  if not OnAdj then
    SetComboNoSelect(ColorTemperatureComboBox)
  else
    ReloadComboFromConfOpt(ColorTemperatureComboBox, FColorTemperatureConfOpt, True, FLoadedColorTemperature);
end;

procedure TModernProfileEditorImageQualityFrame.ApplyKindEnable;
var
  OnNew, OnRust, AllowComposite: Boolean;
begin
  OnNew := IsNewStaging;
  OnRust := GetSelectedDosBoxKind = dbkRust;
  AllowComposite := GetSelectedDosBoxKind in [dbkX, dbkRust, dbkGeardox];
  DeinterlacingLabel.Enabled := OnNew;
  DeinterlacingComboBox.Enabled := OnNew;
  DeditheringLabel.Enabled := OnNew;
  DeditheringComboBox.Enabled := OnNew;
  CrtColorProfileLabel.Enabled := OnNew;
  CrtColorProfileComboBox.Enabled := OnNew;
  ColorSpaceLabel.Enabled := OnNew;
  ColorSpaceComboBox.Enabled := OnNew;
  IntegerScalingLabel.Enabled := OnNew;
  IntegerScalingComboBox.Enabled := OnNew;
  ImageAdjustmentsCheckBox.Enabled := OnNew;
  RecordShaderCheckBox.Enabled := OnRust;
  CompositeLabel.Enabled := AllowComposite;
  CompositeComboBox.Enabled := AllowComposite;
  CompositeEraLabel.Enabled := OnRust;
  CompositeEraComboBox.Enabled := OnRust;
  MonochromeLabel.Enabled := OnRust;
  MonochromeComboBox.Enabled := OnRust;
  MonitorEffectsLabel.Enabled := OnRust;
  MonitorEffectsComboBox.Enabled := OnRust;
  CrtCurvatureLabel.Enabled := OnRust;
  SetSpinEnabled(CrtCurvatureEdit, OnRust);
  CrtGlowLabel.Enabled := OnRust;
  SetSpinEnabled(CrtGlowEdit, OnRust);
  if not OnNew then begin
    SetComboNoSelect(DeinterlacingComboBox);
    SetComboNoSelect(DeditheringComboBox);
    SetComboNoSelect(CrtColorProfileComboBox);
    SetComboNoSelect(ColorSpaceComboBox);
    SetComboNoSelect(IntegerScalingComboBox);
    SetComboNoSelect(ColorTemperatureComboBox);
  end else begin
    ReloadComboFromConfOpt(DeinterlacingComboBox, FDeinterlacingConfOpt, True, FLoadedDeinterlacing);
    ReloadComboFromConfOpt(DeditheringComboBox, FDeditheringConfOpt, True, FLoadedDedithering);
    ReloadComboFromConfOpt(CrtColorProfileComboBox, FCrtColorProfileConfOpt, True, FLoadedCrtColorProfile);
    ReloadComboFromConfOpt(ColorSpaceComboBox, FColorSpaceConfOpt, True, FLoadedColorSpace);
    ReloadComboFromConfOpt(IntegerScalingComboBox, FIntegerScalingConfOpt, True, FLoadedIntegerScaling);
  end;
  if not AllowComposite then
    SetComboNoSelect(CompositeComboBox)
  else if GetSelectedDosBoxKind = dbkGeardox then
    ReloadComboFromConfOpt(CompositeComboBox, FCompositeGeardoxConfOpt, True, FLoadedVideoComposite)
  else
    ReloadComboFromConfOpt(CompositeComboBox, 'default,auto,on,off', True, FLoadedVideoComposite);
  if not OnRust then begin
    SetComboNoSelect(CompositeEraComboBox);
    SetComboNoSelect(MonochromeComboBox);
    SetComboNoSelect(MonitorEffectsComboBox);
  end else begin
    ReloadComboFromConfOpt(CompositeEraComboBox, FCompositeEraConfOpt, True, FLoadedCompositeEra);
    ReloadComboFromConfOpt(MonochromeComboBox, FMonochromeConfOpt, True, FLoadedMonochrome);
    ReloadComboFromConfOpt(MonitorEffectsComboBox, FMonitorEffectsConfOpt, True, FLoadedMonitorEffects);
  end;
  ApplyAdjustEnable;
end;

procedure TModernProfileEditorImageQualityFrame.ImageAdjustmentsCheckBoxClick(Sender: TObject);
begin
  ApplyAdjustEnable;
end;

procedure TModernProfileEditorImageQualityFrame.ShowFrame(Sender: TObject);
begin
  ApplyKindEnable;
end;

procedure TModernProfileEditorImageQualityFrame.Invalidate(Sender: TObject);
begin
  ApplyKindEnable;
end;

procedure TModernProfileEditorImageQualityFrame.InitGUI(var InitData: TModernProfileEditorInitData);
begin
  NoFlicker(DeinterlacingComboBox);
  NoFlicker(DeditheringComboBox);
  NoFlicker(CrtColorProfileComboBox);
  NoFlicker(ColorSpaceComboBox);
  NoFlicker(IntegerScalingComboBox);
  NoFlicker(ImageAdjustmentsCheckBox);
  NoFlicker(RecordShaderCheckBox);
  NoFlicker(ColorTemperatureComboBox);
  NoFlicker(CompositeComboBox);
  NoFlicker(CompositeEraComboBox);
  NoFlicker(MonochromeComboBox);
  NoFlicker(MonitorEffectsComboBox);
  NoFlicker(CrtCurvatureEdit);
  NoFlicker(CrtGlowEdit);

  FDeinterlacingConfOpt := InitData.GameDB.ConfOpt.DeinterlacingStaging;
  FDeditheringConfOpt := InitData.GameDB.ConfOpt.DeditheringStaging;
  FCrtColorProfileConfOpt := InitData.GameDB.ConfOpt.CrtColorProfileStaging;
  FColorSpaceConfOpt := InitData.GameDB.ConfOpt.ColorSpaceStaging;
  FIntegerScalingConfOpt := InitData.GameDB.ConfOpt.IntegerScalingStaging;
  FColorTemperatureConfOpt := InitData.GameDB.ConfOpt.ColorTemperatureStaging;
  FCompositeEraConfOpt := InitData.GameDB.ConfOpt.CompositeEraRust;
  FCompositeGeardoxConfOpt := InitData.GameDB.ConfOpt.CompositeGeardox;
  FMonochromeConfOpt := InitData.GameDB.ConfOpt.MonochromeRust;
  FMonitorEffectsConfOpt := InitData.GameDB.ConfOpt.MonitorEffectsRust;

  DeinterlacingLabel.Caption := LanguageSetup.ProfileEditorImageQualityDeinterlacing;
  DeditheringLabel.Caption := LanguageSetup.ProfileEditorImageQualityDedithering;
  CrtColorProfileLabel.Caption := LanguageSetup.ProfileEditorImageQualityCrtColorProfile;
  ColorSpaceLabel.Caption := LanguageSetup.ProfileEditorImageQualityColorSpace;
  IntegerScalingLabel.Caption := LanguageSetup.ProfileEditorImageQualityIntegerScaling;
  ImageAdjustmentsCheckBox.Caption := LanguageSetup.ProfileEditorImageQualityImageAdjustments;
  RecordShaderCheckBox.Caption := LanguageSetup.ProfileEditorImageQualityRecordShader;
  ImageAdjustmentsGroupBox.Caption := '';
  BrightnessLabel.Caption := LanguageSetup.ProfileEditorImageQualityBrightness;
  ContrastLabel.Caption := LanguageSetup.ProfileEditorImageQualityContrast;
  SaturationLabel.Caption := LanguageSetup.ProfileEditorImageQualitySaturation;
  ColorTemperatureLabel.Caption := LanguageSetup.ProfileEditorImageQualityColorTemperature;
  CompositeLabel.Caption := LanguageSetup.ProfileEditorImageQualityComposite;
  CompositeEraLabel.Caption := LanguageSetup.ProfileEditorImageQualityCompositeEra;
  MonochromeLabel.Caption := LanguageSetup.ProfileEditorImageQualityMonochrome;
  MonitorEffectsLabel.Caption := LanguageSetup.ProfileEditorImageQualityMonitorEffects;
  CrtCurvatureLabel.Caption := LanguageSetup.ProfileEditorImageQualityCrtCurvature;
  CrtGlowLabel.Caption := LanguageSetup.ProfileEditorImageQualityCrtGlow;

  RebuildComboFromConfOpt(DeinterlacingComboBox, FDeinterlacingConfOpt, '');
  RebuildComboFromConfOpt(DeditheringComboBox, FDeditheringConfOpt, '');
  RebuildComboFromConfOpt(CrtColorProfileComboBox, FCrtColorProfileConfOpt, '');
  RebuildComboFromConfOpt(ColorSpaceComboBox, FColorSpaceConfOpt, '');
  RebuildComboFromConfOpt(IntegerScalingComboBox, FIntegerScalingConfOpt, '');
  RebuildComboFromConfOpt(ColorTemperatureComboBox, FColorTemperatureConfOpt, '');
  RebuildComboFromConfOpt(CompositeEraComboBox, FCompositeEraConfOpt, '');
  RebuildComboFromConfOpt(MonochromeComboBox, FMonochromeConfOpt, '');
  RebuildComboFromConfOpt(MonitorEffectsComboBox, FMonitorEffectsConfOpt, '');
  CompositeComboBox.Items.Clear;
  CompositeComboBox.Items.Add('default');
  CompositeComboBox.Items.Add('auto');
  CompositeComboBox.Items.Add('on');
  CompositeComboBox.Items.Add('off');

  InitData.OnShowFrame := ShowFrame;
  InitData.OnInvalidate := Invalidate;
  HelpContext := ID_ProfileEditImageQuality;
end;

procedure TModernProfileEditorImageQualityFrame.SetGame(const Game: TGame; const LoadFromTemplate: Boolean);
var
  I: Integer;
begin
  FLoadedDeinterlacing := Trim(Game.Deinterlacing);
  FLoadedDedithering := Trim(Game.Dedithering);
  FLoadedCrtColorProfile := Trim(Game.CrtColorProfile);
  FLoadedColorSpace := Trim(Game.ColorSpace);
  FLoadedIntegerScaling := Trim(Game.IntegerScaling);
  FLoadedColorTemperature := Trim(Game.ImageColorTemperature);
  FLoadedVideoComposite := Trim(Game.VideoComposite);
  FLoadedCompositeEra := Trim(Game.CompositeEra);
  FLoadedMonochrome := Trim(Game.Monochrome);
  FLoadedMonitorEffects := Trim(Game.MonitorEffects);
  ReloadComboFromConfOpt(DeinterlacingComboBox, FDeinterlacingConfOpt, False, FLoadedDeinterlacing);
  ReloadComboFromConfOpt(DeditheringComboBox, FDeditheringConfOpt, False, FLoadedDedithering);
  ReloadComboFromConfOpt(CrtColorProfileComboBox, FCrtColorProfileConfOpt, False, FLoadedCrtColorProfile);
  ReloadComboFromConfOpt(ColorSpaceComboBox, FColorSpaceConfOpt, False, FLoadedColorSpace);
  ReloadComboFromConfOpt(IntegerScalingComboBox, FIntegerScalingConfOpt, False, FLoadedIntegerScaling);
  ImageAdjustmentsCheckBox.Checked := Game.ImageAdjustments;
  RecordShaderCheckBox.Checked := Game.RecordShader;
  BrightnessEdit.Value := Min(100, Max(0, Game.ImageBrightness));
  ContrastEdit.Value := Min(100, Max(0, Game.ImageContrast));
  SaturationEdit.Value := Min(50, Max(-50, Game.ImageSaturation));
  ReloadComboFromConfOpt(ColorTemperatureComboBox, FColorTemperatureConfOpt, False, FLoadedColorTemperature);
  if Game.IsGeardox then
    ReloadComboFromConfOpt(CompositeComboBox, FCompositeGeardoxConfOpt, False, FLoadedVideoComposite)
  else
    ReloadComboFromConfOpt(CompositeComboBox, 'default,auto,on,off', False, FLoadedVideoComposite);
  ReloadComboFromConfOpt(CompositeEraComboBox, FCompositeEraConfOpt, False, FLoadedCompositeEra);
  ReloadComboFromConfOpt(MonochromeComboBox, FMonochromeConfOpt, False, FLoadedMonochrome);
  ReloadComboFromConfOpt(MonitorEffectsComboBox, FMonitorEffectsConfOpt, False, FLoadedMonitorEffects);
  if TryStrToInt(Trim(Game.CrtCurvature), I) and (I >= CrtCurvatureEdit.MinValue) and (I <= CrtCurvatureEdit.MaxValue) then
    CrtCurvatureEdit.Value := I
  else
    CrtCurvatureEdit.Text := '';
  if TryStrToInt(Trim(Game.CrtGlow), I) and (I >= CrtGlowEdit.MinValue) and (I <= CrtGlowEdit.MaxValue) then
    CrtGlowEdit.Value := I
  else
    CrtGlowEdit.Text := '';
  ApplyKindEnable;
end;

procedure TModernProfileEditorImageQualityFrame.GetGame(const Game: TGame);
var
  I: Integer;
begin
  if DeinterlacingComboBox.ItemIndex >= 0 then
    Game.Deinterlacing := Trim(DeinterlacingComboBox.Text);
  if DeditheringComboBox.ItemIndex >= 0 then
    Game.Dedithering := Trim(DeditheringComboBox.Text);
  if CrtColorProfileComboBox.ItemIndex >= 0 then
    Game.CrtColorProfile := Trim(CrtColorProfileComboBox.Text);
  if ColorSpaceComboBox.ItemIndex >= 0 then
    Game.ColorSpace := Trim(ColorSpaceComboBox.Text);
  if IntegerScalingComboBox.ItemIndex >= 0 then
    Game.IntegerScaling := Trim(IntegerScalingComboBox.Text);
  Game.ImageAdjustments := ImageAdjustmentsCheckBox.Checked;
  Game.ImageBrightness := Min(100, Max(0, BrightnessEdit.Value));
  Game.ImageContrast := Min(100, Max(0, ContrastEdit.Value));
  Game.ImageSaturation := Min(50, Max(-50, SaturationEdit.Value));
  if ColorTemperatureComboBox.ItemIndex >= 0 then
    Game.ImageColorTemperature := Trim(ColorTemperatureComboBox.Text);
  if (GetSelectedDosBoxKind in [dbkX, dbkRust, dbkGeardox]) and (CompositeComboBox.ItemIndex >= 0) then
    Game.VideoComposite := Trim(CompositeComboBox.Text);
  if GetSelectedDosBoxKind = dbkRust then begin
    if CompositeEraComboBox.ItemIndex >= 0 then
      Game.CompositeEra := Trim(CompositeEraComboBox.Text);
    if MonochromeComboBox.ItemIndex >= 0 then
      Game.Monochrome := Trim(MonochromeComboBox.Text);
    if MonitorEffectsComboBox.ItemIndex >= 0 then
      Game.MonitorEffects := Trim(MonitorEffectsComboBox.Text);
    Game.RecordShader := RecordShaderCheckBox.Checked;
  end;
  if CrtCurvatureEdit.Enabled and TryStrToInt(Trim(CrtCurvatureEdit.Text), I) and (I >= CrtCurvatureEdit.MinValue) and (I <= CrtCurvatureEdit.MaxValue) then
    Game.CrtCurvature := IntToStr(I);
  if CrtGlowEdit.Enabled and TryStrToInt(Trim(CrtGlowEdit.Text), I) and (I >= CrtGlowEdit.MinValue) and (I <= CrtGlowEdit.MaxValue) then
    Game.CrtGlow := IntToStr(I);
end;

end.
