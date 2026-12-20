unit ModernProfileEditorSoundBlasterFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Spin, ExtCtrls, Buttons, Vcl.Mask, GameDBUnit, ModernProfileEditorFormUnit, PrgConsts;

type
  TModernProfileEditorSoundBlasterFrame = class(TFrame, IModernProfileEditorFrame)
    TypeLabel: TLabel;
    TypeComboBox: TComboBox;
    AddressComboBox: TComboBox;
    AddressLabel: TLabel;
    InterruptComboBox: TComboBox;
    InterruptLabel: TLabel;
    DMAComboBox: TComboBox;
    DMALabel: TLabel;
    HDMAComboBox: TComboBox;
    HDMALabel: TLabel;
    OplModeComboBox: TComboBox;
    OplModeLabel: TLabel;
    OplSampleRateComboBox: TComboBox;
    OplSampleRateLabel: TLabel;
    OplEmuComboBox: TComboBox;
    OplEmuLabel: TLabel;
    FilterLabel: TLabel;
    FilterComboBox: TComboBox;
    FilterAlwaysOnCheckBox: TCheckBox;
    WarmupLabel: TLabel;
    WarmupEdit: TSpinEdit;
    emu8kSettings: TGroupBox;
    AWE32MemSizeLabel: TLabel;
    AWE32MemSizeComboBox: TComboBox;
    AWE32RomFileEdit: TLabeledEdit;
    AWE32RomFileButton: TSpeedButton;
    sbFeatures: TGroupBox;
    UseMixerCheckBox: TCheckBox;
    ActivateCMSCheckBox: TCheckBox;
    GoldplayCheckBox: TCheckBox;
    AdlibGoldSurroundCheckBox: TCheckBox;
    procedure TypeComboBoxChange(Sender: TObject);
    procedure OplModeComboBoxChange(Sender: TObject);
    procedure AWE32RomFileButtonClick(Sender: TObject);
  private
    { Private-Deklarationen }
    FTempGame : TGame;
    FSblasterConfOpt, FSblasterStagingConfOpt, FSblasterXConfOpt, FSblasterRustConfOpt, FSblasterGeardoxConfOpt : String;
    FSBBaseConfOpt, FSBBaseRustConfOpt, FIRQConfOpt, FIRQRustConfOpt, FIRQGeardoxConfOpt : String;
    FDMAConfOpt, FDMARustConfOpt, FDMAGeardoxConfOpt, FHDMAConfOpt, FHDMARustConfOpt : String;
    FOplmodeConfOpt, FOplmodeStagingConfOpt, FOplmodeXConfOpt, FOplmodeRustConfOpt : String;
    FOplEmuConfOpt, FOplEmuXConfOpt, FOplEmuPureConfOpt : String;
    FSBFilterStagingConfOpt, FSBFilterRustConfOpt, FAWE32MemSizeConfOpt, FAWE32MemSizeRustConfOpt : String;
    FLoadedSBType, FLoadedSBBase, FLoadedSBIRQ, FLoadedSBDMA, FLoadedSBHDMA : String;
    FLoadedOplMode, FLoadedOplEmu, FLoadedSBFilter, FLoadedAWE32MemSize : String;
    function GetSelectedDosBoxKind : TDOSBoxKind;
    procedure ApplyLists;
    procedure ApplyVisibility;
    procedure ShowFrame(Sender : TObject);
    procedure Invalidate(Sender : TObject);
  public
    { Public-Deklarationen }
    Constructor Create(AOwner : TComponent); override;
    Procedure InitGUI(var InitData : TModernProfileEditorInitData);
    Procedure SetGame(const Game : TGame; const LoadFromTemplate : Boolean);
    Procedure GetGame(const Game : TGame);
  end;

implementation

uses VistaToolsUnit, LanguageSetupUnit, CommonHelpers, HelpConsts, PrgSetupUnit;

{$R *.dfm}

{ TModernProfileEditorSoundBlasterFrame }

constructor TModernProfileEditorSoundBlasterFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTempGame:=TModernProfileEditorForm(AOwner).TempGame;
end;

procedure TModernProfileEditorSoundBlasterFrame.InitGUI(var InitData : TModernProfileEditorInitData);
Var St : TStringList;
begin
  NoFlicker(TypeComboBox);
  NoFlicker(AddressComboBox);
  NoFlicker(InterruptComboBox);
  NoFlicker(DMAComboBox);
  NoFlicker(HDMAComboBox);
  NoFlicker(OplModeComboBox);
  NoFlicker(OplEmuComboBox);
  NoFlicker(OplSampleRateComboBox);
  NoFlicker(UseMixerCheckBox);
  NoFlicker(ActivateCMSCheckBox);
  NoFlicker(GoldplayCheckBox);
  NoFlicker(AdlibGoldSurroundCheckBox);
  NoFlicker(FilterComboBox);
  NoFlicker(FilterAlwaysOnCheckBox);
  NoFlicker(WarmupEdit);
  NoFlicker(emu8kSettings);
  NoFlicker(sbFeatures);
  NoFlicker(AWE32MemSizeComboBox);
  NoFlicker(AWE32RomFileEdit);

  FSblasterConfOpt:=InitData.GameDB.ConfOpt.Sblaster;
  FSblasterStagingConfOpt:=InitData.GameDB.ConfOpt.SblasterStaging;
  FSblasterXConfOpt:=InitData.GameDB.ConfOpt.SblasterX;
  FSblasterRustConfOpt:=InitData.GameDB.ConfOpt.SblasterRust;
  FSblasterGeardoxConfOpt:=InitData.GameDB.ConfOpt.SblasterGeardox;
  FSBBaseConfOpt:=InitData.GameDB.ConfOpt.SBBase;
  FSBBaseRustConfOpt:=InitData.GameDB.ConfOpt.SBBaseRust;
  FIRQConfOpt:=InitData.GameDB.ConfOpt.IRQ;
  FIRQRustConfOpt:=InitData.GameDB.ConfOpt.IRQRust;
  FIRQGeardoxConfOpt:=InitData.GameDB.ConfOpt.IRQGeardox;
  FDMAConfOpt:=InitData.GameDB.ConfOpt.DMA;
  FDMARustConfOpt:=InitData.GameDB.ConfOpt.DMARust;
  FDMAGeardoxConfOpt:=InitData.GameDB.ConfOpt.DMAGeardox;
  FHDMAConfOpt:=InitData.GameDB.ConfOpt.HDMA;
  FHDMARustConfOpt:=InitData.GameDB.ConfOpt.HDMARust;
  FOplmodeConfOpt:=InitData.GameDB.ConfOpt.Oplmode;
  FOplmodeStagingConfOpt:=InitData.GameDB.ConfOpt.OplmodeStaging;
  FOplmodeXConfOpt:=InitData.GameDB.ConfOpt.OplmodeX;
  FOplmodeRustConfOpt:=InitData.GameDB.ConfOpt.OplmodeRust;
  FOplEmuConfOpt:=InitData.GameDB.ConfOpt.OplEmu;
  FOplEmuXConfOpt:=InitData.GameDB.ConfOpt.OplEmuX;
  FOplEmuPureConfOpt:=InitData.GameDB.ConfOpt.OplEmuPure;
  FSBFilterStagingConfOpt:=InitData.GameDB.ConfOpt.SBFilterStaging;
  FSBFilterRustConfOpt:=InitData.GameDB.ConfOpt.SBFilterRust;
  FAWE32MemSizeConfOpt:=InitData.GameDB.ConfOpt.AWE32MemSize;
  FAWE32MemSizeRustConfOpt:=InitData.GameDB.ConfOpt.AWE32MemSizeRust;
  InitData.OnShowFrame:=ShowFrame;
  InitData.OnInvalidate:=Invalidate;

  TypeLabel.Caption:=LanguageSetup.ProfileEditorSoundSBType;
  AddressLabel.Caption:=LanguageSetup.ProfileEditorSoundSBAddress;
  RebuildComboFromConfOpt(AddressComboBox,FSBBaseConfOpt,'');
  InterruptLabel.Caption:=LanguageSetup.ProfileEditorSoundSBIRQ;
  RebuildComboFromConfOpt(InterruptComboBox,FIRQConfOpt,'');
  DMALabel.Caption:=LanguageSetup.ProfileEditorSoundSBDMA;
  RebuildComboFromConfOpt(DMAComboBox,FDMAConfOpt,'');
  HDMALabel.Caption:=LanguageSetup.ProfileEditorSoundSBHDMA;
  RebuildComboFromConfOpt(HDMAComboBox,FHDMAConfOpt,'');
  OplModeLabel.Caption:=LanguageSetup.ProfileEditorSoundSBOplMode;
  OplEmuLabel.Caption:=LanguageSetup.GameOplemu;
  OplSampleRateLabel.Caption:=LanguageSetup.ProfileEditorSoundSBOplRate;
  St:=ValueToList(InitData.GameDB.ConfOpt.OPLRate,';,'); try OplSampleRateComboBox.Items.AddStrings(St); finally St.Free; end;
  sbFeatures.Caption:=LanguageSetup.ProfileEditorSoundSBExtraFeatures;
  UseMixerCheckBox.Caption:=LanguageSetup.ProfileEditorSoundSBUseMixer;
  ActivateCMSCheckBox.Caption:=LanguageSetup.ProfileEditorSoundSBCMS;
  GoldplayCheckBox.Caption:=LanguageSetup.ProfileEditorSoundSBGoldplay;
  AdlibGoldSurroundCheckBox.Caption:=LanguageSetup.ProfileEditorSoundSBAdlibGoldSurround;
  FilterLabel.Caption:=LanguageSetup.ProfileEditorSoundSBFilter;
  FilterAlwaysOnCheckBox.Caption:=LanguageSetup.ProfileEditorSoundSBFilterAlwaysOn;
  WarmupLabel.Caption:=LanguageSetup.ProfileEditorSoundSBWarmup;
  emu8kSettings.Caption:=LanguageSetup.ProfileEditorSoundSBAWE32Settings;
  AWE32MemSizeLabel.Caption:=LanguageSetup.ProfileEditorSoundSBAWE32MemSize;
  AWE32RomFileEdit.EditLabel.Caption:=LanguageSetup.ProfileEditorSoundSBAWE32RomFile;
  AWE32RomFileButton.Hint:=LanguageSetup.ChooseFile;
  RebuildComboFromConfOpt(AWE32MemSizeComboBox,FAWE32MemSizeConfOpt,'');

  AddDefaultValueHint(TypeComboBox);
  AddDefaultValueHint(AddressComboBox);
  AddDefaultValueHint(InterruptComboBox);
  AddDefaultValueHint(DMAComboBox);
  AddDefaultValueHint(HDMAComboBox);
  AddDefaultValueHint(OplModeComboBox);
  AddDefaultValueHint(OplEmuComboBox);
  AddDefaultValueHint(OplSampleRateComboBox);
  AddDefaultValueHint(FilterComboBox);
  AddDefaultValueHint(AWE32MemSizeComboBox);

  HelpContext:=ID_ProfileEditSoundSoundBlaster;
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

Procedure SetComboBox(const ComboBox : TComboBox; const Value : String; const Default : String); overload;
begin
  SetComboBox(ComboBox,Default,0);
  SetComboBox(ComboBox,Value,ComboBox.ItemIndex);
end;

function TModernProfileEditorSoundBlasterFrame.GetSelectedDosBoxKind: TDOSBoxKind;
begin
  Result:=FTempGame.DosBoxKind;
end;

procedure TModernProfileEditorSoundBlasterFrame.ApplyLists;
Var Kind : TDOSBoxKind;
    TypeList, ModeList, EmuList, BaseList, IRQList, DMAList, HDMAList : String;
begin
  Kind:=GetSelectedDosBoxKind;
  Case Kind of
    dbkStaging: TypeList:=FSblasterStagingConfOpt;
    dbkX:       TypeList:=FSblasterXConfOpt;
    dbkRust:    TypeList:=FSblasterRustConfOpt;
    dbkGeardox: TypeList:=FSblasterGeardoxConfOpt;
    else        TypeList:=FSblasterConfOpt;
  end;
  Case Kind of
    dbkStaging: ModeList:=FOplmodeStagingConfOpt;
    dbkX:       ModeList:=FOplmodeXConfOpt;
    dbkRust:    ModeList:=FOplmodeRustConfOpt;
    else        ModeList:=FOplmodeConfOpt;
  end;
  Case Kind of
    dbkX:    EmuList:=FOplEmuXConfOpt;
    dbkPure: EmuList:=FOplEmuPureConfOpt;
    else     EmuList:=FOplEmuConfOpt;
  end;
  If Kind=dbkGeardox then begin
    BaseList:=FSBBaseConfOpt;
    IRQList:=FIRQGeardoxConfOpt;
    DMAList:=FDMAGeardoxConfOpt;
    HDMAList:=FHDMAConfOpt;
  end else If Kind=dbkRust then begin
    BaseList:=FSBBaseRustConfOpt;
    IRQList:=FIRQRustConfOpt;
    DMAList:=FDMARustConfOpt;
    HDMAList:=FHDMARustConfOpt;
  end else begin
    BaseList:=FSBBaseConfOpt;
    IRQList:=FIRQConfOpt;
    DMAList:=FDMAConfOpt;
    HDMAList:=FHDMAConfOpt;
  end;
  ReloadComboFromConfOpt(TypeComboBox,TypeList,True,FLoadedSBType);
  ReloadComboFromConfOpt(AddressComboBox,BaseList,True,FLoadedSBBase);
  ReloadComboFromConfOpt(InterruptComboBox,IRQList,True,FLoadedSBIRQ);
  ReloadComboFromConfOpt(DMAComboBox,DMAList,True,FLoadedSBDMA);
  ReloadComboFromConfOpt(HDMAComboBox,HDMAList,True,FLoadedSBHDMA);
  ReloadComboFromConfOpt(OplModeComboBox,ModeList,True,FLoadedOplMode);
  ReloadComboFromConfOpt(OplEmuComboBox,EmuList,True,FLoadedOplEmu);
end;

procedure TModernProfileEditorSoundBlasterFrame.ApplyVisibility;
Var Staging, DBX, Rust, Geardox, ShowOplExtras, ShowCMS, ShowGoldplay, ShowFilter : Boolean;
begin
  Staging:=FTempGame.IsStaging;
  DBX:=FTempGame.IsDBX;
  Rust:=FTempGame.IsRustDOS;
  Geardox:=FTempGame.IsGeardox;
  AddressLabel.Enabled:=not Geardox;
  AddressComboBox.Enabled:=not Geardox;
  HDMALabel.Enabled:=not Geardox;
  HDMAComboBox.Enabled:=not Geardox;
  ShowOplExtras:=(not Staging) and (not Rust);
  ShowCMS:=Staging or DBX or Rust;
  ShowGoldplay:=DBX;
  ShowFilter:=Staging or Rust;
  OplEmuLabel.Visible:=ShowOplExtras;
  OplEmuComboBox.Visible:=ShowOplExtras;
  OplSampleRateLabel.Visible:=ShowOplExtras;
  OplSampleRateComboBox.Visible:=ShowOplExtras;
  UseMixerCheckBox.Enabled:=not Rust;
  ActivateCMSCheckBox.Visible:=ShowCMS;
  GoldplayCheckBox.Enabled:=ShowGoldplay;
  FilterLabel.Visible:=ShowFilter;
  FilterComboBox.Visible:=ShowFilter;
  FilterAlwaysOnCheckBox.Visible:=Staging;
  WarmupLabel.Visible:=Staging;
  WarmupEdit.Visible:=Staging;
  emu8kSettings.Visible:=SameText(Trim(TypeComboBox.Text),'awe32');
  If not ShowFilter then SetComboNoSelect(FilterComboBox);
  AdlibGoldSurroundCheckBox.Enabled:=Rust and SameText(Trim(OplModeComboBox.Text),'opl3gold');
end;

procedure TModernProfileEditorSoundBlasterFrame.OplModeComboBoxChange(Sender: TObject);
begin
  ApplyVisibility;
end;

procedure TModernProfileEditorSoundBlasterFrame.TypeComboBoxChange(Sender: TObject);
begin
  ApplyVisibility;
end;

procedure TModernProfileEditorSoundBlasterFrame.ShowFrame(Sender: TObject);
begin
  ApplyLists;
  If FTempGame.IsRustDOS then begin
    ReloadComboFromConfOpt(FilterComboBox,FSBFilterRustConfOpt,True,FLoadedSBFilter);
    ReloadComboFromConfOpt(AWE32MemSizeComboBox,FAWE32MemSizeRustConfOpt,True,FLoadedAWE32MemSize);
  end else begin
    ReloadComboFromConfOpt(FilterComboBox,FSBFilterStagingConfOpt,True,FLoadedSBFilter);
    ReloadComboFromConfOpt(AWE32MemSizeComboBox,FAWE32MemSizeConfOpt,True,FLoadedAWE32MemSize);
  end;
  ApplyVisibility;
end;

procedure TModernProfileEditorSoundBlasterFrame.Invalidate(Sender: TObject);
begin
  TypeComboBox.ItemIndex:=-1;
  AddressComboBox.ItemIndex:=-1;
  InterruptComboBox.ItemIndex:=-1;
  DMAComboBox.ItemIndex:=-1;
  HDMAComboBox.ItemIndex:=-1;
  OplModeComboBox.ItemIndex:=-1;
  OplEmuComboBox.ItemIndex:=-1;
  FilterComboBox.ItemIndex:=-1;
  AWE32MemSizeComboBox.ItemIndex:=-1;
end;

procedure TModernProfileEditorSoundBlasterFrame.SetGame(const Game: TGame; const LoadFromTemplate: Boolean);
begin
  FLoadedSBType:=Game.SBType;
  FLoadedSBBase:=Trim(Game.SBBase);
  FLoadedSBIRQ:=IntToStr(Game.SBIRQ);
  FLoadedSBDMA:=IntToStr(Game.SBDMA);
  FLoadedSBHDMA:=IntToStr(Game.SBHDMA);
  FLoadedOplMode:=Game.SBOplMode;
  FLoadedOplEmu:=Game.SBOplEmu;
  FLoadedSBFilter:=Game.SBFilter;
  SetComboBox(OplSampleRateComboBox,IntToStr(Game.SBOplRate),'22050');
  UseMixerCheckBox.Checked:=Game.SBMixer;
  ActivateCMSCheckBox.Checked:=Game.SBCMS;
  GoldplayCheckBox.Checked:=Game.SBGoldplay;
  AdlibGoldSurroundCheckBox.Checked:=Game.SBAdlibGoldSurround;
  FilterAlwaysOnCheckBox.Checked:=Game.SBFilterAlwaysOn;
  WarmupEdit.Value:=Game.SBWarmup;
  FLoadedAWE32MemSize:=Trim(Game.AWE32MemorySize);
  AWE32RomFileEdit.Text:=Game.AWE32RomFile;
  ShowFrame(nil);
end;

procedure TModernProfileEditorSoundBlasterFrame.GetGame(const Game: TGame);
begin
  If TypeComboBox.ItemIndex>=0 then
    Game.SBType:=TypeComboBox.Text;
  If AddressComboBox.ItemIndex>=0 then
    try Game.SBBase:=AddressComboBox.Text; except end;
  If InterruptComboBox.ItemIndex>=0 then
    try Game.SBIRQ:=StrToInt(InterruptComboBox.Text); except end;
  If DMAComboBox.ItemIndex>=0 then
    try Game.SBDMA:=StrToInt(DMAComboBox.Text); except end;
  If HDMAComboBox.ItemIndex>=0 then
    try Game.SBHDMA:=StrToInt(HDMAComboBox.Text); except end;
  If OplModeComboBox.ItemIndex>=0 then
    Game.SBOplMode:=OplModeComboBox.Text;
  If (not FTempGame.IsStaging) and (not FTempGame.IsRustDOS) then begin
    If OplEmuComboBox.ItemIndex>=0 then
      Game.SBOplEmu:=OplEmuComboBox.Text;
    If OplSampleRateComboBox.ItemIndex>=0 then
      try Game.SBOplRate:=StrToInt(OplSampleRateComboBox.Text); except end;
  end;
  If not FTempGame.IsRustDOS then
    Game.SBMixer:=UseMixerCheckBox.Checked;
  If FTempGame.IsStaging or FTempGame.IsDBX or FTempGame.IsRustDOS then
    Game.SBCMS:=ActivateCMSCheckBox.Checked;
  If GoldplayCheckBox.Enabled then
    Game.SBGoldplay:=GoldplayCheckBox.Checked;
  If AdlibGoldSurroundCheckBox.Enabled then
    Game.SBAdlibGoldSurround:=AdlibGoldSurroundCheckBox.Checked;
  If FTempGame.IsStaging or FTempGame.IsRustDOS then begin
    If FilterComboBox.ItemIndex>=0 then
      Game.SBFilter:=FilterComboBox.Text;
  end;
  If FTempGame.IsStaging then begin
    Game.SBFilterAlwaysOn:=FilterAlwaysOnCheckBox.Checked;
    Game.SBWarmup:=WarmupEdit.Value;
  end;
  If AWE32MemSizeComboBox.ItemIndex>=0 then
    Game.AWE32MemorySize:=AWE32MemSizeComboBox.Text;
  Game.AWE32RomFile:=Trim(AWE32RomFileEdit.Text);
end;

procedure TModernProfileEditorSoundBlasterFrame.AWE32RomFileButtonClick(Sender: TObject);
Var S: String;
    OD: TOpenDialog;
begin
  S:=Trim(AWE32RomFileEdit.Text);
  If S='' then S:=PrgSetup.BaseDir else S:=MakeAbsPath(S,PrgSetup.BaseDir);
  OD:=TOpenDialog.Create(Self);
  try
    OD.Title:=LanguageSetup.ChooseFile;
    OD.DefaultExt:='raw';
    OD.Filter:='AWE32 ROM (*.raw)|*.raw|All files (*.*)|*.*';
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
    AWE32RomFileEdit.Text:=S;
  finally
    OD.Free;
  end;
end;

end.
