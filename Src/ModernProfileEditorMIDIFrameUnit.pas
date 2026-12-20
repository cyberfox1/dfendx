unit ModernProfileEditorMIDIFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, GameDBUnit, ModernProfileEditorFormUnit, Vcl.Mask,
  Vcl.ExtDlgs, Vcl.Buttons, Vcl.ComCtrls, PrgConsts;

type
  TModernProfileEditorMIDIFrame = class(TFrame, IModernProfileEditorFrame)
    TypeLabel: TLabel;
    TypeComboBox: TComboBox;
    DeviceLabel: TLabel;
    DeviceComboBox: TComboBox;
    AdditionalSettingsEdit: TLabeledEdit;
    MIDISelectButton: TButton;
    MIDISelectListBox: TListBox;
    MIDISelectLabel1: TLabel;
    MIDISelectLabel2: TLabel;
    MT32SettingsGroupBox: TGroupBox;
    MT32ModeComboBox: TComboBox;
    MT32TimeComboBox: TComboBox;
    MT32LevelComboBox: TComboBox;
    MT32ModeLabel: TLabel;
    MT32TimeLabel: TLabel;
    FluidSynthGroupBox: TGroupBox;
    FluidSynthPathBox: TLabeledEdit;
    lbFluidSynthGainValue: TLabeledEdit;
    BtnFluidSynthPath: TSpeedButton;
    tbFluidSynthGainSlider: TTrackBar;
    MT32ModelComboBox: TComboBox;
    MT32ModelLabel: TLabel;
    MT32LevelLabel: TLabel;
    SoundCanvasFilterCheckBox: TCheckBox;
    comboMidiIrq: TComboBox;
    Label1: TLabel;
    comboMidiBase: TComboBox;
    Label2: TLabel;
    comboSampleRate: TComboBox;
    Label3: TLabel;
    FluidsynthSettingsGroupBox: TGroupBox;
    FluidChorusLabel: TLabel;
    FluidReverbLabel: TLabel;
    FluidFilterLabel: TLabel;
    FluidDriverLabel: TLabel;
    FluidChorusComboBox: TComboBox;
    FluidReverbComboBox: TComboBox;
    FluidFilterComboBox: TComboBox;
    FluidDriverComboBox: TComboBox;
    procedure MIDISelectButtonClick(Sender: TObject);
    procedure MIDISelectListBoxClick(Sender: TObject);
    procedure DeviceComboBoxChange(Sender: TObject); overload;
    procedure BtnFluidSynthPathClick(Sender: TObject);
    procedure tbFluidSynthGainSliderChange(Sender: TObject);
    procedure FluidSynthPathBoxChange(Sender: TObject);
  private
    FLoadedMT32Model: String;
    FLoadedSoundCanvasModel: String;
    FUpdatingFluidGainUI: Boolean;
    FGame: TGame;
    FTempGame: TGame;
    FMIDIDeviceConfOpt: String;
    FMIDIDeviceStagingConfOpt: String;
    FMIDIDeviceStagingOldConfOpt: String;
    FMIDIDeviceXConfOpt: String;
    FMIDIDevicePureConfOpt: String;
    FMIDIDeviceRustConfOpt: String;
    FMIDIDeviceGeardoxConfOpt: String;
    FMT32ModelStagingConfOpt: String;
    FMT32ModelXConfOpt: String;
    FMT32ModelGeardoxConfOpt: String;
    FMPU401ConfOpt: String;
    FMPU401GeardoxConfOpt: String;
    FLoadedMIDIType: String;
    FSoundCanvasModelStagingConfOpt: String;
    FSoundCanvasModelRustConfOpt: String;
    FFluidChorusStagingConfOpt, FFluidReverbStagingConfOpt, FFluidFilterStagingConfOpt: String;
    FFluidChorusXConfOpt, FFluidReverbXConfOpt, FFluidDriverXConfOpt: String;
    FMIDIBaseConfOpt, FMIDIIRQConfOpt, FMIDISampleRateConfOpt: String;
    FLoadedFluidChorus, FLoadedFluidReverb, FLoadedFluidFilter, FLoadedFluidDriver: String;
    FLoadedMIDIBase, FLoadedMIDIIRQ, FLoadedMIDISampleRate: String;
    LastMIDIDevice: String;
    procedure DeviceComboBoxChange(Sender: TObject; UpdatePath: Boolean); overload;
    procedure ApplyFluidSynthPathVisibility;
    procedure SetFluidSynthBoxPath;
    procedure ClearFluidSynthUI;
    procedure LoadFluidGainUI(const GainStr: String);
    function FormatFluidGainDisplay(const N: Integer): String;
    function GetSelectedDosBoxKind: TDOSBoxKind;
    procedure ApplyMIDIDeviceList;
    procedure ApplyMT32ModelList;
    procedure PopulatePureMT32Models;
    procedure PopulatePureSC55Models;
    procedure ShowFrame(Sender: TObject);
    procedure Invalidate(Sender: TObject);
  public
    { Public-Deklarationen }
    Constructor Create(AOwner : TComponent); override;
    Procedure InitGUI(var InitData : TModernProfileEditorInitData);
    Procedure SetGame(const Game : TGame; const LoadFromTemplate : Boolean);
    Procedure GetGame(const Game : TGame);
  end;

implementation

uses Math, VistaToolsUnit, LanguageSetupUnit, CommonHelpers, CommonTools, HelpConsts,
     PrgSetupUnit, MIDITools, GameDBHelpers, GameDBToolsHelpers, DOSBoxUnitHelpers, DosBoxHelpers;

{$R *.dfm}

{ TModernProfileEditorMIDIFrame }

constructor TModernProfileEditorMIDIFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTempGame:=TModernProfileEditorForm(AOwner).TempGame;
end;

function TModernProfileEditorMIDIFrame.GetSelectedDosBoxKind: TDOSBoxKind;
begin
  Result:=FTempGame.DosBoxKind;
end;

procedure TModernProfileEditorMIDIFrame.ApplyMIDIDeviceList;
Var Kind: TDOSBoxKind;
    S, ListSrc: String;
    I: Integer;
    St: TStringList;
    OldChange: TNotifyEvent;
begin
  Kind:=GetSelectedDosBoxKind;

  { All device lists come from ConfOpt (same multi-list pattern as Render). }
  Case Kind of
    dbkStaging:
      If FTempGame.IsOldStaging then ListSrc:=FMIDIDeviceStagingOldConfOpt
      else ListSrc:=FMIDIDeviceStagingConfOpt;
    dbkX:
      ListSrc:=FMIDIDeviceXConfOpt;
    dbkPure:
      ListSrc:=FMIDIDevicePureConfOpt;
    dbkRust:
      ListSrc:=FMIDIDeviceRustConfOpt;
    dbkGeardox:
      ListSrc:=FMIDIDeviceGeardoxConfOpt;
    else
      ListSrc:=FMIDIDeviceConfOpt;
  end;

  S:=Trim(LastMIDIDevice);
  If (S='') or SameText(S,'none') then
    S:='none';
  If SameText(S,'fluidsynth') then
    S:='soundfont';

  OldChange:=DeviceComboBox.OnChange;
  DeviceComboBox.OnChange:=nil;
  DeviceComboBox.Items.BeginUpdate;
  DeviceComboBox.Items.Clear;
  St:=ValueToList(ListSrc,';,');
  DeviceComboBox.Items.AddStrings(St);
  St.Free;
  DeviceComboBox.Items.EndUpdate;
  DeviceComboBox.ItemIndex:=-1;
  for I:=0 to DeviceComboBox.Items.Count-1 do
    if SameText(Trim(DeviceComboBox.Items[I]),S) then begin
      DeviceComboBox.ItemIndex:=I;
      break;
    end;
  DeviceComboBox.OnChange:=OldChange;

  ApplyMT32ModelList;
end;

procedure TModernProfileEditorMIDIFrame.ApplyMT32ModelList;
Var Kind: TDOSBoxKind;
    S, Want: String;
    St: TStringList;
    I: Integer;
    ReverbOK, ModelOK, IsSC: Boolean;
begin
  Kind:=GetSelectedDosBoxKind;
  IsSC:=SameText(Trim(LastMIDIDevice),'soundcanvas') or SameText(Trim(LastMIDIDevice),'sc55') or
        SameText(Trim(DeviceComboBox.Text),'soundcanvas') or SameText(Trim(DeviceComboBox.Text),'sc55');
  ReverbOK:=(not IsSC) and (Kind in [dbkStandard,dbkX]);
  ModelOK:=Kind in [dbkStaging,dbkX,dbkPure,dbkRust,dbkGeardox];
  If IsSC and (Kind=dbkPure) then
    S:=''
  else If IsSC and (Kind=dbkRust) then
    S:=FSoundCanvasModelRustConfOpt
  else If IsSC then
    S:=FSoundCanvasModelStagingConfOpt
  else Case Kind of
    dbkStaging:      S:=FMT32ModelStagingConfOpt;
    dbkX, dbkRust:   S:=FMT32ModelXConfOpt;
    dbkGeardox:      S:=FMT32ModelGeardoxConfOpt;
    else             S:='';
  end;

  Want:=Trim(MT32ModelComboBox.Text);
  If Want='' then begin
    If IsSC then Want:=FLoadedSoundCanvasModel else Want:=FLoadedMT32Model;
  end;
  If Want='' then Want:='auto';

  MT32ModelComboBox.Items.Clear;
  MT32ModelComboBox.ItemIndex:=-1;
  MT32ModelComboBox.Text:='';
  If S<>'' then begin
    St:=ValueToList(S,';,');
    MT32ModelComboBox.Items.AddStrings(St);
    St.Free;
  end;
  MT32ModelComboBox.Enabled:=ModelOK;
  MT32ModelLabel.Enabled:=ModelOK;
  MT32ModeComboBox.Enabled:=ReverbOK;
  MT32TimeComboBox.Enabled:=ReverbOK;
  MT32LevelComboBox.Enabled:=ReverbOK;
  MT32ModeLabel.Enabled:=ReverbOK;
  MT32TimeLabel.Enabled:=ReverbOK;
  MT32LevelLabel.Enabled:=ReverbOK;

  if ModelOK then
    for I:=0 to MT32ModelComboBox.Items.Count-1 do
      if SameText(Trim(MT32ModelComboBox.Items[I]),Want) then begin
        MT32ModelComboBox.ItemIndex:=I;
        break;
      end;
  if IsSC and (MT32ModelComboBox.ItemIndex<0) then
    for I:=0 to MT32ModelComboBox.Items.Count-1 do
      if SameText(Trim(MT32ModelComboBox.Items[I]),FLoadedSoundCanvasModel) then begin
        MT32ModelComboBox.ItemIndex:=I;
        break;
      end;
  If IsSC and (Kind=dbkPure) then
    PopulatePureSC55Models;
end;

procedure TModernProfileEditorMIDIFrame.PopulatePureSC55Models;
Var Root, Want: String;
    Names: TStringList;
    I: Integer;
begin
  If GetSelectedDosBoxKind<>dbkPure then exit;

  Want:=Trim(MT32ModelComboBox.Text);
  If Want='' then Want:=FLoadedSoundCanvasModel;

  MT32ModelComboBox.Items.Clear;
  MT32ModelComboBox.ItemIndex:=-1;

  Root:=Trim(FluidSynthPathBox.Text);
  If Root='' then exit;
  Root:=IncludeTrailingPathDelimiter(MakeAbsPath(Root,PrgSetup.BaseDir));
  If not DirectoryExists(Root) then exit;

  Names:=TStringList.Create;
  try
    Names.Sorted:=True;
    Names.Duplicates:=dupIgnore;
    Names.CaseSensitive:=False;
    CollectPureMidiRoms(Root,pmrkSC55,Names);
    MT32ModelComboBox.Items.BeginUpdate;
    try
      MT32ModelComboBox.Items.AddStrings(Names);
    finally
      MT32ModelComboBox.Items.EndUpdate;
    end;
  finally
    Names.Free;
  end;

  for I:=0 to MT32ModelComboBox.Items.Count-1 do
    if SameText(Trim(MT32ModelComboBox.Items[I]),Want) then begin
      MT32ModelComboBox.ItemIndex:=I;
      break;
    end;
end;

procedure TModernProfileEditorMIDIFrame.PopulatePureMT32Models;
Var Root, Want: String;
    Names: TStringList;
    I: Integer;
begin
  If GetSelectedDosBoxKind<>dbkPure then exit;

  Want:=Trim(MT32ModelComboBox.Text);
  If Want='' then Want:=FLoadedMT32Model;

  MT32ModelComboBox.Items.Clear;
  MT32ModelComboBox.ItemIndex:=-1;

  Root:=Trim(FluidSynthPathBox.Text);
  If Root='' then exit;
  Root:=IncludeTrailingPathDelimiter(MakeAbsPath(Root,PrgSetup.BaseDir));
  If not DirectoryExists(Root) then exit;

  Names:=TStringList.Create;
  try
    Names.Sorted:=True;
    Names.Duplicates:=dupIgnore;
    Names.CaseSensitive:=False;
    CollectPureMidiRoms(Root,pmrkMT32,Names);
    MT32ModelComboBox.Items.BeginUpdate;
    try
      MT32ModelComboBox.Items.AddStrings(Names);
    finally
      MT32ModelComboBox.Items.EndUpdate;
    end;
  finally
    Names.Free;
  end;

  for I:=0 to MT32ModelComboBox.Items.Count-1 do
    if SameText(Trim(MT32ModelComboBox.Items[I]),Want) then begin
      MT32ModelComboBox.ItemIndex:=I;
      break;
    end;
end;

procedure TModernProfileEditorMIDIFrame.ShowFrame(Sender: TObject);
Var Kind: TDOSBoxKind;
    GainStr: String;
begin
  Kind:=GetSelectedDosBoxKind;
  If Kind=dbkGeardox then
    ReloadComboFromConfOpt(TypeComboBox,FMPU401GeardoxConfOpt,True,FLoadedMIDIType)
  else
    ReloadComboFromConfOpt(TypeComboBox,FMPU401ConfOpt,True,FLoadedMIDIType);
  if DeviceComboBox.ItemIndex>=0 then
    LastMIDIDevice:=DeviceComboBox.Text;
  ApplyMIDIDeviceList;
  If Kind=dbkStaging then begin
    ReloadComboFromConfOpt(FluidChorusComboBox,FFluidChorusStagingConfOpt,True,FLoadedFluidChorus);
    ReloadComboFromConfOpt(FluidReverbComboBox,FFluidReverbStagingConfOpt,True,FLoadedFluidReverb);
  end else begin
    ReloadComboFromConfOpt(FluidChorusComboBox,FFluidChorusXConfOpt,True,FLoadedFluidChorus);
    ReloadComboFromConfOpt(FluidReverbComboBox,FFluidReverbXConfOpt,True,FLoadedFluidReverb);
  end;
  ReloadComboFromConfOpt(FluidFilterComboBox,FFluidFilterStagingConfOpt,True,FLoadedFluidFilter);
  ReloadComboFromConfOpt(FluidDriverComboBox,FFluidDriverXConfOpt,True,FLoadedFluidDriver);
  ReloadComboFromConfOpt(comboMidiBase,FMIDIBaseConfOpt,True,FLoadedMIDIBase);
  ReloadComboFromConfOpt(comboMidiIrq,FMIDIIRQConfOpt,True,FLoadedMIDIIRQ);
  ReloadComboFromConfOpt(comboSampleRate,FMIDISampleRateConfOpt,True,FLoadedMIDISampleRate);
  GainStr:=Trim(StringReplace(lbFluidSynthGainValue.Text,'%','',[rfReplaceAll]));
  LoadFluidGainUI(GainStr);
  DeviceComboBoxChange(Self,False);
end;

procedure TModernProfileEditorMIDIFrame.Invalidate(Sender: TObject);
begin
  DeviceComboBox.ItemIndex:=-1;
  MT32ModelComboBox.ItemIndex:=-1;
  FluidChorusComboBox.ItemIndex:=-1;
  FluidReverbComboBox.ItemIndex:=-1;
  FluidFilterComboBox.ItemIndex:=-1;
  FluidDriverComboBox.ItemIndex:=-1;
  comboMidiBase.ItemIndex:=-1;
  comboMidiIrq.ItemIndex:=-1;
  comboSampleRate.ItemIndex:=-1;
end;

function TModernProfileEditorMIDIFrame.FormatFluidGainDisplay(const N: Integer): String;
begin
  Result:=IntToStr(N)+'%';
end;

procedure TModernProfileEditorMIDIFrame.ClearFluidSynthUI;
begin
  { Path only; leave gain slider alone (shared across devices until SetGame). }
  FluidSynthPathBox.Text:='';
end;

procedure TModernProfileEditorMIDIFrame.LoadFluidGainUI(const GainStr: String);
Var N: Integer;
begin
  Case GetSelectedDosBoxKind of
    dbkPure:             tbFluidSynthGainSlider.Max:=500;
    dbkRust, dbkGeardox: tbFluidSynthGainSlider.Max:=200;
    else                 tbFluidSynthGainSlider.Max:=800;
  end;
  FUpdatingFluidGainUI:=True;
  try
    If TryStrToInt(Trim(GainStr),N) and (N>=tbFluidSynthGainSlider.Min) and (N<=tbFluidSynthGainSlider.Max) then begin
      tbFluidSynthGainSlider.Position:=N;
      lbFluidSynthGainValue.Text:=FormatFluidGainDisplay(N);
    end else begin
      { Empty or out of range for this kind → unselected (same as no stored value). }
      lbFluidSynthGainValue.Text:='';
      tbFluidSynthGainSlider.Position:=100;
    end;
  finally
    FUpdatingFluidGainUI:=False;
  end;
end;

procedure TModernProfileEditorMIDIFrame.ApplyFluidSynthPathVisibility;
Var IsFS, IsMT, IsSC, ShowPath: Boolean;
    Kind: TDOSBoxKind;
begin
  Kind:=GetSelectedDosBoxKind;
  IsFS:=SameText(Trim(DeviceComboBox.Text),'soundfont');
  IsMT:=SameText(Trim(DeviceComboBox.Text),'mt32');
  IsSC:=SameText(Trim(DeviceComboBox.Text),'soundcanvas') or SameText(Trim(DeviceComboBox.Text),'sc55');
  FluidSynthGroupBox.Visible:=(Kind in [dbkStaging,dbkX,dbkPure,dbkRust,dbkGeardox]) and (IsFS or IsMT or IsSC);
  SoundCanvasFilterCheckBox.Visible:=IsSC and (Kind=dbkStaging) and (FTempGame<>nil) and (not FTempGame.IsOldStaging);
  If not FluidSynthGroupBox.Visible then exit;

  FluidSynthGroupBox.Caption:=LanguageSetup.ProfileEditorSoundMIDIFluidSynth;
  ShowPath:=(Kind<>dbkGeardox) or IsFS or IsMT;
  FluidSynthPathBox.Enabled:=ShowPath;
  FluidSynthPathBox.EditLabel.Enabled:=ShowPath;
  BtnFluidSynthPath.Enabled:=ShowPath;
  If IsFS then begin
    FluidSynthPathBox.EditLabel.Caption:=LanguageSetup.ProfileEditorSoundMIDIFluidSynthSoundfont;
    BtnFluidSynthPath.Hint:=LanguageSetup.ChooseFile;
  end else begin
    FluidSynthPathBox.EditLabel.Caption:=LanguageSetup.ProfileEditorSoundMIDIMT32RomDir;
    BtnFluidSynthPath.Hint:=LanguageSetup.ChooseFolder;
    If ShowPath then begin
      If IsMT and (Kind=dbkPure) then PopulatePureMT32Models;
      If IsSC and (Kind=dbkPure) then PopulatePureSC55Models;
    end;
  end;
  tbFluidSynthGainSlider.Enabled:=True;
  lbFluidSynthGainValue.Enabled:=True;
end;

procedure TModernProfileEditorMIDIFrame.SetFluidSynthBoxPath;
Var Cur: String;
begin
  Cur:=Trim(DeviceComboBox.Text);
  If SameText(Cur,'soundfont') then begin
    If FGame<>nil then FluidSynthPathBox.Text:=Trim(FGame.FluidSoundFont) else FluidSynthPathBox.Text:='';
  end else If SameText(Cur,'mt32') then begin
    If FGame<>nil then FluidSynthPathBox.Text:=Trim(FGame.MIDIMT32RomDir) else FluidSynthPathBox.Text:='';
  end else If SameText(Cur,'soundcanvas') or SameText(Cur,'sc55') then begin
    If FGame<>nil then FluidSynthPathBox.Text:=Trim(FGame.SoundCanvasRomDir) else FluidSynthPathBox.Text:='';
  end else
    FluidSynthPathBox.Text:='';
end;

procedure TModernProfileEditorMIDIFrame.InitGUI(var InitData : TModernProfileEditorInitData);
Var St : TStringList;
begin
  NoFlicker(TypeComboBox);
  NoFlicker(DeviceComboBox);
  NoFlicker(AdditionalSettingsEdit);
  NoFlicker(MIDISelectButton);
  NoFlicker(MIDISelectListBox);
  NoFlicker(MT32SettingsGroupBox);
  NoFlicker(MT32ModeComboBox);
  NoFlicker(MT32TimeComboBox);
  NoFlicker(MT32LevelComboBox);
  NoFlicker(MT32ModelComboBox);
  NoFlicker(FluidSynthGroupBox);
  NoFlicker(FluidSynthPathBox);
  NoFlicker(tbFluidSynthGainSlider);
  NoFlicker(lbFluidSynthGainValue);
  NoFlicker(SoundCanvasFilterCheckBox);
  NoFlicker(FluidsynthSettingsGroupBox);
  NoFlicker(FluidChorusComboBox);
  NoFlicker(FluidReverbComboBox);
  NoFlicker(FluidFilterComboBox);
  NoFlicker(FluidDriverComboBox);
  NoFlicker(comboMidiBase);
  NoFlicker(comboMidiIrq);
  NoFlicker(comboSampleRate);

  FMIDIDeviceConfOpt:=InitData.GameDB.ConfOpt.MIDIDevice;
  FMIDIDeviceStagingConfOpt:=InitData.GameDB.ConfOpt.MIDIDeviceStaging;
  FMIDIDeviceStagingOldConfOpt:=InitData.GameDB.ConfOpt.MIDIDeviceStagingOld;
  FMIDIDeviceXConfOpt:=InitData.GameDB.ConfOpt.MIDIDeviceX;
  FMIDIDevicePureConfOpt:=InitData.GameDB.ConfOpt.MIDIDevicePure;
  FMIDIDeviceRustConfOpt:=InitData.GameDB.ConfOpt.MIDIDeviceRust;
  FMIDIDeviceGeardoxConfOpt:=InitData.GameDB.ConfOpt.MIDIDeviceGeardox;
  FMT32ModelStagingConfOpt:=InitData.GameDB.ConfOpt.MT32ModelStaging;
  FMT32ModelXConfOpt:=InitData.GameDB.ConfOpt.MT32ModelX;
  FMT32ModelGeardoxConfOpt:=InitData.GameDB.ConfOpt.MT32ModelGeardox;
  FMPU401ConfOpt:=InitData.GameDB.ConfOpt.MPU401;
  FMPU401GeardoxConfOpt:=InitData.GameDB.ConfOpt.MPU401Geardox;
  FSoundCanvasModelStagingConfOpt:=InitData.GameDB.ConfOpt.SoundCanvasModelStaging;
  FSoundCanvasModelRustConfOpt:=InitData.GameDB.ConfOpt.SoundCanvasModelRust;
  FFluidChorusStagingConfOpt:=InitData.GameDB.ConfOpt.FluidChorusStaging;
  FFluidReverbStagingConfOpt:=InitData.GameDB.ConfOpt.FluidReverbStaging;
  FFluidFilterStagingConfOpt:=InitData.GameDB.ConfOpt.FluidFilterStaging;
  FFluidChorusXConfOpt:=InitData.GameDB.ConfOpt.FluidChorusX;
  FFluidReverbXConfOpt:=InitData.GameDB.ConfOpt.FluidReverbX;
  FFluidDriverXConfOpt:=InitData.GameDB.ConfOpt.FluidDriverX;
  FMIDIBaseConfOpt:=InitData.GameDB.ConfOpt.MIDIBaseX;
  FMIDIIRQConfOpt:=InitData.GameDB.ConfOpt.MIDIIRQX;
  FMIDISampleRateConfOpt:=InitData.GameDB.ConfOpt.MIDISampleRateX;
  InitData.OnShowFrame:=ShowFrame;
  InitData.OnInvalidate:=Invalidate;

  TypeLabel.Caption:=LanguageSetup.ProfileEditorSoundMIDIType;
  St:=ValueToList(FMPU401ConfOpt,';,'); try TypeComboBox.Items.AddStrings(St); finally St.Free; end;
  DeviceLabel.Caption:=LanguageSetup.ProfileEditorSoundMIDIDevice;
  LastMIDIDevice:='';
  AdditionalSettingsEdit.EditLabel.Caption:=LanguageSetup.ProfileEditorSoundMIDIConfigInfo;
  MIDISelectButton.Caption:=LanguageSetup.ProfileEditorSoundMIDIConfigButton;
  MIDISelectLabel1.Caption:=LanguageSetup.ProfileEditorSoundMIDIConfigButtonInfo;
  MIDISelectLabel2.Caption:=LanguageSetup.ProfileEditorSoundMIDIConfigIDInfo;
  AddDefaultValueHint(TypeComboBox);
  AddDefaultValueHint(DeviceComboBox);

  FluidSynthGroupBox.Caption:=LanguageSetup.ProfileEditorSoundMIDIFluidSynth;
  FluidSynthPathBox.EditLabel.Caption:=LanguageSetup.ProfileEditorSoundMIDIFluidSynthSoundfont;
  BtnFluidSynthPath.Hint:=LanguageSetup.ChooseFile;
  BtnFluidSynthPath.ShowHint:=True;
  BtnFluidSynthPath.OnClick:=BtnFluidSynthPathClick;

  { Min/Max come from the DFM (0..800); do not override here. }
  tbFluidSynthGainSlider.OnChange:=tbFluidSynthGainSliderChange;
  lbFluidSynthGainValue.ReadOnly:=True;
  lbFluidSynthGainValue.TabStop:=False;
  lbFluidSynthGainValue.Text:='';
  SoundCanvasFilterCheckBox.Caption:=LanguageSetup.ProfileEditorSoundMIDISoundCanvasFilter;
  SoundCanvasFilterCheckBox.Visible:=False;

  MT32SettingsGroupBox.Caption:=LanguageSetup.ProfileEditorSoundMIDIMT32;
  MT32ModeLabel.Caption:=LanguageSetup.ProfileEditorSoundMIDIMT32Mode;
  MT32TimeLabel.Caption:=LanguageSetup.ProfileEditorSoundMIDIMT32Time;
  MT32LevelLabel.Caption:=LanguageSetup.ProfileEditorSoundMIDIMT32Level;
  MT32ModelLabel.Caption:=LanguageSetup.ProfileEditorSoundMIDIMT32Model;
  FluidsynthSettingsGroupBox.Caption:=LanguageSetup.ProfileEditorSoundMIDIFluidSynthSettings;
  FluidChorusLabel.Caption:=LanguageSetup.ProfileEditorSoundMIDIFluidSynthChorus;
  FluidReverbLabel.Caption:=LanguageSetup.ProfileEditorSoundMIDIFluidSynthReverb;
  FluidFilterLabel.Caption:=LanguageSetup.ProfileEditorSoundMIDIFluidSynthFilter;
  FluidDriverLabel.Caption:=LanguageSetup.ProfileEditorSoundMIDIFluidSynthDriver;
  RebuildComboFromConfOpt(FluidChorusComboBox,FFluidChorusStagingConfOpt,'');
  RebuildComboFromConfOpt(FluidReverbComboBox,FFluidReverbStagingConfOpt,'');
  RebuildComboFromConfOpt(FluidFilterComboBox,FFluidFilterStagingConfOpt,'');
  RebuildComboFromConfOpt(FluidDriverComboBox,FFluidDriverXConfOpt,'');
  Label1.Caption:=LanguageSetup.ProfileEditorSoundMIDIPort;
  Label2.Caption:=LanguageSetup.ProfileEditorSoundMIDIIRQ;
  Label3.Caption:=LanguageSetup.ProfileEditorSoundMIDISampleRate;
  RebuildComboFromConfOpt(comboMidiBase,FMIDIBaseConfOpt,'');
  RebuildComboFromConfOpt(comboMidiIrq,FMIDIIRQConfOpt,'');
  RebuildComboFromConfOpt(comboSampleRate,FMIDISampleRateConfOpt,'');
  AddDefaultValueHint(comboMidiBase);
  AddDefaultValueHint(comboMidiIrq);
  AddDefaultValueHint(comboSampleRate);
  AddDefaultValueHint(FluidChorusComboBox);
  AddDefaultValueHint(FluidReverbComboBox);
  AddDefaultValueHint(FluidFilterComboBox);
  AddDefaultValueHint(FluidDriverComboBox);

  St:=ValueToList(InitData.GameDB.ConfOpt.MT32ReverbMode,';,');
  try
    MT32ModeComboBox.Items.Clear;
    MT32ModeComboBox.Items.AddStrings(St);
  finally
    St.Free;
  end;

  St:=ValueToList(InitData.GameDB.ConfOpt.MT32ReverbTime,';,');
  try
    MT32TimeComboBox.Items.Clear;
    MT32TimeComboBox.Items.AddStrings(St);
  finally
    St.Free;
  end;

  St:=ValueToList(InitData.GameDB.ConfOpt.MT32ReverbLevel,';,');
  try
    MT32LevelComboBox.Items.Clear;
    MT32LevelComboBox.Items.AddStrings(St);
  finally
    St.Free;
  end;

  FluidSynthGroupBox.Visible:=False;
  MT32SettingsGroupBox.Visible:=False;
  FluidsynthSettingsGroupBox.Visible:=False;

  HelpContext:=ID_ProfileEditSoundMIDI;
end;

Procedure SetComboBox(const ComboBox : TComboBox; const Value : String; const Default : Integer); overload;
Var S : String;
    I : Integer;
begin
  ComboBox.ItemIndex:=Default;
  S:=Trim(ExtUpperCase(Value));
  For I:=0 to ComboBox.Items.Count-1 do If Trim(ExtUpperCase(ComboBox.Items[I]))=S then begin
    ComboBox.ItemIndex:=I; break;
  end;
end;

procedure TModernProfileEditorMIDIFrame.tbFluidSynthGainSliderChange(Sender: TObject);
begin
  If FUpdatingFluidGainUI then Exit;
  lbFluidSynthGainValue.Text:=FormatFluidGainDisplay(tbFluidSynthGainSlider.Position);
  FTempGame.MIDIDeviceGainValue:=IntToStr(tbFluidSynthGainSlider.Position);
end;

Procedure SetComboBox(const ComboBox : TComboBox; const Value : String; const Default : String); overload;
begin
  SetComboBox(ComboBox,Default,0);
  SetComboBox(ComboBox,Value,ComboBox.ItemIndex);
end;

procedure TModernProfileEditorMIDIFrame.SetGame(const Game: TGame; const LoadFromTemplate: Boolean);
begin
  FGame:=Game;
  FLoadedMIDIType:=Trim(Game.MIDIType);
  If Game.IsGeardox then
    ReloadComboFromConfOpt(TypeComboBox,FMPU401GeardoxConfOpt,False,FLoadedMIDIType)
  else
    SetComboBox(TypeComboBox,Game.MIDIType,'intelligent');
  LastMIDIDevice:=Game.MIDIDevice;

  FLoadedMT32Model:=Trim(Game.MIDIMT32Model);
  If FLoadedMT32Model='' then FLoadedMT32Model:='auto';
  FLoadedSoundCanvasModel:=Trim(Game.SoundCanvasModel);
  If FLoadedSoundCanvasModel='' then FLoadedSoundCanvasModel:='auto';
  SoundCanvasFilterCheckBox.Checked:=Game.SoundCanvasFilter;

  ApplyMIDIDeviceList;
  AdditionalSettingsEdit.Text:=Game.MIDIConfig;

  MT32ModeComboBox.ItemIndex:=Max(0,MT32ModeComboBox.Items.IndexOf(Game.MIDIMT32Mode));
  MT32TimeComboBox.ItemIndex:=Max(0,MT32TimeComboBox.Items.IndexOf(Game.MIDIMT32Time));
  MT32LevelComboBox.ItemIndex:=Max(0,MT32LevelComboBox.Items.IndexOf(Game.MIDIMT32Level));

  LoadFluidGainUI(Trim(Game.MIDIDeviceGainValue));
  FTempGame.MIDIDeviceGainValue:='';
  FLoadedFluidChorus:=Trim(Game.FluidChorus);
  FLoadedFluidReverb:=Trim(Game.FluidReverb);
  FLoadedFluidFilter:=Trim(Game.FluidFilter);
  FLoadedFluidDriver:=Trim(Game.FluidDriver);
  FLoadedMIDIBase:=Trim(Game.MIDIBase);
  FLoadedMIDIIRQ:=Trim(Game.MIDIIRQ);
  FLoadedMIDISampleRate:=Trim(Game.MIDISampleRate);

  DeviceComboBoxChange(self);
end;

procedure TModernProfileEditorMIDIFrame.DeviceComboBoxChange(Sender: TObject);
begin
  DeviceComboBoxChange(Sender,True);
end;

procedure TModernProfileEditorMIDIFrame.DeviceComboBoxChange(Sender: TObject; UpdatePath: Boolean);
Var Cur: String;
    Kind: TDOSBoxKind;
    ShowFS, IsSC: Boolean;
begin
  Cur:=Trim(DeviceComboBox.Text);
  LastMIDIDevice:=Cur;
  Kind:=GetSelectedDosBoxKind;
  IsSC:=SameText(Cur,'soundcanvas') or SameText(Cur,'sc55');
  ShowFS:=SameText(Cur,'soundfont') and (Kind in [dbkStaging,dbkX]);

  MT32SettingsGroupBox.Visible:=SameText(Cur,'mt32') or IsSC;
  FluidsynthSettingsGroupBox.Visible:=ShowFS;
  If not ShowFS then begin
    SetComboNoSelect(FluidChorusComboBox);
    SetComboNoSelect(FluidReverbComboBox);
    SetComboNoSelect(FluidFilterComboBox);
    SetComboNoSelect(FluidDriverComboBox);
  end else begin
    FluidChorusComboBox.Enabled:=True;
    FluidReverbComboBox.Enabled:=True;
    FluidChorusLabel.Enabled:=True;
    FluidReverbLabel.Enabled:=True;
    FluidFilterComboBox.Enabled:=Kind=dbkStaging;
    FluidFilterLabel.Enabled:=Kind=dbkStaging;
    FluidDriverComboBox.Enabled:=Kind=dbkX;
    FluidDriverLabel.Enabled:=Kind=dbkX;
    If Kind<>dbkStaging then SetComboNoSelect(FluidFilterComboBox);
    If Kind<>dbkX then SetComboNoSelect(FluidDriverComboBox);
  end;
  comboMidiBase.Enabled:=Kind=dbkX;
  comboMidiIrq.Enabled:=Kind=dbkX;
  comboSampleRate.Enabled:=Kind=dbkX;
  Label1.Enabled:=Kind=dbkX;
  Label2.Enabled:=Kind=dbkX;
  Label3.Enabled:=Kind=dbkX;
  If Kind=dbkX then begin
    If comboMidiBase.ItemIndex<0 then SelectComboValue(comboMidiBase,'330');
    If comboMidiIrq.ItemIndex<0 then SelectComboValue(comboMidiIrq,'9');
    If comboSampleRate.ItemIndex<0 then SelectComboValue(comboSampleRate,'48000');
  end else begin
    SelectComboValue(comboMidiBase,'330');
    SelectComboValue(comboMidiIrq,'9');
    If Kind=dbkStaging then
      SelectComboValue(comboSampleRate,'48000')
    else
      SelectComboValue(comboSampleRate,'44100');
  end;
  If not SameText(Cur,'soundfont') and not SameText(Cur,'mt32') and not IsSC then
    ClearFluidSynthUI;
  If SameText(Cur,'mt32') or IsSC then
    ApplyMT32ModelList;
  ApplyFluidSynthPathVisibility;
  If UpdatePath then
    SetFluidSynthBoxPath;
end;

procedure TModernProfileEditorMIDIFrame.BtnFluidSynthPathClick(Sender: TObject);
Var S: String;
    OD: TOpenDialog;
begin
  S:=Trim(FluidSynthPathBox.Text);
  If S='' then S:=PrgSetup.BaseDir else S:=MakeAbsPath(S,PrgSetup.BaseDir);

  If SameText(Trim(DeviceComboBox.Text),'mt32') or SameText(Trim(DeviceComboBox.Text),'soundcanvas') or SameText(Trim(DeviceComboBox.Text),'sc55') then begin
    If not DirectoryExists(S) then
      If DirectoryExists(ExtractFilePath(S)) then S:=ExtractFilePath(S) else S:=PrgSetup.BaseDir;
    If not SelectDirectory(Handle,LanguageSetup.ChooseFolder,S) then exit;
    S:=MakeAbsPath(IncludeTrailingPathDelimiter(S),PrgSetup.BaseDir);
    If S='' then exit;
    FluidSynthPathBox.Text:=S;
    If SameText(Trim(DeviceComboBox.Text),'mt32') then
      PopulatePureMT32Models
    else If GetSelectedDosBoxKind=dbkPure then
      PopulatePureSC55Models;
    exit;
  end;

  OD:=TOpenDialog.Create(Self);
  try
    OD.Title:=LanguageSetup.ChooseFile;
    OD.DefaultExt:='sf2';
    OD.Filter:='SoundFont (*.sf2;*.sf3)|*.sf2;*.sf3|All files (*.*)|*.*';
    OD.Options:=OD.Options+[ofFileMustExist,ofPathMustExist,ofHideReadOnly];
    If FileExists(S) then begin
      OD.InitialDir:=ExtractFilePath(S);
      OD.FileName:=ExtractFileName(S);
    end else If DirectoryExists(S) then
      OD.InitialDir:=S
    else If DirectoryExists(ExtractFilePath(S)) then
      OD.InitialDir:=ExtractFilePath(S)
    else
      OD.InitialDir:=PrgSetup.BaseDir;
    if not OD.Execute then exit;
    S:=MakeAbsPath(OD.FileName,PrgSetup.BaseDir);
    If S='' then exit;
    FluidSynthPathBox.Text:=S;
  finally
    OD.Free;
  end;
end;

procedure TModernProfileEditorMIDIFrame.FluidSynthPathBoxChange(Sender: TObject);
Var Root: String;
begin
  If GetSelectedDosBoxKind<>dbkPure then exit;
  If SameText(Trim(DeviceComboBox.Text),'mt32') then begin
    Root:=Trim(FluidSynthPathBox.Text);
    If Root='' then exit;
    Root:=IncludeTrailingPathDelimiter(MakeAbsPath(Root,PrgSetup.BaseDir));
    If not DirectoryExists(Root) then exit;
    PopulatePureMT32Models;
  end else If SameText(Trim(DeviceComboBox.Text),'soundcanvas') then begin
    Root:=Trim(FluidSynthPathBox.Text);
    If Root='' then exit;
    Root:=IncludeTrailingPathDelimiter(MakeAbsPath(Root,PrgSetup.BaseDir));
    If not DirectoryExists(Root) then exit;
    PopulatePureSC55Models;
  end;
end;

procedure TModernProfileEditorMIDIFrame.GetGame(const Game: TGame);
Var PathNow: String;
    Kind: TDOSBoxKind;
    IsFS, IsMT, IsSC: Boolean;
begin
  If TypeComboBox.ItemIndex>=0 then
    Game.MIDIType:=TypeComboBox.Text;
  If DeviceComboBox.ItemIndex>=0 then
    Game.MIDIDevice:=DeviceComboBox.Text;
  Game.MIDIConfig:=AdditionalSettingsEdit.Text;

  IsFS:=(DeviceComboBox.ItemIndex>=0) and SameText(Trim(DeviceComboBox.Text),'soundfont');
  IsMT:=(DeviceComboBox.ItemIndex>=0) and SameText(Trim(DeviceComboBox.Text),'mt32');
  IsSC:=(DeviceComboBox.ItemIndex>=0) and (SameText(Trim(DeviceComboBox.Text),'soundcanvas') or SameText(Trim(DeviceComboBox.Text),'sc55'));
  PathNow:=Trim(FluidSynthPathBox.Text);
  Kind:=GetSelectedDosBoxKind;

  If (IsFS or IsMT or IsSC) and (Trim(FTempGame.MIDIDeviceGainValue)<>'') then
    Game.MIDIDeviceGainValue:=IntToStr(tbFluidSynthGainSlider.Position);

  If (Kind in [dbkStaging,dbkX,dbkPure,dbkRust,dbkGeardox]) and IsFS then
    Game.FluidSoundFont:=PathNow;
  If IsFS and (Kind in [dbkStaging,dbkX]) then begin
    If FluidChorusComboBox.ItemIndex>=0 then
      Game.FluidChorus:=FluidChorusComboBox.Text;
    If FluidReverbComboBox.ItemIndex>=0 then
      Game.FluidReverb:=FluidReverbComboBox.Text;
    If (Kind=dbkStaging) and (FluidFilterComboBox.ItemIndex>=0) then
      Game.FluidFilter:=FluidFilterComboBox.Text;
    If (Kind=dbkX) and (FluidDriverComboBox.ItemIndex>=0) then
      Game.FluidDriver:=FluidDriverComboBox.Text;
  end;
  If Kind=dbkX then begin
    If comboMidiBase.ItemIndex>=0 then
      Game.MIDIBase:=comboMidiBase.Text;
    If comboMidiIrq.ItemIndex>=0 then
      Game.MIDIIRQ:=comboMidiIrq.Text;
    If comboSampleRate.ItemIndex>=0 then
      Game.MIDISampleRate:=comboSampleRate.Text;
  end;

  If IsSC then begin
    If Kind=dbkStaging then begin
      If MT32ModelComboBox.ItemIndex>=0 then begin
        Game.SoundCanvasModel:=MT32ModelComboBox.Text;
        FLoadedSoundCanvasModel:=Game.SoundCanvasModel;
      end;
      Game.SoundCanvasRomDir:=PathNow;
      Game.SoundCanvasFilter:=SoundCanvasFilterCheckBox.Checked;
    end else If Kind in [dbkPure,dbkRust] then begin
      If MT32ModelComboBox.ItemIndex>=0 then begin
        Game.SoundCanvasModel:=MT32ModelComboBox.Text;
        FLoadedSoundCanvasModel:=Game.SoundCanvasModel;
      end;
      Game.SoundCanvasRomDir:=PathNow;
    end;
  end;

  If IsMT then begin
    If Kind in [dbkStandard,dbkX] then begin
      Game.MIDIMT32Mode:=MT32ModeComboBox.Text;
      Game.MIDIMT32Time:=MT32TimeComboBox.Text;
      Game.MIDIMT32Level:=MT32LevelComboBox.Text;
    end;
    If Kind in [dbkStaging,dbkX,dbkPure,dbkRust,dbkGeardox] then begin
      If MT32ModelComboBox.ItemIndex>=0 then begin
        Game.MIDIMT32Model:=MT32ModelComboBox.Text;
        FLoadedMT32Model:=Game.MIDIMT32Model;
      end;
    end;
    If Kind in [dbkStaging,dbkX,dbkPure,dbkRust,dbkGeardox] then
      Game.MIDIMT32RomDir:=PathNow;
  end;
end;

procedure TModernProfileEditorMIDIFrame.MIDISelectButtonClick(Sender: TObject);
Var St : TStringList;
    I : Integer;
begin
  St:=GetMIDIDevices;
  try
    MIDISelectListBox.Visible:=(St.Count>0);
    MIDISelectLabel2.Visible:=(St.Count>0);
    MIDISelectListBox.Items.BeginUpdate;
    try
      MIDISelectListBox.Items.Clear;
      { Keep Objects = device id (AddStrings is not enough on all TStrings). }
      For I:=0 to St.Count-1 do
        MIDISelectListBox.Items.AddObject(St[I],St.Objects[I]);
    finally
      MIDISelectListBox.Items.EndUpdate;
    end;
  finally
    St.Free;
  end;
end;

procedure TModernProfileEditorMIDIFrame.MIDISelectListBoxClick(Sender: TObject);
begin
  If MIDISelectListBox.ItemIndex<0 then exit;
  { Store numeric WinMM/DOSBox device id in the profile, not the display name. }
  If GetSelectedDosBoxKind=dbkGeardox then
    AdditionalSettingsEdit.Text:=ExtractDeviceNameFromListEntry(MIDISelectListBox.Items[MIDISelectListBox.ItemIndex])
  else
    AdditionalSettingsEdit.Text:=IntToStr(Integer(MIDISelectListBox.Items.Objects[MIDISelectListBox.ItemIndex]));
end;

end.
