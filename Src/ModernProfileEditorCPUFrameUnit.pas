unit ModernProfileEditorCPUFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, Spin, GameDBUnit, ModernProfileEditorFormUnit;

type
  TModernProfileEditorCPUFrame = class(TFrame, IModernProfileEditorFrame)
    CPUCoreRadioGroup: TRadioGroup;
    CPUCyclesGroupBox: TGroupBox;
    CyclesModeLabel: TLabel;
    CyclesModeComboBox: TComboBox;
    CyclesAutoRadioButton: TRadioButton;
    CyclesMaxRadioButton: TRadioButton;
    CyclesValueRadioButton: TRadioButton;
    CyclesComboBox: TComboBox;
    CyclesInfoLabel: TLabel;
    CPUTypeLabel: TLabel;
    CPUTypeComboBox: TComboBox;
    InfoLabel: TLabel;
    CyclesMaxLimitCheckBox: TCheckBox;
    GroupBox1: TGroupBox;
    cbEnableSSE2: TCheckBox;
    cbFPUType: TComboBox;
    lblFPUType: TLabel;
    cbBIOSPost: TComboBox;
    lblBIOSPost: TLabel;
    CyclesUpLabel: TLabel;
    CyclesDownEdit: TSpinEdit;
    CyclesUpComboBox: TComboBox;
    CyclesDownLabel: TLabel;
    CyclesUpEdit: TSpinEdit;
    CyclesDownComboBox: TComboBox;
    SpinEditTargetFPS: TSpinEdit;
    CheckBoxTargetFPS: TCheckBox;
    procedure CPUCyclesChange(Sender: TObject);
    procedure CyclesModeComboBoxChange(Sender: TObject);
    procedure CyclesUpComboBoxChange(Sender: TObject);
    procedure CyclesDownComboBoxChange(Sender: TObject);
    procedure CPUTypeComboBoxChange(Sender: TObject);
  private
    { Private-Deklarationen }
    SaveCycles, FCyclesMode : String;
    FUpdatingCyclesMode : Boolean;
    FTempGame : TGame;
    FCoreConfOpt, FCoreRustConfOpt : String;
    FCyclesConfOpt, FCyclesGeardoxConfOpt, FCyclesModeConfOpt : String;
    FCPUTypeConfOpt, FCPUTypeStagingConfOpt, FCPUTypeXConfOpt, FCPUTypePureConfOpt, FCPUTypeRustConfOpt, FCPUTypeGeardoxConfOpt : String;
    FLoadedCore, FLoadedCPUType, FLoadedFPU, FLoadedBIOSPost : String;
    FFPURustConfOpt, FFPUGeardoxConfOpt, FBIOSPostRustConfOpt : String;
    Procedure CheckValue(Sender : TObject; var OK : Boolean);
    Procedure ApplyLists;
    Procedure ApplySSE2Enabled;
    Procedure ApplyFPUEnabled;
    Procedure ApplyBIOSPostEnabled;
    Procedure ShowFrame(Sender : TObject);
    Procedure Invalidate(Sender : TObject);
    Procedure LoadCyclesUI(const CyclesValue : String);
    Function ReadCyclesUI : String;
    Procedure ReloadCyclesCombo(const WantVal : String; const KeepState : Boolean);
  public
    { Public-Deklarationen }
    Constructor Create(AOwner : TComponent); override;
    Procedure InitGUI(var InitData : TModernProfileEditorInitData);
    Procedure SetGame(const Game : TGame; const LoadFromTemplate : Boolean);
    Procedure GetGame(const Game : TGame);
  end;

implementation

uses Math, CommonHelpers, LanguageSetupUnit, VistaToolsUnit, HelpConsts, PrgSetupUnit, PrgConsts, System.UITypes;

{$R *.dfm}

{ TModernProfileEditorCPUFrame }

constructor TModernProfileEditorCPUFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTempGame:=TModernProfileEditorForm(AOwner).TempGame;
end;

procedure TModernProfileEditorCPUFrame.InitGUI(var InitData : TModernProfileEditorInitData);
Var St : TStringList;
begin
  InitData.OnCheckValue:=CheckValue;

  NoFlicker(CPUCoreRadioGroup);
  NoFlicker(CPUCyclesGroupBox);
  NoFlicker(CyclesModeComboBox);
  NoFlicker(CyclesAutoRadioButton);
  NoFlicker(CyclesMaxRadioButton);
  NoFlicker(CyclesValueRadioButton);
  NoFlicker(CyclesUpEdit);
  NoFlicker(CyclesUpComboBox);
  NoFlicker(CyclesDownEdit);
  NoFlicker(CyclesDownComboBox);
  NoFlicker(CPUTypeComboBox);
  NoFlicker(CyclesMaxLimitCheckBox);
  NoFlicker(CheckBoxTargetFPS);
  NoFlicker(SpinEditTargetFPS);
  NoFlicker(GroupBox1);
  NoFlicker(cbEnableSSE2);
  NoFlicker(cbFPUType);
  NoFlicker(cbBIOSPost);

  CPUCoreRadioGroup.Caption:=LanguageSetup.GameCore;
  CPUCyclesGroupBox.Caption:=LanguageSetup.GameCycles;
  CyclesModeLabel.Caption:=LanguageSetup.GameCyclesMode;
  CyclesAutoRadioButton.Caption:=LanguageSetup.GameCyclesAuto;
  CyclesMaxRadioButton.Caption:=LanguageSetup.GameCyclesMax;
  CyclesValueRadioButton.Caption:=LanguageSetup.Value;
  CyclesMaxLimitCheckBox.Caption:=LanguageSetup.GameCyclesMaxLimitValue;

  FCoreConfOpt:=InitData.GameDB.ConfOpt.Core;
  FCoreRustConfOpt:=InitData.GameDB.ConfOpt.CoreRust;
  FCyclesConfOpt:=InitData.GameDB.ConfOpt.Cycles;
  FCyclesGeardoxConfOpt:=InitData.GameDB.ConfOpt.CyclesGeardox;
  FCyclesModeConfOpt:=InitData.GameDB.ConfOpt.CyclesModeStaging;
  RebuildComboFromConfOpt(CyclesModeComboBox,FCyclesModeConfOpt,'');
  SetComboNoSelect(CyclesModeComboBox);
  St:=ValueToList(FCoreConfOpt,';,'); try CPUCoreRadioGroup.Items.AddStrings(St); finally St.Free; end;
  CPUCoreRadioGroup.ItemIndex:=0;

  RebuildComboFromConfOpt(CyclesComboBox,FCyclesConfOpt,'');
  CyclesComboBox.Text:='3000';

  CyclesUpLabel.Caption:=LanguageSetup.GameCyclesUp;
  with CyclesUpComboBox.Items do begin
    Clear;
    Add(LanguageSetup.GameCyclesTypeValue);
    Add(LanguageSetup.GameCyclesTypePercent);
  end;
  CyclesDownLabel.Caption:=LanguageSetup.GameCyclesDown;
  with CyclesDownComboBox.Items do begin
    Clear;
    Add(LanguageSetup.GameCyclesTypeValue);
    Add(LanguageSetup.GameCyclesTypePercent);
  end;
  CyclesInfoLabel.Caption:=LanguageSetup.GameCyclesInfo;

  CPUTypeLabel.Caption:=LanguageSetup.GameCPUType;
  InfoLabel.Caption:=LanguageSetup.GameCPUInfo;
  GroupBox1.Caption:=LanguageSetup.GameCPUFeatures;
  cbEnableSSE2.Caption:=LanguageSetup.GameCPUEnableSSE2;
  lblFPUType.Caption:=LanguageSetup.GameCPUFPUType;
  lblBIOSPost.Caption:=LanguageSetup.GameCPUBIOSPost;
  CPUTypeComboBox.OnChange:=CPUTypeComboBoxChange;

  FCPUTypeConfOpt:=InitData.GameDB.ConfOpt.CPUType;
  FCPUTypeStagingConfOpt:=InitData.GameDB.ConfOpt.CPUTypeStaging;
  FCPUTypeXConfOpt:=InitData.GameDB.ConfOpt.CPUTypeX;
  FCPUTypePureConfOpt:=InitData.GameDB.ConfOpt.CPUTypePure;
  FCPUTypeRustConfOpt:=InitData.GameDB.ConfOpt.CPUTypeRust;
  FCPUTypeGeardoxConfOpt:=InitData.GameDB.ConfOpt.CPUTypeGeardox;
  FFPURustConfOpt:=InitData.GameDB.ConfOpt.FPURust;
  FFPUGeardoxConfOpt:=InitData.GameDB.ConfOpt.FPUGeardox;
  RebuildComboFromConfOpt(cbFPUType,FFPURustConfOpt,'');
  FBIOSPostRustConfOpt:=InitData.GameDB.ConfOpt.BIOSPostRust;
  RebuildComboFromConfOpt(cbBIOSPost,FBIOSPostRustConfOpt,'');
  InitData.OnShowFrame:=ShowFrame;
  InitData.OnInvalidate:=Invalidate;

  AddDefaultValueHint(CPUTypeComboBox);

  HelpContext:=ID_ProfileEditCPU;
end;

procedure TModernProfileEditorCPUFrame.SetGame(const Game: TGame; const LoadFromTemplate: Boolean);
Var S : String;
    I : Integer;
begin
  FLoadedCore:=Trim(Game.Core);
  CPUCoreRadioGroup.ItemIndex:=-1;

  FTempGame.Cycles:=Game.Cycles;
  FTempGame.CyclesProtected:=Trim(Game.CyclesProtected);
  S:=Trim(Game.AutoFPS);
  If TryStrToInt(S,I) and (I>=SpinEditTargetFPS.MinValue) and (I<=SpinEditTargetFPS.MaxValue) then begin
    CheckBoxTargetFPS.Checked:=True;
    SpinEditTargetFPS.Value:=I;
  end else begin
    CheckBoxTargetFPS.Checked:=False;
    SpinEditTargetFPS.Text:='';
  end;

  If Game.CyclesUp<100 then CyclesUpComboBox.ItemIndex:=1 else CyclesUpComboBox.ItemIndex:=0;
  CyclesUpComboBoxChange(self);
  CyclesUpEdit.Value:=Game.CyclesUp;
  If Game.CyclesDown<100 then CyclesDownComboBox.ItemIndex:=1 else CyclesDownComboBox.ItemIndex:=0;
  CyclesDownComboBoxChange(self);
  CyclesDownEdit.Value:=Game.CyclesDown;

  FLoadedCPUType:=Trim(Game.CPUType);
  FLoadedFPU:=Trim(Game.FPU);
  FLoadedBIOSPost:=Trim(Game.BIOSPost);
  cbEnableSSE2.Checked:=Game.EnableSSE2;
  SetComboNoSelect(CyclesModeComboBox);
  ShowFrame(nil);
  LoadCyclesUI(FTempGame.Cycles);
end;

procedure TModernProfileEditorCPUFrame.ApplyLists;
Var Kind : TDOSBoxKind;
    TypeList, CoreList, SavedCore : String;
    St : TStringList;
    I : Integer;
begin
  Kind:=FTempGame.DosBoxKind;
  Case Kind of
    dbkStaging: TypeList:=FCPUTypeStagingConfOpt;
    dbkX:       TypeList:=FCPUTypeXConfOpt;
    dbkPure:    TypeList:=FCPUTypePureConfOpt;
    dbkRust:    TypeList:=FCPUTypeRustConfOpt;
    dbkGeardox: TypeList:=FCPUTypeGeardoxConfOpt;
    else        TypeList:=FCPUTypeConfOpt;
  end;
  ReloadComboFromConfOpt(CPUTypeComboBox,TypeList,True,FLoadedCPUType);

  if Kind=dbkRust then CoreList:=FCoreRustConfOpt else CoreList:=FCoreConfOpt;
  if (CPUCoreRadioGroup.ItemIndex>=0) and (CPUCoreRadioGroup.ItemIndex<CPUCoreRadioGroup.Items.Count) then
    SavedCore:=Trim(CPUCoreRadioGroup.Items[CPUCoreRadioGroup.ItemIndex])
  else
    SavedCore:='';
  CPUCoreRadioGroup.ItemIndex:=-1;
  CPUCoreRadioGroup.Items.Clear;
  St:=ValueToList(CoreList,';,');
  try
    CPUCoreRadioGroup.Items.AddStrings(St);
  finally
    St.Free;
  end;
  if SavedCore<>'' then
    For I:=0 to CPUCoreRadioGroup.Items.Count-1 do
      If SameText(Trim(CPUCoreRadioGroup.Items[I]),SavedCore) then begin CPUCoreRadioGroup.ItemIndex:=I; break; end;
  if (CPUCoreRadioGroup.ItemIndex<0) and (FLoadedCore<>'') then
    For I:=0 to CPUCoreRadioGroup.Items.Count-1 do
      If SameText(Trim(CPUCoreRadioGroup.Items[I]),FLoadedCore) then begin CPUCoreRadioGroup.ItemIndex:=I; break; end;
  if (CPUCoreRadioGroup.ItemIndex<0) and (CPUCoreRadioGroup.Items.Count>0) then
    CPUCoreRadioGroup.ItemIndex:=0;
end;

procedure TModernProfileEditorCPUFrame.ApplySSE2Enabled;
Var S : String;
begin
  S:=Trim(ExtUpperCase(CPUTypeComboBox.Text));
  cbEnableSSE2.Enabled:=FTempGame.IsDBX and ((S='PENTIUM_III') or (S='EXPERIMENTAL'));
end;

procedure TModernProfileEditorCPUFrame.ApplyFPUEnabled;
Var OnRust, OnGeardox : Boolean;
begin
  OnRust:=FTempGame.IsRustDOS;
  OnGeardox:=FTempGame.IsGeardox;
  cbFPUType.Enabled:=OnRust or OnGeardox;
  lblFPUType.Enabled:=OnRust or OnGeardox;
  if OnGeardox then
    ReloadComboFromConfOpt(cbFPUType,FFPUGeardoxConfOpt,True,FLoadedFPU)
  else if OnRust then
    ReloadComboFromConfOpt(cbFPUType,FFPURustConfOpt,True,FLoadedFPU)
  else
    SetComboNoSelect(cbFPUType);
end;

procedure TModernProfileEditorCPUFrame.ApplyBIOSPostEnabled;
Var OnRust : Boolean;
begin
  OnRust:=FTempGame.IsRustDOS;
  cbBIOSPost.Enabled:=OnRust;
  lblBIOSPost.Enabled:=OnRust;
  if not OnRust then
    SetComboNoSelect(cbBIOSPost)
  else
    ReloadComboFromConfOpt(cbBIOSPost,FBIOSPostRustConfOpt,True,FLoadedBIOSPost);
end;

procedure TModernProfileEditorCPUFrame.LoadCyclesUI(const CyclesValue : String);
Var S, T, WantVal : String;
    N : Integer;
    LockProtected : Boolean;
begin
  SaveCycles:='';
  S:=Trim(ExtUpperCase(CyclesValue));
  WantVal:='';
  CyclesAutoRadioButton.Checked:=False;
  CyclesMaxRadioButton.Checked:=False;
  CyclesValueRadioButton.Checked:=False;
  CyclesMaxLimitCheckBox.Checked:=False;
  If (S='') and SameText(FCyclesMode,'protected') then begin
    WantVal:='';
  end else If (S='AUTO') or (S='') then begin
    CyclesAutoRadioButton.Checked:=True;
    WantVal:='';
  end else If ((S='MAX') or (Copy(S,1,4)='MAX ')) and (not FTempGame.IsGeardox) then begin
    T:=Trim(Copy(S,4,MaxInt));
    if T='' then begin
      CyclesMaxRadioButton.Checked:=True;
    end else begin
      if Copy(T,1,6)='LIMIT ' then T:=Trim(Copy(T,7,MaxInt));
      if (T<>'') and TryStrToInt(T,N) then begin
        CyclesMaxRadioButton.Checked:=True;
        if (not FTempGame.IsStaging) and (not FTempGame.IsRustDOS) then begin
          CyclesMaxLimitCheckBox.Checked:=True;
          WantVal:=T;
        end;
      end;
    end;
  end else If TryStrToInt(S,N) then begin
    CyclesValueRadioButton.Checked:=True;
    WantVal:=Trim(CyclesValue);
  end;
  if FTempGame.IsGeardox then begin
    if CyclesComboBox.Style<>csDropDownList then CyclesComboBox.Style:=csDropDownList;
  end else begin
    if CyclesComboBox.Style<>csDropDown then CyclesComboBox.Style:=csDropDown;
  end;
  ReloadCyclesCombo(WantVal,False);
  if (CyclesComboBox.ItemIndex>=0) or (Trim(CyclesComboBox.Text)<>'') then SaveCycles:=Trim(CyclesComboBox.Text);
  T:=Trim(ExtUpperCase(FTempGame.Cycles));
  LockProtected:=SameText(FCyclesMode,'protected') and ((T='MAX') or (Copy(T,1,4)='MAX '));
  CyclesAutoRadioButton.Enabled:=not LockProtected;
  CyclesMaxRadioButton.Enabled:=(not FTempGame.IsGeardox) and (not LockProtected);
  CyclesValueRadioButton.Enabled:=not LockProtected;
  CPUCyclesChange(nil);
end;

Function TModernProfileEditorCPUFrame.ReadCyclesUI : String;
Var S : String;
    V : Integer;
begin
  Result:='';
  If CyclesAutoRadioButton.Checked then Result:='auto';
  If CyclesMaxRadioButton.Checked then begin
    Result:='max';
    S:=Trim(CyclesComboBox.Text);
    if CyclesMaxLimitCheckBox.Enabled and CyclesMaxLimitCheckBox.Checked and TryStrToInt(S,V) and (V>=1) then
      Result:=Result+' limit '+S;
  end;
  If CyclesValueRadioButton.Checked then begin
    S:=Trim(CyclesComboBox.Text);
    if S<>'' then Result:=S
    else if SameText(FCyclesMode,'protected') then Result:=FTempGame.CyclesProtected
    else Result:=FTempGame.Cycles;
  end;
end;

Procedure TModernProfileEditorCPUFrame.ReloadCyclesCombo(const WantVal : String; const KeepState : Boolean);
Var V : Integer;
begin
  if FTempGame.IsGeardox then
    ReloadComboFromConfOpt(CyclesComboBox,FCyclesGeardoxConfOpt,KeepState,WantVal,True)
  else begin
    ReloadComboFromConfOpt(CyclesComboBox,FCyclesConfOpt,KeepState,WantVal,False);
    if not (TryStrToInt(Trim(CyclesComboBox.Text),V) and (V>=1)) then
      SetComboNoSelect(CyclesComboBox);
  end;
end;

procedure TModernProfileEditorCPUFrame.CyclesModeComboBoxChange(Sender: TObject);
Var OK : Boolean;
begin
  If FUpdatingCyclesMode then exit;
  If SameText(Trim(CyclesModeComboBox.Text),FCyclesMode) then exit;
  CheckValue(Sender,OK);
  If not OK then begin
    FUpdatingCyclesMode:=True;
    try
      SelectComboValue(CyclesModeComboBox,FCyclesMode);
    finally
      FUpdatingCyclesMode:=False;
    end;
    exit;
  end;
  If SameText(FCyclesMode,'protected') then FTempGame.CyclesProtected:=ReadCyclesUI
  else FTempGame.Cycles:=ReadCyclesUI;
  FCyclesMode:=Trim(CyclesModeComboBox.Text);
  If SameText(FCyclesMode,'protected') then LoadCyclesUI(FTempGame.CyclesProtected)
  else LoadCyclesUI(FTempGame.Cycles);
end;

procedure TModernProfileEditorCPUFrame.ShowFrame(Sender: TObject);
Var AllowCycleStep : Boolean;
begin
  ApplyLists;
  FUpdatingCyclesMode:=True;
  try
    If FTempGame.IsStaging then begin
      CyclesModeLabel.Enabled:=True;
      CyclesModeComboBox.Enabled:=True;
      ReloadComboFromConfOpt(CyclesModeComboBox,FCyclesModeConfOpt,True,'real');
      FCyclesMode:=Trim(CyclesModeComboBox.Text);
    end else begin
      CyclesModeLabel.Enabled:=False;
      CyclesModeComboBox.Enabled:=False;
      SetComboNoSelect(CyclesModeComboBox);
      FCyclesMode:='real';
    end;
  finally
    FUpdatingCyclesMode:=False;
  end;
  ApplySSE2Enabled;
  ApplyFPUEnabled;
  ApplyBIOSPostEnabled;
  AllowCycleStep:=not FTempGame.IsRustDOS and not FTempGame.IsGeardox;
  CyclesUpLabel.Enabled:=AllowCycleStep;
  CyclesUpComboBox.Enabled:=AllowCycleStep;
  CyclesUpEdit.Enabled:=AllowCycleStep;
  CyclesDownLabel.Enabled:=AllowCycleStep;
  CyclesDownComboBox.Enabled:=AllowCycleStep;
  CyclesDownEdit.Enabled:=AllowCycleStep;
end;

procedure TModernProfileEditorCPUFrame.CPUTypeComboBoxChange(Sender: TObject);
begin
  ApplySSE2Enabled;
end;

procedure TModernProfileEditorCPUFrame.Invalidate(Sender: TObject);
begin
  CPUCoreRadioGroup.ItemIndex:=-1;
  CPUTypeComboBox.ItemIndex:=-1;
  SetComboNoSelect(CyclesModeComboBox);
  FCyclesMode:='real';
  LoadCyclesUI(FTempGame.Cycles);
end;

Procedure TModernProfileEditorCPUFrame.CheckValue(Sender : TObject; var OK : Boolean);
Var I : Integer;
    B : Boolean;
begin
  Ok:=True;

  If (CyclesValueRadioButton.Enabled and CyclesValueRadioButton.Checked) or (CyclesMaxRadioButton.Enabled and CyclesMaxRadioButton.Checked and CyclesMaxLimitCheckBox.Enabled and CyclesMaxLimitCheckBox.Checked) then begin
    B:=TryStrToInt(Trim(CyclesComboBox.Text),I) and (I>=1);
    if not B then begin
      If MessageDlg(Format(LanguageSetup.MessageInvalidValue,[CyclesComboBox.Text,LanguageSetup.GameCycles,SaveCycles]),mtWarning,[mbYes,mbNo],0)<>mrYes then begin
        Ok:=False;
        exit;
      end else begin
        CyclesComboBox.Text:=SaveCycles;
      end;
    end;
  end;
end;

procedure TModernProfileEditorCPUFrame.CPUCyclesChange(Sender: TObject);
Var CyclesAuto : Boolean;
begin
  CyclesMaxLimitCheckBox.Enabled:=CyclesMaxRadioButton.Enabled and CyclesMaxRadioButton.Checked and not FTempGame.IsStaging and not FTempGame.IsRustDOS and not FTempGame.IsGeardox;
  if (not CyclesMaxLimitCheckBox.Enabled) and CyclesMaxLimitCheckBox.Checked then
    CyclesMaxLimitCheckBox.Checked:=False;
  CyclesComboBox.Enabled:=(CyclesValueRadioButton.Enabled and CyclesValueRadioButton.Checked) or (CyclesMaxLimitCheckBox.Enabled and CyclesMaxLimitCheckBox.Checked);
  CyclesAuto:=CyclesAutoRadioButton.Checked and FTempGame.IsRustDOS;
  CheckBoxTargetFPS.Enabled:=CyclesAuto;
  SpinEditTargetFPS.Enabled:=CyclesAuto and CheckBoxTargetFPS.Checked;
end;

procedure TModernProfileEditorCPUFrame.CyclesUpComboBoxChange(Sender: TObject);
begin
  If CyclesUpComboBox.ItemIndex=0 then begin
    CyclesUpEdit.MinValue:=100; CyclesUpEdit.MaxValue:=50000;
  end else begin
    CyclesUpEdit.MinValue:=1; CyclesUpEdit.MaxValue:=99;
  end;
end;

procedure TModernProfileEditorCPUFrame.CyclesDownComboBoxChange(Sender: TObject);
begin
  If CyclesDownComboBox.ItemIndex=0 then begin
    CyclesDownEdit.MinValue:=100; CyclesDownEdit.MaxValue:=50000;
  end else begin
    CyclesDownEdit.MinValue:=1; CyclesDownEdit.MaxValue:=99;
  end;
end;

procedure TModernProfileEditorCPUFrame.GetGame(const Game: TGame);
Var I : Integer;
begin
  If (CPUCoreRadioGroup.ItemIndex>=0) and (CPUCoreRadioGroup.ItemIndex<CPUCoreRadioGroup.Items.Count) then
    Game.Core:=CPUCoreRadioGroup.Items[CPUCoreRadioGroup.ItemIndex];

  If CyclesAutoRadioButton.Checked or CyclesMaxRadioButton.Checked or CyclesValueRadioButton.Checked or (FTempGame.IsStaging and SameText(Trim(CyclesModeComboBox.Text),'protected')) then
  If FTempGame.IsStaging then begin
    If SameText(FCyclesMode,'protected') then begin
      Game.CyclesProtected:=ReadCyclesUI;
      Game.Cycles:=FTempGame.Cycles;
    end else begin
      Game.Cycles:=ReadCyclesUI;
      Game.CyclesProtected:=FTempGame.CyclesProtected;
    end;
  end else
    Game.Cycles:=ReadCyclesUI;
  If CyclesUpEdit.Enabled then
    Game.CyclesUp:=Min(30000,Max(1,CyclesUpEdit.Value));
  If CyclesDownEdit.Enabled then
    Game.CyclesDown:=Min(30000,Max(1,CyclesDownEdit.Value));

  If CPUTypeComboBox.ItemIndex>=0 then
    Game.CPUType:=CPUTypeComboBox.Text;
  Game.EnableSSE2:=cbEnableSSE2.Checked;
  if cbFPUType.Enabled and (cbFPUType.ItemIndex>=0) then
    Game.FPU:=Trim(cbFPUType.Text);
  if cbBIOSPost.Enabled and (cbBIOSPost.ItemIndex>=0) then
    Game.BIOSPost:=Trim(cbBIOSPost.Text);
  if CheckBoxTargetFPS.Enabled and CheckBoxTargetFPS.Checked then begin
    if TryStrToInt(Trim(SpinEditTargetFPS.Text),I) and (I>=SpinEditTargetFPS.MinValue) and (I<=SpinEditTargetFPS.MaxValue) then
      Game.AutoFPS:=IntToStr(I);
  end else if FTempGame.IsRustDOS then
    Game.AutoFPS:='';
end;

end.
