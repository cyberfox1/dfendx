unit ModernProfileEditorJoystickFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, GameDBUnit, ModernProfileEditorFormUnit;

type
  TModernProfileEditorJoystickFrame = class(TFrame, IModernProfileEditorFrame)
    TypeLabel: TLabel;
    TypeComboBox: TComboBox;
    TimedCheckBox: TCheckBox;
    AutofireCheckBox: TCheckBox;
    Swap34CheckBox: TCheckBox;
    WrapCheckBox: TCheckBox;
    WrapInfoLabel: TLabel;
  private
    { Private-Deklarationen }
    FTempGame : TGame;
    FJoysticksConfOpt, FJoysticksRustConfOpt : String;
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

uses VistaToolsUnit, LanguageSetupUnit, CommonHelpers, HelpConsts;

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
  If FTempGame.IsRustDOS then
    ReloadComboFromConfOpt(TypeComboBox,FJoysticksRustConfOpt,True,FLoadedJoystickType)
  else
    ReloadComboFromConfOpt(TypeComboBox,FJoysticksConfOpt,True,FLoadedJoystickType);
  AllowLegacyOptions:=not FTempGame.IsRustDOS;
  TimedCheckBox.Enabled:=AllowLegacyOptions;
  AutofireCheckBox.Enabled:=AllowLegacyOptions;
  Swap34CheckBox.Enabled:=AllowLegacyOptions;
  WrapCheckBox.Enabled:=AllowLegacyOptions;
  WrapInfoLabel.Enabled:=AllowLegacyOptions;
end;

procedure TModernProfileEditorJoystickFrame.Invalidate(Sender: TObject);
begin
  TypeComboBox.ItemIndex:=-1;
end;

procedure TModernProfileEditorJoystickFrame.InitGUI(var InitData : TModernProfileEditorInitData);
begin
  NoFlicker(TypeComboBox);
  NoFlicker(TimedCheckBox);
  NoFlicker(AutofireCheckBox);
  NoFlicker(Swap34CheckBox);
  NoFlicker(WrapCheckBox);

  FJoysticksConfOpt:=InitData.GameDB.ConfOpt.Joysticks;
  FJoysticksRustConfOpt:=InitData.GameDB.ConfOpt.JoysticksRust;
  InitData.OnShowFrame:=ShowFrame;
  InitData.OnInvalidate:=Invalidate;

  TypeLabel.Caption:=LanguageSetup.ProfileEditorSoundJoystickType;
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
begin
  FLoadedJoystickType:=Trim(Game.JoystickType);
  TimedCheckBox.Checked:=Game.JoystickTimed;
  AutofireCheckBox.Checked:=Game.JoystickAutoFire;
  Swap34CheckBox.Checked:=Game.JoystickSwap34;
  WrapCheckBox.Checked:=Game.JoystickButtonwrap;
  ShowFrame(nil);
end;

procedure TModernProfileEditorJoystickFrame.GetGame(const Game: TGame);
begin
  If TypeComboBox.ItemIndex>=0 then
    Game.JoystickType:=TypeComboBox.Text;
  Game.JoystickTimed:=TimedCheckBox.Checked;
  Game.JoystickAutoFire:=AutofireCheckBox.Checked;
  Game.JoystickSwap34:=Swap34CheckBox.Checked;
  Game.JoystickButtonwrap:=WrapCheckBox.Checked;
end;

end.
