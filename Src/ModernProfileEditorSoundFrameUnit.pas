unit ModernProfileEditorSoundFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, GameDBUnit, ModernProfileEditorFormUnit,
  Vcl.Samples.Spin;

type
  TModernProfileEditorSoundFrame = class(TFrame, IModernProfileEditorFrame)
    ActivateSoundCheckBox: TCheckBox;
    MixerGroupBox: TGroupBox;
    SampleRateLabel: TLabel;
    BlockSizeLabel: TLabel;
    PreBufferLabel: TLabel;
    SampleRateComboBox: TComboBox;
    BlockSizeComboBox: TComboBox;
    PreBufferComboBox: TComboBox;
    ActivatePCSpeakerCheckBox: TCheckBox;
    PCSpeakerSampleRateLabel: TLabel;
    PCSpeakerSampleRateComboBox: TComboBox;
    TandyRadioGroup: TRadioGroup;
    TandySampleRateLabel: TLabel;
    TandyComboBox: TComboBox;
    ActivateDisneyCheckBox: TCheckBox;
    LptDacLabel: TLabel;
    LptDacComboBox: TComboBox;
    SwapStereoCheckBox: TCheckBox;
    SampleAccurateCheckBox: TCheckBox;
    DCBiasCheckBox: TCheckBox;
    CompressorCheckBox: TCheckBox;
    CrossfeedLabel: TLabel;
    ReverbLabel: TLabel;
    ChorusLabel: TLabel;
    CrossfeedComboBox: TComboBox;
    ReverbComboBox: TComboBox;
    ChorusComboBox: TComboBox;
    LptDacFilterLabel: TLabel;
    LptDacFilterComboBox: TComboBox;
    ActivatePS1AudioCheckBox: TCheckBox;
    PS1AudioRateLabel: TLabel;
    PS1AudioRateComboBox: TComboBox;
    cbWSSEnable: TCheckBox;
    lblChorusMix: TLabel;
    lblReverbMix: TLabel;
    spinReverbMix: TSpinEdit;
    spinChorusMix: TSpinEdit;
    cbPitTimer: TCheckBox;
    procedure ActivatePCSpeakerCheckBoxClick(Sender: TObject);
    procedure TandyRadioGroupClick(Sender: TObject);
    procedure ActivatePS1AudioCheckBoxClick(Sender: TObject);
    procedure MixComboChange(Sender: TObject);
  private
    { Private-Deklarationen }
    FTempGame : TGame;
    FOldSampleRate, FOldBlockSize, FOldPreBuffer, FOldSpeakerRate, FOldTandyRate : Integer;
    FBlocksizeConfOpt, FBlocksizeRustConfOpt : String;
    FPrebufferConfOpt, FPrebufferRustConfOpt : String;
    FLptDacStagingConfOpt, FLptDacRustConfOpt : String;
    FCrossfeedStagingConfOpt, FCrossfeedRustConfOpt, FReverbStagingConfOpt, FReverbRustConfOpt, FChorusStagingConfOpt, FChorusRustConfOpt : String;
    FLptDacFilterStagingConfOpt, FPS1AudioRateConfOpt : String;
    FLoadedBlockSize, FLoadedPreBuffer : String;
    FLoadedLptDac : String;
    FLoadedCrossfeed, FLoadedReverb, FLoadedChorus : String;
    FLoadedLptDacFilter, FLoadedPS1AudioRate : String;
    Procedure CheckValue(Sender : TObject; var OK : Boolean);
    Procedure ApplyVisibility;
    Procedure ApplyMixEnabled;
    Procedure ApplySampleRateEnabled;
    Procedure ShowFrame(Sender : TObject);
    Procedure Invalidate(Sender : TObject);
  public
    { Public-Deklarationen }
    Constructor Create(AOwner : TComponent); override;
    Procedure InitGUI(var InitData : TModernProfileEditorInitData);
    Procedure SetGame(const Game : TGame; const LoadFromTemplate : Boolean);
    Procedure GetGame(const Game : TGame);
  end;

implementation

uses VistaToolsUnit, LanguageSetupUnit, CommonHelpers, HelpConsts, Math;

{$R *.dfm}

{ TModernProfileEditorSoundFrame }

constructor TModernProfileEditorSoundFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTempGame:=TModernProfileEditorForm(AOwner).TempGame;
end;

procedure TModernProfileEditorSoundFrame.ApplyVisibility;
Var Staging, DBX, Rust, ShowRates, ShowLptDac, ShowReverbChorus, ShowSwapStereo, ShowDCBias : Boolean;
begin
  Staging:=FTempGame.IsStaging;
  DBX:=FTempGame.IsDBX;
  Rust:=FTempGame.IsRustDOS;
  ShowRates:=(not Staging) and (not Rust);
  ShowLptDac:=Staging or Rust;
  ShowReverbChorus:=Staging or Rust;
  ShowSwapStereo:=DBX or Rust;
  ShowDCBias:=DBX or Rust;
  SampleRateLabel.Enabled:=not Rust;
  SampleRateComboBox.Enabled:=not Rust;
  PCSpeakerSampleRateLabel.Enabled:=ShowRates;
  PCSpeakerSampleRateComboBox.Enabled:=ShowRates;
  TandySampleRateLabel.Enabled:=ShowRates;
  TandyComboBox.Enabled:=ShowRates;
  ActivateDisneyCheckBox.Enabled:=ShowRates;
  LptDacLabel.Enabled:=ShowLptDac;
  LptDacComboBox.Enabled:=ShowLptDac;
  SwapStereoCheckBox.Enabled:=ShowSwapStereo;
  SampleAccurateCheckBox.Enabled:=DBX;
  DCBiasCheckBox.Enabled:=ShowDCBias;
  CompressorCheckBox.Enabled:=Staging;
  CrossfeedLabel.Enabled:=ShowReverbChorus;
  CrossfeedComboBox.Enabled:=ShowReverbChorus;
  ReverbLabel.Enabled:=ShowReverbChorus;
  ReverbComboBox.Enabled:=ShowReverbChorus;
  ChorusLabel.Enabled:=ShowReverbChorus;
  ChorusComboBox.Enabled:=ShowReverbChorus;
  ApplyMixEnabled;
  LptDacFilterLabel.Enabled:=Staging;
  LptDacFilterComboBox.Enabled:=Staging;
  ActivatePS1AudioCheckBox.Enabled:=DBX;
  PS1AudioRateLabel.Enabled:=DBX;
  PS1AudioRateComboBox.Enabled:=DBX;
  cbWSSEnable.Enabled:=DBX;
  cbPitTimer.Enabled:=Rust;
  If not ShowLptDac then
    SetComboNoSelect(LptDacComboBox);
  If not ShowReverbChorus then begin
    SetComboNoSelect(CrossfeedComboBox);
    SetComboNoSelect(ReverbComboBox);
    SetComboNoSelect(ChorusComboBox);
  end;
  If not Staging then begin
    SetComboNoSelect(LptDacFilterComboBox);
  end;
  If not DBX then
    SetComboNoSelect(PS1AudioRateComboBox);
  ApplySampleRateEnabled;
end;

procedure TModernProfileEditorSoundFrame.ApplySampleRateEnabled;
Var ShowRates, OnPC, OnTandy, OnPS1 : Boolean;
begin
  ShowRates:=(not FTempGame.IsStaging) and (not FTempGame.IsRustDOS);
  OnPC:=ShowRates and ActivatePCSpeakerCheckBox.Checked;
  OnTandy:=ShowRates and (TandyRadioGroup.ItemIndex<>2);
  OnPS1:=FTempGame.IsDBX and ActivatePS1AudioCheckBox.Checked;
  PCSpeakerSampleRateLabel.Enabled:=OnPC;
  PCSpeakerSampleRateComboBox.Enabled:=OnPC;
  TandySampleRateLabel.Enabled:=OnTandy;
  TandyComboBox.Enabled:=OnTandy;
  PS1AudioRateLabel.Enabled:=OnPS1;
  PS1AudioRateComboBox.Enabled:=OnPS1;
end;

procedure TModernProfileEditorSoundFrame.ActivatePCSpeakerCheckBoxClick(Sender: TObject);
begin
  ApplySampleRateEnabled;
end;

procedure TModernProfileEditorSoundFrame.TandyRadioGroupClick(Sender: TObject);
begin
  ApplySampleRateEnabled;
end;

procedure TModernProfileEditorSoundFrame.ActivatePS1AudioCheckBoxClick(Sender: TObject);
begin
  ApplySampleRateEnabled;
end;

procedure TModernProfileEditorSoundFrame.ApplyMixEnabled;
Var OnRev, OnCho : Boolean;
begin
  OnRev:=FTempGame.IsRustDOS and ReverbComboBox.Enabled and (ReverbComboBox.ItemIndex>=0) and (not SameText(Trim(ReverbComboBox.Text),'off'));
  OnCho:=FTempGame.IsRustDOS and ChorusComboBox.Enabled and (ChorusComboBox.ItemIndex>=0) and (not SameText(Trim(ChorusComboBox.Text),'off'));
  lblReverbMix.Enabled:=OnRev;
  spinReverbMix.Enabled:=OnRev;
  lblChorusMix.Enabled:=OnCho;
  spinChorusMix.Enabled:=OnCho;
end;

procedure TModernProfileEditorSoundFrame.MixComboChange(Sender: TObject);
begin
  ApplyMixEnabled;
end;

procedure TModernProfileEditorSoundFrame.ShowFrame(Sender: TObject);
begin
  If FTempGame.IsRustDOS then begin
    ReloadComboFromConfOpt(BlockSizeComboBox,FBlocksizeRustConfOpt,True,FLoadedBlockSize);
    ReloadComboFromConfOpt(PreBufferComboBox,FPrebufferRustConfOpt,True,FLoadedPreBuffer);
    ReloadComboFromConfOpt(LptDacComboBox,FLptDacRustConfOpt,True,FLoadedLptDac);
    ReloadComboFromConfOpt(CrossfeedComboBox,FCrossfeedRustConfOpt,True,FLoadedCrossfeed);
    ReloadComboFromConfOpt(ReverbComboBox,FReverbRustConfOpt,True,FLoadedReverb);
    ReloadComboFromConfOpt(ChorusComboBox,FChorusRustConfOpt,True,FLoadedChorus);
  end else begin
    ReloadComboFromConfOpt(BlockSizeComboBox,FBlocksizeConfOpt,True,FLoadedBlockSize);
    ReloadComboFromConfOpt(PreBufferComboBox,FPrebufferConfOpt,True,FLoadedPreBuffer);
    ReloadComboFromConfOpt(LptDacComboBox,FLptDacStagingConfOpt,True,FLoadedLptDac);
    ReloadComboFromConfOpt(CrossfeedComboBox,FCrossfeedStagingConfOpt,True,FLoadedCrossfeed);
    ReloadComboFromConfOpt(ReverbComboBox,FReverbStagingConfOpt,True,FLoadedReverb);
    ReloadComboFromConfOpt(ChorusComboBox,FChorusStagingConfOpt,True,FLoadedChorus);
  end;
  ReloadComboFromConfOpt(LptDacFilterComboBox,FLptDacFilterStagingConfOpt,True,FLoadedLptDacFilter);
  ReloadComboFromConfOpt(PS1AudioRateComboBox,FPS1AudioRateConfOpt,True,FLoadedPS1AudioRate);
  ApplyVisibility;
end;

procedure TModernProfileEditorSoundFrame.Invalidate(Sender: TObject);
begin
  BlockSizeComboBox.ItemIndex:=-1;
  PreBufferComboBox.ItemIndex:=-1;
  LptDacComboBox.ItemIndex:=-1;
  CrossfeedComboBox.ItemIndex:=-1;
  ReverbComboBox.ItemIndex:=-1;
  ChorusComboBox.ItemIndex:=-1;
  LptDacFilterComboBox.ItemIndex:=-1;
  PS1AudioRateComboBox.ItemIndex:=-1;
end;

procedure TModernProfileEditorSoundFrame.InitGUI(var InitData : TModernProfileEditorInitData);
Var St : TStringList;
begin
  InitData.OnCheckValue:=CheckValue;
  InitData.OnShowFrame:=ShowFrame;
  InitData.OnInvalidate:=Invalidate;

  NoFlicker(ActivateSoundCheckBox);
  NoFlicker(MixerGroupBox);
  NoFlicker(SampleRateComboBox);
  NoFlicker(BlockSizeComboBox);
  NoFlicker(PreBufferComboBox);
  NoFlicker(ActivatePCSpeakerCheckBox);
  NoFlicker(PCSpeakerSampleRateComboBox);
  NoFlicker(TandyComboBox);
  NoFlicker(LptDacComboBox);
  NoFlicker(SwapStereoCheckBox);
  NoFlicker(SampleAccurateCheckBox);
  NoFlicker(DCBiasCheckBox);
  NoFlicker(CompressorCheckBox);
  NoFlicker(CrossfeedComboBox);
  NoFlicker(ReverbComboBox);
  NoFlicker(ChorusComboBox);
  NoFlicker(spinReverbMix);
  NoFlicker(spinChorusMix);
  NoFlicker(LptDacFilterComboBox);
  NoFlicker(ActivatePS1AudioCheckBox);
  NoFlicker(PS1AudioRateComboBox);
  NoFlicker(cbWSSEnable);
  NoFlicker(cbPitTimer);

  FBlocksizeConfOpt:=InitData.GameDB.ConfOpt.Blocksize;
  FBlocksizeRustConfOpt:=InitData.GameDB.ConfOpt.BlocksizeRust;
  FPrebufferConfOpt:=InitData.GameDB.ConfOpt.Prebuffer;
  FPrebufferRustConfOpt:=InitData.GameDB.ConfOpt.PrebufferRust;
  FLptDacStagingConfOpt:=InitData.GameDB.ConfOpt.LptDacStaging;
  FLptDacRustConfOpt:=InitData.GameDB.ConfOpt.LptDacRust;
  FCrossfeedStagingConfOpt:=InitData.GameDB.ConfOpt.CrossfeedStaging;
  FCrossfeedRustConfOpt:=InitData.GameDB.ConfOpt.CrossfeedRust;
  FReverbStagingConfOpt:=InitData.GameDB.ConfOpt.ReverbStaging;
  FReverbRustConfOpt:=InitData.GameDB.ConfOpt.ReverbRust;
  FChorusStagingConfOpt:=InitData.GameDB.ConfOpt.ChorusStaging;
  FChorusRustConfOpt:=InitData.GameDB.ConfOpt.ChorusRust;
  FLptDacFilterStagingConfOpt:=InitData.GameDB.ConfOpt.LptDacFilterStaging;
  FPS1AudioRateConfOpt:=InitData.GameDB.ConfOpt.Rate;

  ActivateSoundCheckBox.Caption:=LanguageSetup.ProfileEditorSoundEnableSound;
  MixerGroupBox.Caption:=LanguageSetup.ProfileEditorSoundMixer;
  SampleRateLabel.Caption:=LanguageSetup.ProfileEditorSoundSampleRate;
  St:=ValueToList(InitData.GameDB.ConfOpt.Rate,';,'); try SampleRateComboBox.Items.AddStrings(St); finally St.Free; end;
  BlockSizeLabel.Caption:=LanguageSetup.ProfileEditorSoundBlockSize;
  RebuildComboFromConfOpt(BlockSizeComboBox,FBlocksizeConfOpt,'');
  PreBufferLabel.Caption:=LanguageSetup.ProfileEditorSoundPrebuffer;
  RebuildComboFromConfOpt(PreBufferComboBox,FPrebufferConfOpt,'');

  ActivatePCSpeakerCheckBox.Caption:=LanguageSetup.ProfileEditorSoundMiscEnablePCSpeaker;
  cbPitTimer.Caption:=LanguageSetup.ProfileEditorSoundMiscPitTimer;
  PCSpeakerSampleRateLabel.Caption:=LanguageSetup.ProfileEditorSoundMiscPCSpeakerRate;
  St:=ValueToList(InitData.GameDB.ConfOpt.PCRate,';,'); try PCSpeakerSampleRateComboBox.Items.AddStrings(St); finally St.Free; end;

  TandyRadioGroup.Caption:=LanguageSetup.ProfileEditorSoundMiscEnableTandy;
  TandyRadioGroup.Items[0]:=LanguageSetup.ProfileEditorSoundMiscEnableTandyAuto;
  TandyRadioGroup.Items[1]:=LanguageSetup.On;
  TandyRadioGroup.Items[2]:=LanguageSetup.Off;

  TandySampleRateLabel.Caption:=LanguageSetup.ProfileEditorSoundMiscTandyRate;
  St:=ValueToList(InitData.GameDB.ConfOpt.TandyRate,';,'); try TandyComboBox.Items.AddStrings(St); finally St.Free; end;

  ActivateDisneyCheckBox.Caption:=LanguageSetup.ProfileEditorSoundMiscEnableDisneySoundsSource;
  LptDacLabel.Caption:=LanguageSetup.ProfileEditorSoundMiscLptDac;
  SwapStereoCheckBox.Caption:=LanguageSetup.ProfileEditorSoundMixerSwapStereo;
  SampleAccurateCheckBox.Caption:=LanguageSetup.ProfileEditorSoundMixerSampleAccurate;
  DCBiasCheckBox.Caption:=LanguageSetup.ProfileEditorSoundMixerDCBiasCorrection;
  CompressorCheckBox.Caption:=LanguageSetup.ProfileEditorSoundMixerCompressor;
  CrossfeedLabel.Caption:=LanguageSetup.ProfileEditorSoundMixerCrossfeed;
  ReverbLabel.Caption:=LanguageSetup.ProfileEditorSoundMixerReverb;
  ChorusLabel.Caption:=LanguageSetup.ProfileEditorSoundMixerChorus;
  lblReverbMix.Caption:=LanguageSetup.ProfileEditorSoundMixerReverbMix;
  lblChorusMix.Caption:=LanguageSetup.ProfileEditorSoundMixerChorusMix;
  spinReverbMix.MinValue:=0;
  spinReverbMix.MaxValue:=100;
  spinChorusMix.MinValue:=0;
  spinChorusMix.MaxValue:=100;
  LptDacFilterLabel.Caption:=LanguageSetup.ProfileEditorSoundMiscLptDacFilter;
  ActivatePS1AudioCheckBox.Caption:=LanguageSetup.ProfileEditorSoundMiscPS1Audio;
  PS1AudioRateLabel.Caption:=LanguageSetup.ProfileEditorSoundMiscPS1AudioRate;
  cbWSSEnable.Caption:=LanguageSetup.ProfileEditorSoundMiscWSS;
  RebuildComboFromConfOpt(LptDacComboBox,FLptDacStagingConfOpt,'');
  RebuildComboFromConfOpt(CrossfeedComboBox,FCrossfeedStagingConfOpt,'');
  RebuildComboFromConfOpt(ReverbComboBox,FReverbStagingConfOpt,'');
  RebuildComboFromConfOpt(ChorusComboBox,FChorusStagingConfOpt,'');
  RebuildComboFromConfOpt(LptDacFilterComboBox,FLptDacFilterStagingConfOpt,'');
  RebuildComboFromConfOpt(PS1AudioRateComboBox,FPS1AudioRateConfOpt,'');

  AddDefaultValueHint(SampleRateComboBox);
  AddDefaultValueHint(BlockSizeComboBox);
  AddDefaultValueHint(PreBufferComboBox);
  AddDefaultValueHint(LptDacComboBox);
  AddDefaultValueHint(CrossfeedComboBox);
  AddDefaultValueHint(ReverbComboBox);
  AddDefaultValueHint(ChorusComboBox);
  AddDefaultValueHint(LptDacFilterComboBox);
  AddDefaultValueHint(PS1AudioRateComboBox);

  HelpContext:=ID_ProfileEditSound;
end;

procedure TModernProfileEditorSoundFrame.SetGame(const Game: TGame; const LoadFromTemplate: Boolean);
Var I : Integer;
    S : String;
begin
  ActivateSoundCheckBox.Checked:=not Game.MixerNosound;
  SampleRateComboBox.ItemIndex:=SampleRateComboBox.Items.Count-2;
  For I:=0 to SampleRateComboBox.Items.Count-1 do If IntToStr(Game.MixerRate)=SampleRateComboBox.Items[I] then begin
    SampleRateComboBox.ItemIndex:=I; break;
  end;
  FOldSampleRate:=Game.MixerRate;
  FLoadedBlockSize:=IntToStr(Game.MixerBlocksize);
  FOldBlockSize:=Game.MixerBlocksize;
  FLoadedPreBuffer:=IntToStr(Game.MixerPrebuffer);
  FOldPreBuffer:=Game.MixerPrebuffer;

  ActivatePCSpeakerCheckBox.Checked:=Game.SpeakerPC;
  PCSpeakerSampleRateComboBox.ItemIndex:=PCSpeakerSampleRateComboBox.Items.Count-2;
  For I:=0 to PCSpeakerSampleRateComboBox.Items.Count-1 do If IntToStr(Game.SpeakerRate)=PCSpeakerSampleRateComboBox.Items[I] then begin
    PCSpeakerSampleRateComboBox.ItemIndex:=I; break;
  end;
  FOldSpeakerRate:=Game.SpeakerRate;

  S:=Trim(ExtUpperCase(Game.SpeakerTandy));
  TandyRadioGroup.ItemIndex:=0;
  If (S='AUTO') or (S='DEFAULT') or (S='') then TandyRadioGroup.ItemIndex:=0;
  If S='ON' then TandyRadioGroup.ItemIndex:=1;
  If S='OFF' then TandyRadioGroup.ItemIndex:=2;
  TandyComboBox.ItemIndex:=TandyComboBox.Items.Count-2;
  For I:=0 to TandyComboBox.Items.Count-1 do If IntToStr(Game.SpeakerTandyRate)=TandyComboBox.Items[I] then begin
    TandyComboBox.ItemIndex:=I; break;
  end;
  FOldTandyRate:=Game.SpeakerTandyRate;

  ActivateDisneyCheckBox.Checked:=Game.SpeakerDisney;
  SwapStereoCheckBox.Checked:=Game.MixerSwapStereo;
  SampleAccurateCheckBox.Checked:=Game.MixerSampleAccurate;
  DCBiasCheckBox.Checked:=Game.MixerDCBiasCorrection;
  CompressorCheckBox.Checked:=Game.MixerCompressor;
  FLoadedLptDac:=Trim(Game.SpeakerLptDac);
  FLoadedCrossfeed:=Trim(Game.MixerCrossfeed);
  FLoadedReverb:=Trim(Game.MixerReverb);
  FLoadedChorus:=Trim(Game.MixerChorus);
  If TryStrToInt(Trim(Game.MixerReverbMix),I) and (I>=spinReverbMix.MinValue) and (I<=spinReverbMix.MaxValue) then
    spinReverbMix.Value:=I
  else
    spinReverbMix.Text:='';
  If TryStrToInt(Trim(Game.MixerChorusMix),I) and (I>=spinChorusMix.MinValue) and (I<=spinChorusMix.MaxValue) then
    spinChorusMix.Value:=I
  else
    spinChorusMix.Text:='';
  FLoadedLptDacFilter:=Trim(Game.SpeakerLptDacFilter);
  ActivatePS1AudioCheckBox.Checked:=Game.PS1Audio;
  FLoadedPS1AudioRate:=Trim(Game.PS1AudioRate);
  cbWSSEnable.Checked:=Game.WSS;
  cbPitTimer.Checked:=Game.Pit2GateAtStart;
  ShowFrame(nil);
end;

Procedure TModernProfileEditorSoundFrame.CheckValue(Sender : TObject; var OK : Boolean);
Var I : Integer;
begin
  Ok:=True;

  If (not FTempGame.IsRustDOS) and ((not TryStrToInt(Trim(SampleRateComboBox.Text),I)) or (I<1) or (I>65536)) then begin
    If MessageDlg(Format(LanguageSetup.MessageInvalidValue,[SampleRateComboBox.Text,LanguageSetup.ProfileEditorSoundSampleRate,IntToStr(FOldSampleRate)]),mtWarning,[mbYes,mbNo],0)<>mrYes then begin
      Ok:=False; exit;
    end;
  end;

  If (Trim(BlockSizeComboBox.Text)<>'') and ((not TryStrToInt(Trim(BlockSizeComboBox.Text),I)) or (I<1) or (I>65536)) then begin
    If MessageDlg(Format(LanguageSetup.MessageInvalidValue,[BlockSizeComboBox.Text,LanguageSetup.ProfileEditorSoundBlockSize,IntToStr(FOldBlockSize)]),mtWarning,[mbYes,mbNo],0)<>mrYes then begin
      Ok:=False; exit;
    end;
  end;

  If (Trim(PreBufferComboBox.Text)<>'') and ((not TryStrToInt(Trim(PreBufferComboBox.Text),I)) or (I<1) or (I>65536)) then begin
    If MessageDlg(Format(LanguageSetup.MessageInvalidValue,[PreBufferComboBox.Text,LanguageSetup.ProfileEditorSoundPrebuffer,IntToStr(FOldPreBuffer)]),mtWarning,[mbYes,mbNo],0)<>mrYes then begin
      Ok:=False; exit;
    end;
  end;

  If (not FTempGame.IsStaging) and (not FTempGame.IsRustDOS) then begin
    If PCSpeakerSampleRateComboBox.Enabled and ((not TryStrToInt(Trim(PCSpeakerSampleRateComboBox.Text),I)) or (I<1) or (I>65536)) then begin
      If MessageDlg(Format(LanguageSetup.MessageInvalidValue,[PCSpeakerSampleRateComboBox.Text,LanguageSetup.ProfileEditorSoundMiscPCSpeakerRate,IntToStr(FOldSpeakerRate)]),mtWarning,[mbYes,mbNo],0)<>mrYes then begin
        Ok:=False; exit;
      end;
    end;

    If TandyComboBox.Enabled and ((not TryStrToInt(Trim(TandyComboBox.Text),I)) or (I<1) or (I>65536)) then begin
      If MessageDlg(Format(LanguageSetup.MessageInvalidValue,[TandyComboBox.Text,LanguageSetup.ProfileEditorSoundMiscTandyRate,IntToStr(FOldTandyRate)]),mtWarning,[mbYes,mbNo],0)<>mrYes then begin
        Ok:=False; exit;
      end;
    end;
  end;
end;

procedure TModernProfileEditorSoundFrame.GetGame(const Game: TGame);
Var I : Integer;
begin
  Game.MixerNosound:=not ActivateSoundCheckBox.Checked;
  If (not FTempGame.IsRustDOS) and TryStrToInt(Trim(SampleRateComboBox.Text),I) and (I>=1) and (I<=65536) then Game.MixerRate:=I;
  If TryStrToInt(Trim(BlockSizeComboBox.Text),I) and (I>=1) and (I<=65536) then Game.MixerBlocksize:=I;
  If TryStrToInt(Trim(PreBufferComboBox.Text),I) and (I>=1) and (I<=65536) then Game.MixerPrebuffer:=I;

  Game.SpeakerPC:=ActivatePCSpeakerCheckBox.Checked;
  If ActivateDisneyCheckBox.Enabled then
    Game.SpeakerDisney:=ActivateDisneyCheckBox.Checked;
  If LptDacComboBox.Enabled and (LptDacComboBox.ItemIndex>=0) then
    Game.SpeakerLptDac:=LptDacComboBox.Text;
  If CrossfeedComboBox.Enabled and (CrossfeedComboBox.ItemIndex>=0) then
    Game.MixerCrossfeed:=CrossfeedComboBox.Text;
  If ReverbComboBox.Enabled and (ReverbComboBox.ItemIndex>=0) then
    Game.MixerReverb:=ReverbComboBox.Text;
  If ChorusComboBox.Enabled and (ChorusComboBox.ItemIndex>=0) then
    Game.MixerChorus:=ChorusComboBox.Text;
  If spinReverbMix.Enabled and TryStrToInt(Trim(spinReverbMix.Text),I) and (I>=spinReverbMix.MinValue) and (I<=spinReverbMix.MaxValue) then
    Game.MixerReverbMix:=IntToStr(I);
  If spinChorusMix.Enabled and TryStrToInt(Trim(spinChorusMix.Text),I) and (I>=spinChorusMix.MinValue) and (I<=spinChorusMix.MaxValue) then
    Game.MixerChorusMix:=IntToStr(I);
  If PCSpeakerSampleRateComboBox.Enabled and TryStrToInt(Trim(PCSpeakerSampleRateComboBox.Text),I) and (I>=1) and (I<=65536) then Game.SpeakerRate:=I;
  If CompressorCheckBox.Enabled then
    Game.MixerCompressor:=CompressorCheckBox.Checked;
  If LptDacFilterComboBox.Enabled and (LptDacFilterComboBox.ItemIndex>=0) then
    Game.SpeakerLptDacFilter:=LptDacFilterComboBox.Text;
  If SwapStereoCheckBox.Enabled then
    Game.MixerSwapStereo:=SwapStereoCheckBox.Checked;
  If DCBiasCheckBox.Enabled then
    Game.MixerDCBiasCorrection:=DCBiasCheckBox.Checked;
  If SampleAccurateCheckBox.Enabled then
    Game.MixerSampleAccurate:=SampleAccurateCheckBox.Checked;
  If ActivatePS1AudioCheckBox.Enabled then
    Game.PS1Audio:=ActivatePS1AudioCheckBox.Checked;
  If PS1AudioRateComboBox.Enabled and (PS1AudioRateComboBox.ItemIndex>=0) then
    Game.PS1AudioRate:=PS1AudioRateComboBox.Text;
  If cbWSSEnable.Enabled then
    Game.WSS:=cbWSSEnable.Checked;
  If cbPitTimer.Enabled then
    Game.Pit2GateAtStart:=cbPitTimer.Checked;

  Case TandyRadioGroup.ItemIndex of
    0 : Game.SpeakerTandy:='auto';
    1 : Game.SpeakerTandy:='on';
    2 : Game.SpeakerTandy:='off';
  end;
  If TandyComboBox.Enabled and TryStrToInt(Trim(TandyComboBox.Text),I) and (I>=1) and (I<=65536) then Game.SpeakerTandyRate:=I;
end;

end.
