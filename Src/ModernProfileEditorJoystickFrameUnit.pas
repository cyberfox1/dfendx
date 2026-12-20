unit ModernProfileEditorJoystickFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Spin, GameDBUnit, ModernProfileEditorFormUnit;

type
  TModernProfileEditorJoystickFrame = class(TFrame, IModernProfileEditorFrame)
    TypeLabel: TLabel;
    TypeComboBox: TComboBox;
    DeadzoneLabel: TLabel;
    DeadzoneEdit: TSpinEdit;
    TimedCheckBox: TCheckBox;
    AutofireCheckBox: TCheckBox;
    Swap34CheckBox: TCheckBox;
    WrapCheckBox: TCheckBox;
    WrapInfoLabel: TLabel;
  private
    { Private-Deklarationen }
    FTempGame : TGame;
    FJoysticksConfOpt, FJoysticksRustConfOpt, FJoysticksGeardoxConfOpt : String;
    FLoadedJoystickType : String;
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

uses Math, VistaToolsUnit, LanguageSetupUnit, CommonHelpers, HelpConsts;

{$R *.dfm}

{ TModernProfileEditorJoystickFrame }

constructor TModernProfileEditorJoystickFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTempGame:=TModernProfileEditorForm(AOwner).TempGame;
end;

procedure TModernProfileEditorJoystickFrame.ShowFrame(Sender: TObject);
Var AllowLegacyOptions : Boolean;
begin
  If FTempGame.IsGeardox then
    ReloadComboFromConfOpt(TypeComboBox,FJoysticksGeardoxConfOpt,True,FLoadedJoystickType)
  else If FTempGame.IsRustDOS then
    ReloadComboFromConfOpt(TypeComboBox,FJoysticksRustConfOpt,True,FLoadedJoystickType)
  else
    ReloadComboFromConfOpt(TypeComboBox,FJoysticksConfOpt,True,FLoadedJoystickType);
  AllowLegacyOptions:=(not FTempGame.IsRustDOS) and (not FTempGame.IsGeardox);
  TimedCheckBox.Enabled:=AllowLegacyOptions;
  AutofireCheckBox.Enabled:=AllowLegacyOptions;
  Swap34CheckBox.Enabled:=AllowLegacyOptions;
  WrapCheckBox.Enabled:=AllowLegacyOptions;
  WrapInfoLabel.Enabled:=AllowLegacyOptions;
  DeadzoneLabel.Enabled:=FTempGame.IsRustDOS;
  DeadzoneEdit.Enabled:=FTempGame.IsRustDOS;
end;

procedure TModernProfileEditorJoystickFrame.Invalidate(Sender: TObject);
begin
  TypeComboBox.ItemIndex:=-1;
end;

procedure TModernProfileEditorJoystickFrame.InitGUI(var InitData : TModernProfileEditorInitData);
begin
  NoFlicker(TypeComboBox);
  NoFlicker(DeadzoneEdit);
  NoFlicker(TimedCheckBox);
  NoFlicker(AutofireCheckBox);
  NoFlicker(Swap34CheckBox);
  NoFlicker(WrapCheckBox);

  FJoysticksConfOpt:=InitData.GameDB.ConfOpt.Joysticks;
  FJoysticksRustConfOpt:=InitData.GameDB.ConfOpt.JoysticksRust;
  FJoysticksGeardoxConfOpt:=InitData.GameDB.ConfOpt.JoysticksGeardox;
  InitData.OnShowFrame:=ShowFrame;
  InitData.OnInvalidate:=Invalidate;

  TypeLabel.Caption:=LanguageSetup.ProfileEditorSoundJoystickType;
  DeadzoneLabel.Caption:=LanguageSetup.ProfileEditorSoundJoystickDeadzone;
  RebuildComboFromConfOpt(TypeComboBox,FJoysticksConfOpt,'');
  TimedCheckBox.Caption:=LanguageSetup.ProfileEditorSoundJoystickTimed;
  AutofireCheckBox.Caption:=LanguageSetup.ProfileEditorSoundJoystickAutoFire;
  Swap34CheckBox.Caption:=LanguageSetup.ProfileEditorSoundJoystickSwap34;
  WrapCheckBox.Caption:=LanguageSetup.ProfileEditorSoundJoystickButtonwrap;
  WrapInfoLabel.Caption:=LanguageSetup.ProfileEditorSoundJoystickButtonwrapInfo;

  AddDefaultValueHint(TypeComboBox);

  HelpContext:=ID_ProfileEditJoystick;
end;

procedure TModernProfileEditorJoystickFrame.SetGame(const Game: TGame; const LoadFromTemplate: Boolean);
Var I : Integer;
begin
  FLoadedJoystickType:=Trim(Game.JoystickType);
  TimedCheckBox.Checked:=Game.JoystickTimed;
  AutofireCheckBox.Checked:=Game.JoystickAutoFire;
  Swap34CheckBox.Checked:=Game.JoystickSwap34;
  WrapCheckBox.Checked:=Game.JoystickButtonwrap;
  If TryStrToInt(Trim(Game.JoystickDeadzone),I) and (I>=DeadzoneEdit.MinValue) and (I<=DeadzoneEdit.MaxValue) then
    DeadzoneEdit.Value:=I
  else
    DeadzoneEdit.Text:='';
  ShowFrame(nil);
end;

procedure TModernProfileEditorJoystickFrame.GetGame(const Game: TGame);
Var I : Integer;
begin
  If TypeComboBox.ItemIndex>=0 then
    Game.JoystickType:=TypeComboBox.Text;
  If TimedCheckBox.Enabled then
    Game.JoystickTimed:=TimedCheckBox.Checked;
  If AutofireCheckBox.Enabled then
    Game.JoystickAutoFire:=AutofireCheckBox.Checked;
  If Swap34CheckBox.Enabled then
    Game.JoystickSwap34:=Swap34CheckBox.Checked;
  If WrapCheckBox.Enabled then
    Game.JoystickButtonwrap:=WrapCheckBox.Checked;
  If DeadzoneEdit.Enabled and TryStrToInt(Trim(DeadzoneEdit.Text),I) and (I>=DeadzoneEdit.MinValue) and (I<=DeadzoneEdit.MaxValue) then
    Game.JoystickDeadzone:=IntToStr(I);
end;

end.
