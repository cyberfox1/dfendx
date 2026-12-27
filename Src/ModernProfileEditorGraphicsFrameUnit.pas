unit ModernProfileEditorGraphicsFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Spin, ExtCtrls, GameDBUnit, ModernProfileEditorFormUnit,
  PrgConsts, DOSBoxShadersHelpers;

type
  TModernProfileEditorGraphicsFrame = class(TFrame, IModernProfileEditorFrame)
    WindowResolutionLabel: TLabel;
    WindowResolutionComboBox: TComboBox;
    FullscreenResolutionLabel: TLabel;
    FullscreenResolutionComboBox: TComboBox;
    WindowViewportLabel: TLabel;
    WindowViewportComboBox: TComboBox;
    WindowViewportParam1Label: TLabel;
    WindowViewportParam2Label: TLabel;
    WindowViewportParam1Edit: TEdit;
    WindowViewportParam2Edit: TEdit;
    StartFullscreenCheckBox: TCheckBox;
    DoublebufferingCheckBox: TCheckBox;
    KeepAspectRatioCheckBox: TCheckBox;
    TextModeLinesRadioGroup: TRadioGroup;
    VGASettingsGroupBox: TGroupBox;
    VGAChipsetLabel: TLabel;
    VGAChipsetComboBox: TComboBox;
    VideoRamLabel: TLabel;
    VideoRamComboBox: TComboBox;
    VGASettingsLabel: TLabel;
    FullscreenInfoLabel: TLabel;
    VSyncComboBox: TComboBox;
    VSyncLabel: TLabel;
    rgScreenInactive: TRadioGroup;
    GroupBox1: TGroupBox;
    RenderLabel: TLabel;
    VideoCardLabel: TLabel;
    RenderComboBox: TComboBox;
    VideoCardComboBox: TComboBox;
    ScaleComboBox: TComboBox;
    ScaleLabel: TLabel;
    FrameSkipLabel: TLabel;
    FrameSkipEdit: TSpinEdit;
    PixelShaderLabel: TLabel;
    ShaderPresetLabel: TLabel;
    PixelShaderComboBox: TComboBox;
    ShaderPresetComboBox: TComboBox;
    cbPresMode: TComboBox;
    cbHostRate: TComboBox;
    lblPresMode: TLabel;
    lblHostRate: TLabel;
    procedure PixelShaderComboBoxChange(Sender: TObject);
    procedure PixelShaderComboBoxKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ShaderPresetComboBoxChange(Sender: TObject);
    procedure ShaderPresetComboBoxKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure WindowViewportComboBoxChange(Sender: TObject);
  private
    { Private-Deklarationen }
    FGame : TGame;
    FTempGame : TGame;
    { DOSBox install key last used for shader UI (CustomDOSBoxDir / live pointer). }
    FShaderInstallKey : String;
    FScaleConfOpt : String;
    FScalePureConfOpt : String;
    FScaleRustConfOpt : String;
    FScaleGeardoxConfOpt : String;
    FResolutionWindowConfOpt : String;
    FResolutionWindowRustConfOpt : String;
    FResolutionWindowGeardoxConfOpt : String;
    FWindowViewportStagingConfOpt : String;
    FWindowViewportMode : String;
    FShaderPureConfOpt : String;
    FShaderRustConfOpt : String;
    FUpscalerRustConfOpt : String;
    FVideoConfOpt : String;
    FVideoRustConfOpt, FVideoGeardoxConfOpt : String;
    FRenderConfOpt : String;
    FRenderStagingConfOpt : String;
    FRenderXConfOpt : String;
    FVSyncStagingConfOpt : String;
    FVSyncStagingOldConfOpt : String;
    FVSyncXConfOpt : String;
    FVSyncPureConfOpt : String;
    FPresentationModeStagingConfOpt : String;
    FDosRateStagingConfOpt : String;
    FPresentationModeRustConfOpt : String;
    FDosRateRustConfOpt : String;
    FAllPixelShaders : TStringList;
    FAllPresets : TStringList;
    FBackendMaps : TDOSBoxShaderBackendMaps; { owns OpenGL + Direct3D maps }
    FShaderMap : TStringList; { active backend map; not owned (points into FBackendMaps) }
    FFilteringPixelShaders : Boolean;
    FFilteringPresets : Boolean;
    Function GetDOSBoxDir : String;
    Function GetSelectedDosBoxKind : TDOSBoxKind;
    { True when Render is a backend that can use shaders (opengl/openglnb or direct3d). }
    Function RenderSupportsShaders : Boolean;
    Function ActiveShaderMap : TStringList;
    Procedure FreeBackendMaps;
    Procedure ReloadPixelShaderList;
    Procedure DiscoverAndApplyShaders;
    Procedure ApplyConfOptShaders(const ConfOptList : String);
    Procedure SelectComboValue(const Combo: TComboBox; const Value: String);
    Function GetScaleIndexForValue(const Value: String): Integer;
    Procedure FillShaderListFromActiveMap;
    Procedure ApplyShaderControlsEnabled;
    Procedure ApplyPixelShaderFilter;
    Procedure ApplyShaderPresetFilter;
    Procedure RefreshPresetComboForCurrentShader(const ApplyLastPreset : Boolean);
    { Staging/X only: fill combo values and visibility for current install kind. }
    Procedure ApplyVSyncControls;
    { Staging only: mute/pause when inactive. }
    Procedure ApplyInactiveControls;
    Procedure ApplyScalerControls;
    Procedure ApplyGeardoxWindowScaleEnabled;
    Procedure ScaleComboBoxChange(Sender : TObject);
    Procedure CheckValue(Sender : TObject; var OK : Boolean);
    Procedure ApplyFrameSkipControls;
    { Fill render combo from ConfOpt for current kind, then select PreferredValue. }
    Procedure ApplyRenderList(const PreferredValue : String = '');
    { X only: PC-98 / DOS/V / Olivetti / 3270PC entries; PreferredValue re-selected after list update. }
    Procedure ApplyXMachineTypesToVideoList(const PreferredValue : String = '');
    Function MapKeyToDisplay(const Key : String) : String;
    Function DisplayToMapKey(const Display : String) : String;
    Function NormalizeShaderDisplay(const S : String) : String;
    Function ShaderMapIndexOfDisplay(const Display : String) : Integer;
    Procedure ShowFrame(Sender : TObject);
    Procedure Invalidate(Sender : TObject);
    Procedure ClearDisabledControls;
    Procedure RenderComboBoxChange(Sender : TObject);
    Procedure SaveCurrentWindowViewportInputs;
    Procedure UpdateWindowViewportInputs;
  public
    { Public-Deklarationen }
    Constructor Create(AOwner : TComponent); override;
    Destructor Destroy; override;
    Procedure InitGUI(var InitData : TModernProfileEditorInitData);
    Procedure SetGame(const Game : TGame; const LoadFromTemplate : Boolean);
    Procedure GetGame(const Game : TGame);
  end;

implementation

uses Math, VistaToolsUnit, LanguageSetupUnit, CommonHelpers, CommonTools, PrgSetupUnit,
     HelpConsts, GameDBToolsUnit, GameDBToolsHelpers, GameDBHelpers, DOSBoxUnitHelpers,
     ModernProfileEditorFormHelpers;

{$R *.dfm}

{ TModernProfileEditorGraphicsFrame }

constructor TModernProfileEditorGraphicsFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTempGame:=TModernProfileEditorForm(AOwner).TempGame;
  FAllPixelShaders:=TStringList.Create;
  FAllPresets:=TStringList.Create;
  FBackendMaps.OpenGL:=nil;
  FBackendMaps.Direct3D:=nil;
  FShaderMap:=nil;
  FFilteringPixelShaders:=False;
  FFilteringPresets:=False;
end;

destructor TModernProfileEditorGraphicsFrame.Destroy;
begin
  FreeBackendMaps;
  FreeAndNil(FAllPixelShaders);
  FreeAndNil(FAllPresets);
  inherited Destroy;
end;

procedure TModernProfileEditorGraphicsFrame.FreeBackendMaps;
begin
  FShaderMap:=nil;
  FreeShaderBackendMaps(FBackendMaps);
end;

function TModernProfileEditorGraphicsFrame.RenderSupportsShaders: Boolean;
Var S : String;
begin
  { Matches GetDOSBoxShaders backends: "opengl" (openglnb counts as opengl) and "direct3d". }
  S:=Trim(ExtUpperCase(RenderComboBox.Text));
  Result:=(S='OPENGL') or (S='OPENGLNB') or (S='DIRECT3D');
end;

function TModernProfileEditorGraphicsFrame.ActiveShaderMap: TStringList;
begin
  { Combo text is the conf output value (e.g. opengl, openglnb, direct3d). }
  if (not RenderSupportsShaders) and not (GetSelectedDosBoxKind in [dbkPure,dbkRust,dbkGeardox]) then
    Result:=nil
  else if SameText(Trim(RenderComboBox.Text),'direct3d') then
    Result:=FBackendMaps.Direct3D
  else
    Result:=FBackendMaps.OpenGL;
end;

procedure TModernProfileEditorGraphicsFrame.ApplyShaderControlsEnabled;
begin
  if (not RenderSupportsShaders) and not (GetSelectedDosBoxKind in [dbkPure,dbkRust,dbkGeardox]) then begin
    PixelShaderComboBox.Enabled:=False;
    ShaderPresetComboBox.Enabled:=False;
  end else begin
    PixelShaderComboBox.Enabled:=FAllPixelShaders.Count>0;
    { Preset enable left to RefreshPresetComboForCurrentShader. }
  end;
  ClearDisabledControls;
end;

function TModernProfileEditorGraphicsFrame.MapKeyToDisplay(const Key : String) : String;
begin
  Result:=StringReplace(Key,PathDelim,'/',[rfReplaceAll]);
end;

function TModernProfileEditorGraphicsFrame.DisplayToMapKey(const Display : String) : String;
begin
  Result:=StringReplace(Trim(Display),'/',PathDelim,[rfReplaceAll]);
end;

function TModernProfileEditorGraphicsFrame.NormalizeShaderDisplay(const S : String) : String;
begin
  Result:=MapKeyToDisplay(DisplayToMapKey(S));
end;

function TModernProfileEditorGraphicsFrame.ShaderMapIndexOfDisplay(const Display : String) : Integer;
begin
  if FShaderMap=nil then begin Result:=-1; Exit; end;
  Result:=FShaderMap.IndexOf(DisplayToMapKey(Display));
end;

procedure TModernProfileEditorGraphicsFrame.InitGUI(var InitData : TModernProfileEditorInitData);
Var St : TStringList;
    I : Integer;
    S : String;
begin
  InitData.OnShowFrame:=ShowFrame;
  InitData.OnInvalidate:=Invalidate;
  InitData.OnCheckValue:=CheckValue;

  NoFlicker(WindowResolutionComboBox);
  NoFlicker(FullscreenResolutionComboBox);
  NoFlicker(WindowViewportComboBox);
  NoFlicker(WindowViewportParam1Edit);
  NoFlicker(WindowViewportParam2Edit);
  NoFlicker(StartFullscreenCheckBox);
  NoFlicker(DoublebufferingCheckBox);
  NoFlicker(KeepAspectRatioCheckBox);
  NoFlicker(RenderComboBox);
  NoFlicker(VideoCardComboBox);
  NoFlicker(PixelShaderComboBox);
  NoFlicker(ShaderPresetComboBox);
  NoFlicker(VSyncComboBox);
  NoFlicker(cbPresMode);
  NoFlicker(cbHostRate);
  NoFlicker(rgScreenInactive);
  NoFlicker(VGASettingsGroupBox);
  NoFlicker(VGAChipsetComboBox);
  NoFlicker(VideoRamComboBox);
  NoFlicker(ScaleComboBox);
  NoFlicker(FrameSkipEdit);
  NoFlicker(TextModeLinesRadioGroup);

  WindowResolutionLabel.Caption:=LanguageSetup.GameWindowResolution;
  FullscreenResolutionLabel.Caption:=LanguageSetup.GameFullscreenResolution;
  WindowViewportLabel.Caption:=LanguageSetup.GameWindowViewport;
  FResolutionWindowConfOpt:=InitData.GameDB.ConfOpt.ResolutionWindow;
  FResolutionWindowRustConfOpt:=InitData.GameDB.ConfOpt.ResolutionWindowRust;
  FResolutionWindowGeardoxConfOpt:=InitData.GameDB.ConfOpt.ResolutionWindowGeardox;
  FWindowViewportStagingConfOpt:=InitData.GameDB.ConfOpt.WindowViewportStaging;
  RebuildComboFromConfOpt(WindowResolutionComboBox,FResolutionWindowConfOpt,'');
  RebuildComboFromConfOpt(WindowViewportComboBox,FWindowViewportStagingConfOpt,'');
  St:=ValueToList(InitData.GameDB.ConfOpt.ResolutionFullscreen,';,');
  try FullscreenResolutionComboBox.Items.AddStrings(St); finally St.Free; end;
  StartFullscreenCheckBox.Caption:=LanguageSetup.GameStartFullscreen;
  FullscreenInfoLabel.Caption:='('+LanguageSetup.GameStartFullscreenInfo+')';
  DoublebufferingCheckBox.Caption:=LanguageSetup.GameUseDoublebuffering;
  KeepAspectRatioCheckBox.Caption:=LanguageSetup.GameAspectCorrection;
  GroupBox1.Caption:=LanguageSetup.GameRenderOptions;
  RenderLabel.Caption:=LanguageSetup.GameRender;
  FRenderConfOpt:=InitData.GameDB.ConfOpt.Render;
  FRenderStagingConfOpt:=InitData.GameDB.ConfOpt.RenderStaging;
  FRenderXConfOpt:=InitData.GameDB.ConfOpt.RenderX;
  FVSyncStagingConfOpt:=InitData.GameDB.ConfOpt.VSyncStaging;
  FVSyncStagingOldConfOpt:=InitData.GameDB.ConfOpt.VSyncStagingOld;
  FVSyncXConfOpt:=InitData.GameDB.ConfOpt.VSyncX;
  FVSyncPureConfOpt:=InitData.GameDB.ConfOpt.VSyncPure;
  FPresentationModeStagingConfOpt:=InitData.GameDB.ConfOpt.PresentationModeStaging;
  FDosRateStagingConfOpt:=InitData.GameDB.ConfOpt.DosRateStaging;
  FPresentationModeRustConfOpt:=InitData.GameDB.ConfOpt.PresentationModeRust;
  FDosRateRustConfOpt:=InitData.GameDB.ConfOpt.DosRateRust;
  FScalePureConfOpt:=InitData.GameDB.ConfOpt.ScalePure;
  FScaleRustConfOpt:=InitData.GameDB.ConfOpt.ScaleRust;
  FScaleGeardoxConfOpt:=InitData.GameDB.ConfOpt.ScaleGeardox;
  FShaderPureConfOpt:=InitData.GameDB.ConfOpt.ShaderPure;
  FShaderRustConfOpt:=InitData.GameDB.ConfOpt.ShaderRust;
  FUpscalerRustConfOpt:=InitData.GameDB.ConfOpt.UpscalerRust;
  FVideoConfOpt:=InitData.GameDB.ConfOpt.Video;
  FVideoRustConfOpt:=InitData.GameDB.ConfOpt.VideoRust;
  FVideoGeardoxConfOpt:=InitData.GameDB.ConfOpt.VideoGeardox;
  RenderComboBox.OnChange:=RenderComboBoxChange;
  ScaleComboBox.OnChange:=ScaleComboBoxChange;
  VideoCardLabel.Caption:=LanguageSetup.GameVideoCard;
  St:=ValueToList(FVideoConfOpt,';,'); try VideoCardComboBox.Items.AddStrings(St); finally St.Free; end;
  VGASettingsGroupBox.Caption:=LanguageSetup.GameVGASettings;
  VGAChipsetLabel.Caption:=LanguageSetup.GameVGAChipset;
  VGAChipsetLabel.Enabled:=False;
  St:=ValueToList(InitData.GameDB.ConfOpt.VGAChipsets,';,'); try VGAChipsetComboBox.Items.AddStrings(St); finally St.Free; end;
  VGAChipsetComboBox.Enabled:=False;
  VGAChipsetComboBox.ItemIndex:=-1;
  VideoRamLabel.Caption:=LanguageSetup.GameVideoRam;
  St:=ValueToList(InitData.GameDB.ConfOpt.VGAVideoRAM,';,'); try VideoRamComboBox.Items.AddStrings(St); finally St.Free; end;
  VGASettingsLabel.Visible:=False;
  ScaleLabel.Caption:=LanguageSetup.GameScale;
  FScaleConfOpt:=InitData.GameDB.ConfOpt.Scale;
  St:=ValueToList(FScaleConfOpt,';,'); try ScaleComboBox.Items.AddStrings(St); finally St.Free; end;
  FrameSkipLabel.Caption:=LanguageSetup.GameFrameskip;
  TextModeLinesRadioGroup.Caption:=LanguageSetup.GameTextModeLines;
  PixelShaderLabel.Caption:=LanguageSetup.GamePixelShader;
  ShaderPresetLabel.Caption:=LanguageSetup.GameShaderPreset;
  VSyncLabel.Caption:=LanguageSetup.GameVSync;
  lblPresMode.Caption:=LanguageSetup.GamePresentationMode;
  lblHostRate.Caption:=LanguageSetup.GameHostRate;
  rgScreenInactive.Caption:=LanguageSetup.GameScreenInactive;
  rgScreenInactive.Items.BeginUpdate;
  try
    rgScreenInactive.Items.Clear;
    rgScreenInactive.Items.Add(LanguageSetup.GameScreenInactiveDoNothing);
    rgScreenInactive.Items.Add(LanguageSetup.GameScreenInactiveMute);
    rgScreenInactive.Items.Add(LanguageSetup.GameScreenInactivePause);
  finally
    rgScreenInactive.Items.EndUpdate;
  end;
  rgScreenInactive.ItemIndex:=0;
  PixelShaderComboBox.Style:=csDropDown;
  PixelShaderComboBox.AutoComplete:=False;
  PixelShaderComboBox.OnKeyDown:=PixelShaderComboBoxKeyDown;
  ShaderPresetComboBox.Style:=csDropDown;
  ShaderPresetComboBox.AutoComplete:=False;
  ShaderPresetComboBox.OnChange:=ShaderPresetComboBoxChange;
  ShaderPresetComboBox.OnKeyDown:=ShaderPresetComboBoxKeyDown;
  ShaderPresetComboBox.Enabled:=False;

  WindowResolutionComboBox.Hint:=FormatMultiLineHint(LanguageSetup.GameWindowResolutionInfo);
  WindowResolutionComboBox.ShowHint:=True;
  FullscreenResolutionComboBox.Hint:=FormatMultiLineHint(LanguageSetup.GameResolutionInfo);
  FullscreenResolutionComboBox.ShowHint:=True;
  AddDefaultValueHint(WindowViewportComboBox);
  AddDefaultValueHint(RenderComboBox);
  AddDefaultValueHint(VideoCardComboBox);
  AddDefaultValueHint(VGAChipsetComboBox);
  AddDefaultValueHint(VideoRamComboBox);
  AddDefaultValueHint(ScaleComboBox);

  HelpContext:=ID_ProfileEditGraphics;
end;

procedure TModernProfileEditorGraphicsFrame.PixelShaderComboBoxChange(Sender: TObject);
begin
  if FFilteringPixelShaders then Exit;
  { Blank or exact list id => selection (do not refilter — that clears the pick).
    Otherwise treat as type-filter and rebuild dropdown. Empty restores full list. }
  if (Trim(PixelShaderComboBox.Text)='') or (FAllPixelShaders.IndexOf(PixelShaderComboBox.Text)>=0) then begin
    if Trim(PixelShaderComboBox.Text)='' then
      ApplyPixelShaderFilter;
    RefreshPresetComboForCurrentShader(False);
  end else
    ApplyPixelShaderFilter;
end;

function PixelShaderIsAsciiFilterKey(Key: Word; Shift: TShiftState): Boolean;
{ True only for plain ASCII filter typing — not Backspace/Del/Ctrl+X etc. }
begin
  Result:=False;
  if (ssCtrl in Shift) or (ssAlt in Shift) then Exit;
  if Key in [VK_BACK, VK_DELETE, VK_CLEAR, VK_RETURN, VK_ESCAPE, VK_TAB,
             VK_UP, VK_DOWN, VK_LEFT, VK_RIGHT, VK_HOME, VK_END, VK_PRIOR, VK_NEXT,
             VK_SHIFT, VK_CONTROL, VK_MENU, VK_INSERT] then Exit;
  { Letters / digits (VK codes match ASCII for these) }
  if (Key>=Ord('A')) and (Key<=Ord('Z')) then begin Result:=True; Exit; end;
  if (Key>=Ord('0')) and (Key<=Ord('9')) then begin Result:=True; Exit; end;
  if (Key>=VK_NUMPAD0) and (Key<=VK_NUMPAD9) then begin Result:=True; Exit; end;
  { Hyphen / underscore / period / slash used in shader ids like crt/crt-hyllian }
  if Key in [VK_SPACE, VK_OEM_MINUS, VK_OEM_PERIOD, VK_SUBTRACT, VK_DECIMAL,
             VK_OEM_2, VK_DIVIDE] then
    Result:=True;
end;

procedure TModernProfileEditorGraphicsFrame.PixelShaderComboBoxKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  { Open list when typing filter chars. Filtering is OnChange only. }
  if FFilteringPixelShaders then Exit;
  if not PixelShaderIsAsciiFilterKey(Key,Shift) then Exit;
  if not PixelShaderComboBox.DroppedDown then
    PixelShaderComboBox.DroppedDown:=True;
end;

procedure TModernProfileEditorGraphicsFrame.ShaderPresetComboBoxChange(Sender: TObject);
begin
  if FFilteringPresets then Exit;
  if not ShaderPresetComboBox.Enabled then Exit;
  if (Trim(ShaderPresetComboBox.Text)='') or (FAllPresets.IndexOf(ShaderPresetComboBox.Text)>=0) then begin
    if Trim(ShaderPresetComboBox.Text)='' then
      ApplyShaderPresetFilter;
  end else
    ApplyShaderPresetFilter;
end;

procedure TModernProfileEditorGraphicsFrame.ShaderPresetComboBoxKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if FFilteringPresets or (not ShaderPresetComboBox.Enabled) then Exit;
  if not PixelShaderIsAsciiFilterKey(Key,Shift) then Exit;
  if not ShaderPresetComboBox.DroppedDown then
    ShaderPresetComboBox.DroppedDown:=True;
end;

function TModernProfileEditorGraphicsFrame.GetSelectedDosBoxKind: TDOSBoxKind;
begin
  Result:=FTempGame.DosBoxKind;
end;

procedure TModernProfileEditorGraphicsFrame.ApplyVSyncControls;
Var Kind: TDOSBoxKind;
    I: Integer;
    S, ListSrc: String;
    ShowV: Boolean;
    St: TStringList;
    OldChange: TNotifyEvent;
begin
  Kind:=GetSelectedDosBoxKind;
  ShowV:=Kind in [dbkStaging,dbkX,dbkPure];
  VSyncLabel.Visible:=ShowV;
  VSyncComboBox.Visible:=ShowV;
  VSyncComboBox.Enabled:=ShowV;
  if not ShowV then begin
    VSyncComboBox.Items.Clear;
    Exit;
  end;

  Case Kind of
    dbkStaging:
      if FTempGame.IsOldStaging then ListSrc:=FVSyncStagingOldConfOpt else ListSrc:=FVSyncStagingConfOpt;
    dbkX:
      ListSrc:=FVSyncXConfOpt;
    dbkPure:
      ListSrc:=FVSyncPureConfOpt;
    else
      ListSrc:='';
  end;

  S:='';
  if VSyncComboBox.ItemIndex>=0 then
    S:=Trim(VSyncComboBox.Items[VSyncComboBox.ItemIndex]);

  OldChange:=VSyncComboBox.OnChange;
  VSyncComboBox.OnChange:=nil;
  St:=ValueToList(ListSrc,';,');
  VSyncComboBox.Items.BeginUpdate;
  VSyncComboBox.Items.Clear;
  VSyncComboBox.Items.AddStrings(St);
  St.Free;
  VSyncComboBox.Items.EndUpdate;
  VSyncComboBox.ItemIndex:=-1;
  if S<>'' then
    for I:=0 to VSyncComboBox.Items.Count-1 do
      if SameText(VSyncComboBox.Items[I],S) then begin
        VSyncComboBox.ItemIndex:=I;
        break;
      end;
  VSyncComboBox.OnChange:=OldChange;
end;

procedure EnableRadioGroupItem(const RG: TRadioGroup; const Index: Integer; const AEnabled: Boolean);
Var I, J: Integer;
begin
  If (RG=nil) or (Index<0) or (Index>=RG.Items.Count) then Exit;
  J:=0;
  For I:=0 to RG.ControlCount-1 do
    If RG.Controls[I] is TRadioButton then begin
      If J=Index then begin
        RG.Controls[I].Enabled:=AEnabled;
        Exit;
      end;
      Inc(J);
    end;
end;

procedure TModernProfileEditorGraphicsFrame.ApplyInactiveControls;
Var Kind: TDOSBoxKind;
    Active: Boolean;
begin
  Kind:=GetSelectedDosBoxKind;
  { Staging/X: normal. Pure: visible but disabled. Classic/other: hidden. }
  Active:=Kind in [dbkStaging,dbkX];
  rgScreenInactive.Visible:=True;
  rgScreenInactive.Enabled:=Active;
  if not Active then begin
    rgScreenInactive.ItemIndex:=-1;
    rgScreenInactive.Font.Color:=clGrayText;
    Exit;
  end;
  rgScreenInactive.Font.Color:=clWindowText;
  { X has no mute-on-inactive; only do-nothing / pause via priority. }
  EnableRadioGroupItem(rgScreenInactive,Ord(simMute),Kind<>dbkX);
  If (Kind=dbkX) and (rgScreenInactive.ItemIndex=Ord(simMute)) then
    rgScreenInactive.ItemIndex:=Ord(simDoNothing);
end;

procedure TModernProfileEditorGraphicsFrame.ApplyScalerControls;
Var Kind: TDOSBoxKind;
    S, ListSrc: String;
    St: TStringList;
    I: Integer;
    OldChange: TNotifyEvent;
begin
  Kind:=GetSelectedDosBoxKind;
  If Kind=dbkStaging then begin
    ScaleComboBox.Items.Clear;
    ScaleComboBox.Items.Add(LanguageSetup.GameScaleNotValidForStaging);
    ScaleComboBox.ItemIndex:=0;
    ScaleComboBox.Enabled:=False;
    ScaleLabel.Enabled:=False;
    Exit;
  end;
  S:='';
  if ScaleComboBox.ItemIndex>=0 then
    S:=Trim(ScaleComboBox.Items[ScaleComboBox.ItemIndex]);
  case Kind of
    dbkPure: ListSrc:=FScalePureConfOpt;
    dbkRust: ListSrc:=FScaleRustConfOpt;
    dbkGeardox: ListSrc:=FScaleGeardoxConfOpt;
    else     ListSrc:=FScaleConfOpt;
  end;
  OldChange:=ScaleComboBox.OnChange;
  ScaleComboBox.OnChange:=nil;
  ScaleComboBox.Items.BeginUpdate;
  ScaleComboBox.Items.Clear;
  St:=ValueToList(ListSrc,';,');
  ScaleComboBox.Items.AddStrings(St);
  St.Free;
  ScaleComboBox.Items.EndUpdate;
  ScaleComboBox.ItemIndex:=-1;
  if S<>'' then
    for I:=0 to ScaleComboBox.Items.Count-1 do
      if SameText(Trim(ScaleComboBox.Items[I]),S) then begin
        ScaleComboBox.ItemIndex:=I;
        break;
      end;
  ScaleComboBox.OnChange:=OldChange;
  ScaleComboBox.Enabled:=True;
  ScaleLabel.Enabled:=True;
end;

procedure TModernProfileEditorGraphicsFrame.ApplyGeardoxWindowScaleEnabled;
Var S : String;
    UseWindowScale : Boolean;
begin
  If GetSelectedDosBoxKind<>dbkGeardox then Exit;
  UseWindowScale:=SameText(Trim(ScaleComboBox.Text),'window');
  WindowResolutionLabel.Enabled:=UseWindowScale;
  WindowResolutionComboBox.Enabled:=UseWindowScale;
  if UseWindowScale then begin
    S:='';
    if WindowResolutionComboBox.ItemIndex>=0 then
      S:=Trim(WindowResolutionComboBox.Text)
    else if Assigned(FGame) then
      S:=FGame.WindowResolution;
    ReloadComboFromConfOpt(WindowResolutionComboBox,FResolutionWindowGeardoxConfOpt,True,S);
  end else
    SetComboNoSelect(WindowResolutionComboBox);
end;

procedure TModernProfileEditorGraphicsFrame.ScaleComboBoxChange(Sender: TObject);
begin
  ApplyGeardoxWindowScaleEnabled;
end;

procedure TModernProfileEditorGraphicsFrame.CheckValue(Sender: TObject; var OK: Boolean);
begin
  OK:=True;
  if (GetSelectedDosBoxKind=dbkGeardox) and SameText(Trim(ScaleComboBox.Text),'window') and
     ((WindowResolutionComboBox.ItemIndex<0) or (Trim(WindowResolutionComboBox.Text)='')) then begin
    MessageDlg(Format(LanguageSetup.GameWindowResolutionScaleRequired,[LanguageSetup.GameWindowResolutionScale]),mtError,[mbOK],0);
    OK:=False;
  end;
end;

procedure TModernProfileEditorGraphicsFrame.ApplyFrameSkipControls;
Var DisableFrameSkip: Boolean;
begin
  DisableFrameSkip:=GetSelectedDosBoxKind in [dbkStaging,dbkRust];
  FrameSkipEdit.Enabled:=not DisableFrameSkip;
  FrameSkipLabel.Enabled:=not DisableFrameSkip;
end;

procedure TModernProfileEditorGraphicsFrame.ApplyRenderList(const PreferredValue : String = '');
Var St: TStringList;
    Kind: TDOSBoxKind;
    I: Integer;
    Want, ListSrc: String;
    OldChange: TNotifyEvent;
begin
  Kind:=GetSelectedDosBoxKind;
  if Kind=dbkRust then
    RenderLabel.Caption:=LanguageSetup.GameUpscaler
  else
    RenderLabel.Caption:=LanguageSetup.GameRender;
  if Kind in [dbkPure,dbkGeardox] then begin
    RenderComboBox.Items.Clear;
    RenderComboBox.ItemIndex:=-1;
    RenderComboBox.Enabled:=False;
    RenderLabel.Enabled:=False;
    Exit;
  end;
  RenderComboBox.Enabled:=True;
  RenderLabel.Enabled:=True;

  If Trim(PreferredValue)<>'' then Want:=Trim(PreferredValue)
  else Want:=Trim(RenderComboBox.Text);

  Case Kind of
    dbkStaging: ListSrc:=FRenderStagingConfOpt;
    dbkX:       ListSrc:=FRenderXConfOpt;
    dbkRust:    ListSrc:=FUpscalerRustConfOpt;
    else        ListSrc:=FRenderConfOpt;
  end;

  St:=ValueToList(ListSrc,';,');
  try
    { Load path only fills+selects. Do not fire OnChange (user change clears shaders). }
    OldChange:=RenderComboBox.OnChange;
    RenderComboBox.OnChange:=nil;
    try
      RenderComboBox.Items.BeginUpdate;
      try
        RenderComboBox.Items.Clear;
        RenderComboBox.Items.AddStrings(St);
      finally
        RenderComboBox.Items.EndUpdate;
      end;
      RenderComboBox.ItemIndex:=-1;
      For I:=0 to RenderComboBox.Items.Count-1 do
        If SameText(Trim(RenderComboBox.Items[I]),Want) then begin
          RenderComboBox.ItemIndex:=I;
          break;
        end;
    finally
      RenderComboBox.OnChange:=OldChange;
    end;
  finally
    St.Free;
  end;
end;

function VideoListHasMachineToken(const Items: TStrings; const Token: String): Boolean;
Var I: Integer;
    T: String;
begin
  Result:=False;
  for I:=0 to Items.Count-1 do begin
    T:=Trim(ExtUpperCase(Items[I]));
    If Pos('(',T)>0 then T:=Trim(Copy(T,1,Pos('(',T)-1));
    If T=ExtUpperCase(Token) then begin Result:=True; Exit; end;
  end;
end;

procedure RemoveVideoListMachineToken(Items: TStrings; const Token: String);
Var I: Integer;
    T: String;
begin
  for I:=Items.Count-1 downto 0 do begin
    T:=Trim(ExtUpperCase(Items[I]));
    If Pos('(',T)>0 then T:=Trim(Copy(T,1,Pos('(',T)-1));
    If T=ExtUpperCase(Token) then Items.Delete(I);
  end;
end;

procedure TModernProfileEditorGraphicsFrame.ApplyXMachineTypesToVideoList(const PreferredValue : String = '');
Var Kind: TDOSBoxKind;
    SelTok, Want, T, ListSrc: String;
    I, J: Integer;
    St: TStringList;
begin
  Kind:=GetSelectedDosBoxKind;
  If Trim(PreferredValue)<>'' then
    Want:=Trim(PreferredValue)
  else begin
    Want:=Trim(VideoCardComboBox.Text);
    If Pos('(',Want)>0 then Want:=Trim(Copy(Want,1,Pos('(',Want)-1));
  end;
  SelTok:=Trim(ExtUpperCase(Want));
  if Kind=dbkGeardox then ListSrc:=FVideoGeardoxConfOpt
  else if Kind=dbkRust then ListSrc:=FVideoRustConfOpt
  else ListSrc:=FVideoConfOpt;
  St:=ValueToList(ListSrc,';,');
  try
    VideoCardComboBox.Items.BeginUpdate;
    try
      VideoCardComboBox.Items.Clear;
      VideoCardComboBox.Items.AddStrings(St);
    finally
      VideoCardComboBox.Items.EndUpdate;
    end;
  finally
    St.Free;
  end;
  { X-only machine tokens (also in DefaultValuesVideo). Strip then re-append so
    order is always classic list, then PC98, DOS/V, olivetti, pc3270. }
  if not (Kind in [dbkRust,dbkGeardox]) then begin
    RemoveVideoListMachineToken(VideoCardComboBox.Items,'PC98');
    RemoveVideoListMachineToken(VideoCardComboBox.Items,'DOS/V');
    RemoveVideoListMachineToken(VideoCardComboBox.Items,'olivetti');
    RemoveVideoListMachineToken(VideoCardComboBox.Items,'pc3270');
  end;
  If Kind=dbkX then begin
    J:=VideoCardComboBox.Items.Count;
    For I:=0 to VideoCardComboBox.Items.Count-1 do begin
      T:=Trim(ExtUpperCase(VideoCardComboBox.Items[I]));
      If Pos('(',T)>0 then T:=Trim(Copy(T,1,Pos('(',T)-1));
      If T='PCJR' then begin J:=I+1; break; end;
    end;
    VideoCardComboBox.Items.Insert(J,'PC98'); Inc(J);
    VideoCardComboBox.Items.Insert(J,'DOS/V'); Inc(J);
    VideoCardComboBox.Items.Insert(J,'olivetti (Olivetti M24 / AT&T 6300)'); Inc(J);
    VideoCardComboBox.Items.Insert(J,'pc3270 (IBM 3270 PC)');
  end;
  { List first, then match profile / preferred token. }
  VideoCardComboBox.ItemIndex:=-1;
  For I:=0 to VideoCardComboBox.Items.Count-1 do begin
    T:=Trim(ExtUpperCase(VideoCardComboBox.Items[I]));
    If Pos('(',T)>0 then T:=Trim(Copy(T,1,Pos('(',T)-1));
    If T=SelTok then begin VideoCardComboBox.ItemIndex:=I; break; end;
  end;
  If (VideoCardComboBox.ItemIndex<0) and (VideoCardComboBox.Items.Count>0) then
    VideoCardComboBox.ItemIndex:=VideoCardComboBox.Items.Count-1;
end;

procedure TModernProfileEditorGraphicsFrame.FillShaderListFromActiveMap;
Var I: Integer;
begin
  FAllPixelShaders.Clear;
  FAllPresets.Clear;
  FShaderMap:=ActiveShaderMap;
  if FShaderMap=nil then Exit;
  for I:=0 to FShaderMap.Count-1 do
    FAllPixelShaders.Add(MapKeyToDisplay(FShaderMap[I]));
end;

procedure TModernProfileEditorGraphicsFrame.ReloadPixelShaderList;
Var Dir: String;
    Kind: TDOSBoxKind;
begin
  FreeBackendMaps;
  Dir:=GetDOSBoxDir;
  Kind:=GetSelectedDosBoxKind;
  FBackendMaps:=GetDOSBoxShaders(Dir,Kind,FTempGame.IsOldStaging);
  FillShaderListFromActiveMap;
end;

procedure TModernProfileEditorGraphicsFrame.DiscoverAndApplyShaders;
begin
  ReloadPixelShaderList;

  FFilteringPixelShaders:=True;
  try
    PixelShaderComboBox.Items.BeginUpdate;
    try
      PixelShaderComboBox.Items.Clear;
      if RenderSupportsShaders or (GetSelectedDosBoxKind=dbkGeardox) then
        PixelShaderComboBox.Items.AddStrings(FAllPixelShaders);
    finally
      PixelShaderComboBox.Items.EndUpdate;
    end;
    PixelShaderComboBox.ItemIndex:=-1;
    PixelShaderComboBox.Text:='';
    ApplyShaderControlsEnabled;
  finally
    FFilteringPixelShaders:=False;
  end;
end;

procedure TModernProfileEditorGraphicsFrame.ApplyConfOptShaders(const ConfOptList : String);
Var St: TStringList;
begin
  St:=ValueToList(ConfOptList,';,');
  FFilteringPixelShaders:=True;
  try
    FAllPixelShaders.Clear;
    FAllPixelShaders.AddStrings(St);
    PixelShaderComboBox.Items.BeginUpdate;
    try
      PixelShaderComboBox.Items.Clear;
      PixelShaderComboBox.Items.AddStrings(FAllPixelShaders);
    finally
      PixelShaderComboBox.Items.EndUpdate;
    end;
    ApplyShaderControlsEnabled;
  finally
    FFilteringPixelShaders:=False;
    St.Free;
  end;
end;

procedure TModernProfileEditorGraphicsFrame.SelectComboValue(const Combo: TComboBox; const Value: String);
Var I: Integer;
    S: String;
begin
  S:=Trim(Value);
  Combo.ItemIndex:=-1;
  Combo.Text:='';
  if S='' then Exit;
  for I:=0 to Combo.Items.Count-1 do
    if SameText(Trim(Combo.Items[I]),S) then begin
      Combo.ItemIndex:=I;
      Exit;
    end;
end;

function TModernProfileEditorGraphicsFrame.GetScaleIndexForValue(const Value: String): Integer;
Var I: Integer;
    S, Needle: String;
begin
  Result:=-1;
  S:=Trim(Value);
  if S='' then
    Exit;

  if GetSelectedDosBoxKind in [dbkStandard,dbkX] then begin
    Needle:='('+S+')';
    for I:=0 to ScaleComboBox.Items.Count-1 do
      if Pos(ExtUpperCase(Needle),ExtUpperCase(ScaleComboBox.Items[I]))>0 then begin
        Result:=I;
        Exit;
      end;
  end else begin
    for I:=0 to ScaleComboBox.Items.Count-1 do
      if SameText(Trim(ScaleComboBox.Items[I]),S) then begin
        Result:=I;
        Exit;
      end;
  end;
end;

procedure TModernProfileEditorGraphicsFrame.RenderComboBoxChange(Sender: TObject);
Var S: String;
    MatchedShader: Boolean;
begin
  if GetSelectedDosBoxKind=dbkRust then Exit;
  { Output backend changed → rebuild list from the matching map; try profile match. }
  FillShaderListFromActiveMap;

  MatchedShader:=False;
  FFilteringPixelShaders:=True;
  try
    PixelShaderComboBox.Items.BeginUpdate;
    try
      PixelShaderComboBox.Items.Clear;
      if RenderSupportsShaders or (GetSelectedDosBoxKind=dbkGeardox) then
        PixelShaderComboBox.Items.AddStrings(FAllPixelShaders);
    finally
      PixelShaderComboBox.Items.EndUpdate;
    end;
    PixelShaderComboBox.ItemIndex:=-1;
    PixelShaderComboBox.Text:='';
    ApplyShaderControlsEnabled;

    if Assigned(FGame) then begin
      S:=NormalizeShaderDisplay(FGame.PixelShader);
      if SameText(S,'none') then S:='';
      if S<>'' then begin
        SelectComboValue(PixelShaderComboBox,S);
        MatchedShader:=PixelShaderComboBox.ItemIndex>=0;
      end;
    end;
  finally
    FFilteringPixelShaders:=False;
  end;

  if MatchedShader then begin
    ShaderPresetComboBox.Text:=Trim(FGame.ShaderPreset);
    RefreshPresetComboForCurrentShader(True);
  end else
    RefreshPresetComboForCurrentShader(False);
end;

procedure TModernProfileEditorGraphicsFrame.ApplyPixelShaderFilter;
Var Filter, Item, Keep: String;
    I, OldSelStart, OldSelLength: Integer;
begin
  Keep:=PixelShaderComboBox.Text;
  OldSelStart:=PixelShaderComboBox.SelStart;
  OldSelLength:=PixelShaderComboBox.SelLength;
  Filter:=Trim(ExtUpperCase(Keep));
  FFilteringPixelShaders:=True;
  try
    PixelShaderComboBox.Items.BeginUpdate;
    try
      PixelShaderComboBox.Items.Clear;
      for I:=0 to FAllPixelShaders.Count-1 do begin
        Item:=FAllPixelShaders[I];
        if (Filter='') or (Pos(Filter,ExtUpperCase(Item))>0) then
          PixelShaderComboBox.Items.Add(Item);
      end;
    finally
      PixelShaderComboBox.Items.EndUpdate;
    end;
    { Do not auto-select an item or force caret to EOL — that breaks
      left/right arrow and mid-line Backspace after refilter. }
    PixelShaderComboBox.ItemIndex:=-1;
    PixelShaderComboBox.Text:=Keep;
    if OldSelStart>Length(Keep) then OldSelStart:=Length(Keep);
    if OldSelStart+OldSelLength>Length(Keep) then
      OldSelLength:=Length(Keep)-OldSelStart;
    PixelShaderComboBox.SelStart:=OldSelStart;
    PixelShaderComboBox.SelLength:=OldSelLength;
  finally
    FFilteringPixelShaders:=False;
  end;
end;

procedure TModernProfileEditorGraphicsFrame.ApplyShaderPresetFilter;
Var Filter, Item, Keep: String;
    I, OldSelStart, OldSelLength: Integer;
begin
  Keep:=ShaderPresetComboBox.Text;
  OldSelStart:=ShaderPresetComboBox.SelStart;
  OldSelLength:=ShaderPresetComboBox.SelLength;
  Filter:=Trim(ExtUpperCase(Keep));
  FFilteringPresets:=True;
  try
    ShaderPresetComboBox.Items.BeginUpdate;
    try
      ShaderPresetComboBox.Items.Clear;
      for I:=0 to FAllPresets.Count-1 do begin
        Item:=FAllPresets[I];
        if (Filter='') or (Pos(Filter,ExtUpperCase(Item))>0) then
          ShaderPresetComboBox.Items.Add(Item);
      end;
    finally
      ShaderPresetComboBox.Items.EndUpdate;
    end;
    ShaderPresetComboBox.ItemIndex:=-1;
    ShaderPresetComboBox.Text:=Keep;
    if OldSelStart>Length(Keep) then OldSelStart:=Length(Keep);
    if OldSelStart+OldSelLength>Length(Keep) then
      OldSelLength:=Length(Keep)-OldSelStart;
    ShaderPresetComboBox.SelStart:=OldSelStart;
    ShaderPresetComboBox.SelLength:=OldSelLength;
  finally
    FFilteringPresets:=False;
  end;
end;

procedure TModernProfileEditorGraphicsFrame.RefreshPresetComboForCurrentShader(const ApplyLastPreset : Boolean);
Var Idx, I: Integer;
    Presets: TStringList;
    Kind: TDOSBoxKind;
    Want: String;
begin
  Want:='';
  if ApplyLastPreset then
    Want:=Trim(ShaderPresetComboBox.Text);

  FAllPresets.Clear;
  FFilteringPresets:=True;
  try
    ShaderPresetComboBox.Items.BeginUpdate;
    try
      ShaderPresetComboBox.Items.Clear;
    finally
      ShaderPresetComboBox.Items.EndUpdate;
    end;
    ShaderPresetComboBox.ItemIndex:=-1;
    ShaderPresetComboBox.Text:='';

    Kind:=GetSelectedDosBoxKind;
    if Kind in [dbkPure,dbkRust,dbkGeardox] then begin
      ShaderPresetComboBox.Enabled:=False;
      ShaderPresetLabel.Enabled:=False;
      Exit;
    end;
    ShaderPresetLabel.Enabled:=True;

    if (not RenderSupportsShaders) and not (Kind in [dbkPure,dbkRust,dbkGeardox]) then begin
      ShaderPresetComboBox.Enabled:=False;
      Exit;
    end;

    if Kind<>dbkStaging then begin
      ShaderPresetComboBox.Enabled:=False;
      Exit;
    end;

    Idx:=ShaderMapIndexOfDisplay(PixelShaderComboBox.Text);
    if (Idx<0) or (FShaderMap=nil) then begin
      ShaderPresetComboBox.Enabled:=False;
      Exit;
    end;

    Presets:=TStringList(FShaderMap.Objects[Idx]);
    if (Presets=nil) or (Presets.Count=0) then begin
      ShaderPresetComboBox.Enabled:=False;
      Exit;
    end;

    FAllPresets.Assign(Presets);
    ShaderPresetComboBox.Enabled:=True;
    ShaderPresetComboBox.Items.BeginUpdate;
    try
      ShaderPresetComboBox.Items.AddStrings(FAllPresets);
    finally
      ShaderPresetComboBox.Items.EndUpdate;
    end;

    if ApplyLastPreset and (Want<>'') then
      for I:=0 to ShaderPresetComboBox.Items.Count-1 do
        if SameText(ShaderPresetComboBox.Items[I],Want) then begin
          ShaderPresetComboBox.ItemIndex:=I;
          break;
        end;
  finally
    FFilteringPresets:=False;
  end;
end;

procedure TModernProfileEditorGraphicsFrame.SetGame(const Game: TGame; const LoadFromTemplate: Boolean);
Var I : Integer;
    S,T : String;
begin
  FGame:=Game;
  WindowResolutionComboBox.ItemIndex:=-1;
  WindowViewportComboBox.ItemIndex:=-1;
  FWindowViewportMode:='';
  UpdateWindowViewportInputs;

  S:=Trim(ExtUpperCase(Game.FullscreenResolution));
  FullscreenResolutionComboBox.ItemIndex:=0;
  For I:=0 to FullscreenResolutionComboBox.Items.Count-1 do If Trim(ExtUpperCase(FullscreenResolutionComboBox.Items[I]))=S then begin
    FullscreenResolutionComboBox.ItemIndex:=I; break;
  end;

  StartFullscreenCheckBox.Checked:=Game.StartFullscreen;
  DoublebufferingCheckBox.Checked:=Game.UseDoublebuffering;
  KeepAspectRatioCheckBox.Checked:=Game.AspectCorrection;
  { Pause wins if both true in old profiles (matches Staging: pause overrides mute). }
  I:=Game.OnScreenInactive;
  If (I>=Ord(simDoNothing)) and (I<=Ord(simPause)) then
    rgScreenInactive.ItemIndex:=I
  else
    rgScreenInactive.ItemIndex:=-1;

  FShaderInstallKey:=Trim(Game.CustomDOSBoxDir);

  if GetSelectedDosBoxKind=dbkRust then
    ApplyRenderList(Trim(Game.Upscaler))
  else
    ApplyRenderList(Trim(Game.Render));
  ApplyXMachineTypesToVideoList(Trim(Game.VideoCard));

  S:=NormalizeShaderDisplay(Game.PixelShader);
  if SameText(S,'none') then S:='';
  PixelShaderComboBox.Items.Clear;
  PixelShaderComboBox.ItemIndex:=-1;
  PixelShaderComboBox.Text:=S;
  ShaderPresetComboBox.Items.Clear;
  ShaderPresetComboBox.ItemIndex:=-1;
  ShaderPresetComboBox.Text:=Trim(Game.ShaderPreset);

  VGASettingsGroupBox.Visible:=PrgSetup.AllowVGAChipsetSettings;
  If PrgSetup.AllowVGAChipsetSettings then begin
    VGAChipsetComboBox.ItemIndex:=-1;
    If VideoRamComboBox.Items.Count>0 then VideoRamComboBox.ItemIndex:=0;
    S:=Trim(ExtUpperCase(IntToStr(Game.VideoRam)));
    For I:=0 to VideoRamComboBox.Items.Count-1 do begin
      T:=Trim(ExtUpperCase(VideoRamComboBox.Items[I]));
      If T=S then begin VideoRamComboBox.ItemIndex:=I; break; end;
      If T='2048' then VideoRamComboBox.ItemIndex:=I;
    end;
  end;  

  FrameSkipEdit.Value:=Game.FrameSkip;

  TextModeLinesRadioGroup.Visible:=PrgSetup.AllowTextModeLineChange;
  If PrgSetup.AllowTextModeLineChange then Case Game.TextModeLines of
    28 : TextModeLinesRadioGroup.ItemIndex:=1;
    50 : TextModeLinesRadioGroup.ItemIndex:=2;
    else TextModeLinesRadioGroup.ItemIndex:=0;
  end;

end;

function TModernProfileEditorGraphicsFrame.GetDOSBoxDir: String;
begin
  Result:=FTempGame.GetDBInstallPath;
end;

procedure TModernProfileEditorGraphicsFrame.Invalidate(Sender : TObject);
begin
  SaveCurrentWindowViewportInputs;
  WindowResolutionComboBox.ItemIndex:=-1;
  WindowViewportComboBox.ItemIndex:=-1;
  UpdateWindowViewportInputs;
  rgScreenInactive.ItemIndex:=-1;
  VSyncComboBox.ItemIndex:=-1;
  cbPresMode.ItemIndex:=-1;
  cbHostRate.ItemIndex:=-1;
  RenderComboBox.ItemIndex:=-1;
  ScaleComboBox.ItemIndex:=-1;
  PixelShaderComboBox.ItemIndex:=-1;
  PixelShaderComboBox.Text:='';
  ShaderPresetComboBox.ItemIndex:=-1;
  ShaderPresetComboBox.Text:='';
end;

procedure TModernProfileEditorGraphicsFrame.ClearDisabledControls;
begin
  If not FullscreenResolutionComboBox.Enabled then FullscreenResolutionComboBox.ItemIndex:=-1;
  If not WindowViewportComboBox.Enabled then begin
    WindowViewportComboBox.ItemIndex:=-1;
    UpdateWindowViewportInputs;
  end;
  If not DoublebufferingCheckBox.Enabled then DoublebufferingCheckBox.Checked:=False;
  If not RenderComboBox.Enabled then RenderComboBox.ItemIndex:=-1;
  If not VSyncComboBox.Enabled then VSyncComboBox.ItemIndex:=-1;
  If not cbPresMode.Enabled then cbPresMode.ItemIndex:=-1;
  If not cbHostRate.Enabled then cbHostRate.ItemIndex:=-1;
  If not rgScreenInactive.Enabled then rgScreenInactive.ItemIndex:=-1;
  If not VGAChipsetComboBox.Enabled then VGAChipsetComboBox.ItemIndex:=-1;
  If not VideoRamComboBox.Enabled then VideoRamComboBox.ItemIndex:=-1;
  If not TextModeLinesRadioGroup.Enabled then TextModeLinesRadioGroup.ItemIndex:=-1;
  If not PixelShaderComboBox.Enabled then begin
    FFilteringPixelShaders:=True;
    try
      PixelShaderComboBox.ItemIndex:=-1;
      PixelShaderComboBox.Text:='';
    finally
      FFilteringPixelShaders:=False;
    end;
  end;
  If not ShaderPresetComboBox.Enabled then begin
    FFilteringPresets:=True;
    try
      ShaderPresetComboBox.ItemIndex:=-1;
      ShaderPresetComboBox.Text:='';
    finally
      FFilteringPresets:=False;
    end;
  end;
end;

procedure TModernProfileEditorGraphicsFrame.ShowFrame(Sender : TObject);
Var S, WantRender, WantShader: String;
    ShowRateControls, AllowNonRustControls, WasDoubleBufferDisabled: Boolean;
begin
  { Always visible (setup AllowPixelShader checkbox is forced on + disabled). }
  PixelShaderLabel.Visible:=True;
  PixelShaderComboBox.Visible:=True;
  ShaderPresetLabel.Visible:=True;
  ShaderPresetComboBox.Visible:=True;

  { Install changed while editor open → drop selection; inventory is install-specific. }
  if not SameText(Trim(FTempGame.CustomDOSBoxDir),FShaderInstallKey) then begin
    PixelShaderComboBox.ItemIndex:=-1;
    PixelShaderComboBox.Text:='';
    ShaderPresetComboBox.ItemIndex:=-1;
    ShaderPresetComboBox.Text:='';
    FShaderInstallKey:=Trim(FTempGame.CustomDOSBoxDir);
  end;

  { 1) Finalize render (and other kind UI) before any shader/preset work. }
  WantRender:=Trim(RenderComboBox.Text);
  ApplyRenderList(WantRender);
  if GetSelectedDosBoxKind=dbkRust then begin
    if (RenderComboBox.ItemIndex<0) and Assigned(FGame) then
      ApplyRenderList(Trim(FGame.Upscaler));
  end else if not (GetSelectedDosBoxKind in [dbkPure,dbkGeardox]) then begin
    if (RenderComboBox.ItemIndex<0) or (Trim(RenderComboBox.Text)='') then begin
      if Assigned(FGame) then
        ApplyRenderList(Trim(FGame.Render));
      if (RenderComboBox.ItemIndex<0) or (Trim(RenderComboBox.Text)='') then
        ApplyRenderList('opengl');
    end;
  end;

  if Trim(VideoCardComboBox.Text)<>'' then begin
    S:=Trim(VideoCardComboBox.Text);
    If Pos('(',S)>0 then S:=Trim(Copy(S,1,Pos('(',S)-1));
    ApplyXMachineTypesToVideoList(S);
  end else
    ApplyXMachineTypesToVideoList('');
  ApplyVSyncControls;
  ApplyInactiveControls;
  ApplyScalerControls;
  ApplyFrameSkipControls;

  WasDoubleBufferDisabled:=not DoublebufferingCheckBox.Enabled;
  AllowNonRustControls:=(FTempGame=nil) or (not FTempGame.IsRustDOS);
  FullscreenResolutionLabel.Enabled:=AllowNonRustControls and (GetSelectedDosBoxKind<>dbkGeardox);
  FullscreenResolutionComboBox.Enabled:=AllowNonRustControls and (GetSelectedDosBoxKind<>dbkGeardox);
  if not FullscreenResolutionComboBox.Enabled then
    SetComboNoSelect(FullscreenResolutionComboBox);
  DoublebufferingCheckBox.Enabled:=AllowNonRustControls;
  VideoRamLabel.Enabled:=AllowNonRustControls;
  VideoRamComboBox.Enabled:=AllowNonRustControls;
  EnableRadioGroupItem(TextModeLinesRadioGroup,1,AllowNonRustControls);
  if (not AllowNonRustControls) and (TextModeLinesRadioGroup.ItemIndex=1) then
    TextModeLinesRadioGroup.ItemIndex:=0;
  if AllowNonRustControls and Assigned(FGame) then begin
    if FullscreenResolutionComboBox.Enabled and (FullscreenResolutionComboBox.ItemIndex<0) then
      SelectComboValue(FullscreenResolutionComboBox,FGame.FullscreenResolution);
    if WasDoubleBufferDisabled then
      DoublebufferingCheckBox.Checked:=FGame.UseDoublebuffering;
    if VideoRamComboBox.ItemIndex<0 then
      SelectComboValue(VideoRamComboBox,IntToStr(FGame.VideoRam));
  end;

  S:='';
  if Assigned(FGame) then S:=FGame.WindowResolution;
  if (FTempGame<>nil) and FTempGame.IsRustDOS then begin
    WindowResolutionLabel.Caption:=LanguageSetup.GameWindowResolutionScale;
    WindowResolutionLabel.Enabled:=True;
    WindowResolutionComboBox.Enabled:=True;
    ReloadComboFromConfOpt(WindowResolutionComboBox,FResolutionWindowRustConfOpt,True,S);
  end else if (FTempGame<>nil) and FTempGame.IsGeardox then begin
    WindowResolutionLabel.Caption:=LanguageSetup.GameWindowResolutionScale;
  end else begin
    WindowResolutionLabel.Caption:=LanguageSetup.GameWindowResolution;
    WindowResolutionLabel.Enabled:=True;
    WindowResolutionComboBox.Enabled:=True;
    ReloadComboFromConfOpt(WindowResolutionComboBox,FResolutionWindowConfOpt,True,S);
  end;

  SaveCurrentWindowViewportInputs;
  S:='';
  if Assigned(FGame) then S:=FGame.WindowViewport;
  WindowViewportLabel.Enabled:=GetSelectedDosBoxKind=dbkStaging;
  WindowViewportComboBox.Enabled:=GetSelectedDosBoxKind=dbkStaging;
  if WindowViewportComboBox.Enabled then
    ReloadComboFromConfOpt(WindowViewportComboBox,FWindowViewportStagingConfOpt,True,S)
  else
    SetComboNoSelect(WindowViewportComboBox);
  UpdateWindowViewportInputs;

  ShowRateControls:=(FTempGame<>nil) and (FTempGame.IsNewStaging or FTempGame.IsRustDOS);
  cbPresMode.Visible:=ShowRateControls;
  lblPresMode.Visible:=ShowRateControls;
  cbPresMode.Enabled:=ShowRateControls;
  if ShowRateControls then begin
    S:='';
    if Assigned(FGame) then S:=FGame.PresentationMode;
    if FTempGame.IsRustDOS then
      ReloadComboFromConfOpt(cbPresMode,FPresentationModeRustConfOpt,True,S)
    else
      ReloadComboFromConfOpt(cbPresMode,FPresentationModeStagingConfOpt,True,S);
  end else
    SetComboNoSelect(cbPresMode);

  cbHostRate.Visible:=ShowRateControls;
  lblHostRate.Visible:=ShowRateControls;
  cbHostRate.Enabled:=ShowRateControls;
  if ShowRateControls then begin
    S:='';
    if Assigned(FGame) then S:=FGame.DosRefreshRate;
    if FTempGame.IsRustDOS then
      ReloadComboFromConfOpt(cbHostRate,FDosRateRustConfOpt,True,S)
    else
      ReloadComboFromConfOpt(cbHostRate,FDosRateStagingConfOpt,True,S);
  end else
    SetComboNoSelect(cbHostRate);

  { 2) Shader inventory, then restore live combo text against whatever list was loaded. }
  WantShader:=Trim(PixelShaderComboBox.Text);
  if GetSelectedDosBoxKind=dbkPure then
    ApplyConfOptShaders(FShaderPureConfOpt)
  else if GetSelectedDosBoxKind=dbkRust then
    ApplyConfOptShaders(FShaderRustConfOpt)
  else
    DiscoverAndApplyShaders;
  SelectComboValue(PixelShaderComboBox,WantShader);

  RefreshPresetComboForCurrentShader(True);

  if Assigned(FGame) and (FTempGame.DosBoxKind=FGame.DosBoxKind) then begin
    if VSyncComboBox.Visible and (VSyncComboBox.ItemIndex<0) then
      SelectComboValue(VSyncComboBox,FGame.VSync);
    if rgScreenInactive.Enabled and (rgScreenInactive.ItemIndex<0)
       and (FGame.OnScreenInactive>=Ord(simDoNothing))
       and (FGame.OnScreenInactive<=Ord(simPause))
       and not ((FTempGame.DosBoxKind=dbkX) and (FGame.OnScreenInactive=Ord(simMute))) then
      rgScreenInactive.ItemIndex:=FGame.OnScreenInactive;
    if ScaleComboBox.Enabled and (ScaleComboBox.ItemIndex<0) then
      ScaleComboBox.ItemIndex:=GetScaleIndexForValue(FGame.Scale);
    { Empty WantShader is a valid restore (user clear / none) — do not refill from profile. }
    if (WantShader<>'') and (PixelShaderComboBox.ItemIndex<0) then begin
      S:=NormalizeShaderDisplay(FGame.PixelShader);
      if SameText(S,'none') then S:='';
      SelectComboValue(PixelShaderComboBox,S);
    end;
    if ShaderPresetComboBox.Enabled and (ShaderPresetComboBox.ItemIndex<0)
       and (Trim(PixelShaderComboBox.Text)<>'') then
      SelectComboValue(ShaderPresetComboBox,FGame.ShaderPreset);
  end;

  ApplyGeardoxWindowScaleEnabled;

  ClearDisabledControls;
end;

procedure TModernProfileEditorGraphicsFrame.SaveCurrentWindowViewportInputs;
begin
  if FWindowViewportMode='fixed' then begin
    FTempGame.WindowViewportFixedWidth:=Trim(WindowViewportParam1Edit.Text);
    FTempGame.WindowViewportFixedHeight:=Trim(WindowViewportParam2Edit.Text);
  end else if FWindowViewportMode='percent' then begin
    FTempGame.WindowViewportPercent:=Trim(WindowViewportParam1Edit.Text);
  end else if FWindowViewportMode='relative' then begin
    FTempGame.WindowViewportRelativeWidth:=Trim(WindowViewportParam1Edit.Text);
    FTempGame.WindowViewportRelativeHeight:=Trim(WindowViewportParam2Edit.Text);
  end;
end;

procedure TModernProfileEditorGraphicsFrame.UpdateWindowViewportInputs;
Var Mode : String;
begin
  if WindowViewportComboBox.Enabled and (WindowViewportComboBox.ItemIndex>=0) then
    Mode:=Trim(ExtLowerCase(WindowViewportComboBox.Text))
  else
    Mode:='';
  FWindowViewportMode:=Mode;

  if Mode='fixed' then begin
    WindowViewportParam1Label.Caption:=LanguageSetup.GameWindowViewportWidth;
    WindowViewportParam2Label.Caption:=LanguageSetup.GameWindowViewportHeight;
    WindowViewportParam1Edit.Text:=FTempGame.WindowViewportFixedWidth;
    WindowViewportParam2Edit.Text:=FTempGame.WindowViewportFixedHeight;
    WindowViewportParam1Label.Visible:=True;
    WindowViewportParam1Edit.Visible:=True;
    WindowViewportParam2Label.Visible:=True;
    WindowViewportParam2Edit.Visible:=True;
  end else if Mode='percent' then begin
    WindowViewportParam1Label.Caption:=LanguageSetup.GameWindowViewportAmount+' (%)';
    WindowViewportParam1Edit.Text:=FTempGame.WindowViewportPercent;
    WindowViewportParam1Label.Visible:=True;
    WindowViewportParam1Edit.Visible:=True;
    WindowViewportParam2Label.Visible:=False;
    WindowViewportParam2Edit.Visible:=False;
  end else if Mode='relative' then begin
    WindowViewportParam1Label.Caption:=LanguageSetup.GameWindowViewportWidth+' (%)';
    WindowViewportParam2Label.Caption:=LanguageSetup.GameWindowViewportHeight+' (%)';
    WindowViewportParam1Edit.Text:=FTempGame.WindowViewportRelativeWidth;
    WindowViewportParam2Edit.Text:=FTempGame.WindowViewportRelativeHeight;
    WindowViewportParam1Label.Visible:=True;
    WindowViewportParam1Edit.Visible:=True;
    WindowViewportParam2Label.Visible:=True;
    WindowViewportParam2Edit.Visible:=True;
  end else begin
    WindowViewportParam1Label.Visible:=False;
    WindowViewportParam1Edit.Visible:=False;
    WindowViewportParam2Label.Visible:=False;
    WindowViewportParam2Edit.Visible:=False;
  end;
end;

procedure TModernProfileEditorGraphicsFrame.WindowViewportComboBoxChange(Sender: TObject);
begin
  SaveCurrentWindowViewportInputs;
  UpdateWindowViewportInputs;
end;

procedure TModernProfileEditorGraphicsFrame.GetGame(const Game: TGame);
Var S : String;
begin
  SaveCurrentWindowViewportInputs;
  If WindowResolutionComboBox.Enabled and (WindowResolutionComboBox.ItemIndex>=0) then
    Game.WindowResolution:=WindowResolutionComboBox.Text;
  If FullscreenResolutionComboBox.Enabled and (FullscreenResolutionComboBox.ItemIndex>=0) then
    Game.FullscreenResolution:=FullscreenResolutionComboBox.Text;
  If WindowViewportComboBox.Enabled then begin
    If WindowViewportComboBox.ItemIndex>=0 then
      Game.WindowViewport:=WindowViewportComboBox.Text;
    if FWindowViewportMode='fixed' then begin
      Game.WindowViewportFixedWidth:=Trim(WindowViewportParam1Edit.Text);
      Game.WindowViewportFixedHeight:=Trim(WindowViewportParam2Edit.Text);
    end else if FWindowViewportMode='percent' then begin
      Game.WindowViewportPercent:=Trim(WindowViewportParam1Edit.Text);
    end else if FWindowViewportMode='relative' then begin
      Game.WindowViewportRelativeWidth:=Trim(WindowViewportParam1Edit.Text);
      Game.WindowViewportRelativeHeight:=Trim(WindowViewportParam2Edit.Text);
    end;
  end;

  Game.StartFullscreen:=StartFullscreenCheckBox.Checked;
  If DoublebufferingCheckBox.Enabled then
    Game.UseDoublebuffering:=DoublebufferingCheckBox.Checked;
  Game.AspectCorrection:=KeepAspectRatioCheckBox.Checked;
  If VSyncComboBox.Visible and (VSyncComboBox.ItemIndex>=0) then
    Game.VSync:=Trim(VSyncComboBox.Items[VSyncComboBox.ItemIndex]);
  If cbPresMode.Visible and (cbPresMode.ItemIndex>=0) then
    Game.PresentationMode:=Trim(cbPresMode.Items[cbPresMode.ItemIndex]);
  If cbHostRate.Visible and (cbHostRate.ItemIndex>=0) then
    Game.DosRefreshRate:=Trim(cbHostRate.Items[cbHostRate.ItemIndex]);
  If rgScreenInactive.Enabled and (rgScreenInactive.ItemIndex>=0) then
    Game.OnScreenInactive:=rgScreenInactive.ItemIndex;
  If RenderComboBox.Enabled and (RenderComboBox.ItemIndex>=0) then begin
    If GetSelectedDosBoxKind=dbkRust then
      Game.Upscaler:=RenderComboBox.Text
    else
      Game.Render:=RenderComboBox.Text;
  end;
  S:=Trim(VideoCardComboBox.Text);
  If Pos('(',S)<>0 then S:=Trim(Copy(S,1,Pos('(',S)-1));
  Game.VideoCard:=S;

  { Install changed since shader UI was last synced → force unset.
    DOSBox frame GetGame already ran. }
  if not SameText(Trim(Game.CustomDOSBoxDir),FShaderInstallKey) then begin
    Game.PixelShader:='';
    Game.ShaderPreset:='';
  end else if PixelShaderComboBox.Enabled then begin
    S:=Trim(PixelShaderComboBox.Text);
    if (S='') or SameText(S,'none') then
      Game.PixelShader:=''
    else if FAllPixelShaders.IndexOf(S)>=0 then
      Game.PixelShader:=S
    else
      Game.PixelShader:='';

    { Preset only when a valid non-empty shader was saved. }
    if Game.PixelShader='' then
      Game.ShaderPreset:=''
    else if ShaderPresetComboBox.Enabled then begin
      S:=Trim(ShaderPresetComboBox.Text);
      if S='' then
        Game.ShaderPreset:=''
      else if FAllPresets.IndexOf(S)>=0 then
        Game.ShaderPreset:=S
      else
        Game.ShaderPreset:='';
    end;
  end;

  If PrgSetup.AllowVGAChipsetSettings and VideoRamComboBox.Enabled and (VideoRamComboBox.ItemIndex>=0) then begin
    try Game.VideoRam:=StrToInt(VideoRamComboBox.Text); except Game.VideoRam:=2048; end;
  end;  

  If ScaleComboBox.Enabled and (ScaleComboBox.ItemIndex>=0) then begin
    if GetSelectedDosBoxKind in [dbkStandard,dbkX] then begin
      S:=ScaleComboBox.Text;
      if Pos('(',S)=0 then Game.Scale:='' else begin
        S:=Copy(S,Pos('(',S)+1,MaxInt);
        if Pos(')',S)=0 then Game.Scale:='' else Game.Scale:=Copy(S,1,Pos(')',S)-1);
      end;
    end else if Trim(ScaleComboBox.Text)<>'' then
      Game.Scale:=Trim(ScaleComboBox.Text)
    else
      Game.Scale:='';
  end;
  If FrameSkipEdit.Enabled then
    Game.FrameSkip:=Min(100,Max(0,FrameSkipEdit.Value));

  If PrgSetup.AllowTextModeLineChange and TextModeLinesRadioGroup.Enabled then Case TextModeLinesRadioGroup.ItemIndex of
    0 : Game.TextModeLines:=25;
    1 : Game.TextModeLines:=28;
    2 : Game.TextModeLines:=50;
  end;
end;

end.
