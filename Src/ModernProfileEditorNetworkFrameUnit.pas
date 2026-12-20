unit ModernProfileEditorNetworkFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, Spin, GameDBUnit, ModernProfileEditorFormUnit;

type
  TModernProfileEditorNetworkFrame = class(TFrame, IModernProfileEditorFrame)
    ActivateCheckBox: TCheckBox;
    ConnectionsRadioGroup: TRadioGroup;
    ServerAddressEdit: TLabeledEdit;
    PortLabel: TLabel;
    PortEdit: TSpinEdit;
    NE2000CheckBox: TCheckBox;
    NE2000BaseAddressLabel: TLabel;
    NE2000InterruptLabel: TLabel;
    NE2000BaseAddressComboBox: TComboBox;
    NE2000InterruptComboBox: TComboBox;
    NE2000MACAddressEdit: TLabeledEdit;
    ResetMACButton: TButton;
    NE2000RealNICEdit: TLabeledEdit;
    ListNICButton: TButton;
    procedure ActivateCheckBoxClick(Sender: TObject);
    procedure ResetMACButtonClick(Sender: TObject);
    procedure ListNICButtonClick(Sender: TObject);
  private
    { Private-Deklarationen }
    FTempGame : TGame;
    FNE2000BaseConfOpt, FNE2000BaseRustConfOpt, FNE2000BaseGeardoxConfOpt : String;
    FNE2000IRQConfOpt, FNE2000IRQRustConfOpt, FNE2000IRQGeardoxConfOpt : String;
    FLoadedNE2000Base, FLoadedNE2000IRQ : String;
    procedure ApplyKindControls;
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

uses Math, VistaToolsUnit, LanguageSetupUnit, CommonHelpers, HelpConsts,
     PrgSetupUnit, PrgConsts, DOSBoxUnit, DOSBoxTempUnit, MainUnit;

{$R *.dfm}

{ TModernProfileEditorNetworkFrame }

constructor TModernProfileEditorNetworkFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTempGame:=TModernProfileEditorForm(AOwner).TempGame;
end;

procedure TModernProfileEditorNetworkFrame.InitGUI(var InitData : TModernProfileEditorInitData);
begin
  NoFlicker(ActivateCheckBox);
  NoFlicker(ConnectionsRadioGroup);
  NoFlicker(ServerAddressEdit);
  NoFlicker(PortEdit);

  ActivateCheckBox.Caption:=LanguageSetup.GameIPX;
  ConnectionsRadioGroup.Caption:=LanguageSetup.GameIPXEstablishConnection;
  ConnectionsRadioGroup.Items[0]:=LanguageSetup.GameIPXEstablishConnectionNone;
  ConnectionsRadioGroup.Items[1]:=LanguageSetup.GameIPXEstablishConnectionClient;
  ConnectionsRadioGroup.Items[2]:=LanguageSetup.GameIPXEstablishConnectionServer;
  ServerAddressEdit.EditLabel.Caption:=LanguageSetup.GameIPXAddress;
  PortLabel.Caption:=LanguageSetup.GameIPXPort;

  NE2000CheckBox.Caption:=LanguageSetup.GameNE2000;
  NE2000BaseAddressLabel.Caption:=LanguageSetup.GameNE2000BaseAddress;
  NE2000InterruptLabel.Caption:=LanguageSetup.GameNE2000Interrupt;
  NE2000MACAddressEdit.EditLabel.Caption:=LanguageSetup.GameNE2000MACAddress;
  ResetMACButton.Caption:=LanguageSetup.GameNE2000MACAddressReset;
  NE2000RealNICEdit.EditLabel.Caption:=LanguageSetup.GameNE2000RealInterface;
  ListNICButton.Caption:=LanguageSetup.GameNE2000RealInterfaceList;

  NE2000CheckBox.Visible:=PrgSetup.AllowNe2000;
  NE2000BaseAddressLabel.Visible:=PrgSetup.AllowNe2000;
  NE2000BaseAddressComboBox.Visible:=PrgSetup.AllowNe2000;
  NE2000InterruptLabel.Visible:=PrgSetup.AllowNe2000;
  NE2000InterruptComboBox.Visible:=PrgSetup.AllowNe2000;
  NE2000MACAddressEdit.Visible:=PrgSetup.AllowNe2000;
  ResetMACButton.Visible:=PrgSetup.AllowNe2000;
  NE2000RealNICEdit.Visible:=PrgSetup.AllowNe2000;
  ListNICButton.Visible:=PrgSetup.AllowNe2000;

  FNE2000BaseConfOpt:=InitData.GameDB.ConfOpt.NE2000EmulationBaseAddress;
  FNE2000BaseRustConfOpt:=InitData.GameDB.ConfOpt.NE2000BaseRust;
  FNE2000BaseGeardoxConfOpt:=InitData.GameDB.ConfOpt.NE2000BaseGeardox;
  FNE2000IRQConfOpt:=InitData.GameDB.ConfOpt.NE2000EmulationInterrupt;
  FNE2000IRQRustConfOpt:=InitData.GameDB.ConfOpt.NE2000IRQRust;
  FNE2000IRQGeardoxConfOpt:=InitData.GameDB.ConfOpt.NE2000IRQGeardox;

  RebuildComboFromConfOpt(NE2000BaseAddressComboBox,FNE2000BaseConfOpt,'');
  RebuildComboFromConfOpt(NE2000InterruptComboBox,FNE2000IRQConfOpt,'');

  InitData.OnShowFrame:=ShowFrame;
  InitData.OnInvalidate:=Invalidate;
  HelpContext:=ID_ProfileEditNetwork;
end;

procedure TModernProfileEditorNetworkFrame.ApplyKindControls;
Var AllowRealNIC : Boolean;
begin
  AllowRealNIC:=PrgSetup.AllowNe2000 and (not FTempGame.IsRustDOS);
  NE2000RealNICEdit.Enabled:=AllowRealNIC;
  ListNICButton.Enabled:=PrgSetup.AllowNe2000 and (FTempGame.DosBoxKind in [dbkStandard,dbkX]);
  ActivateCheckBox.Enabled:=not FTempGame.IsGeardox;
  ActivateCheckBoxClick(Self);
end;

procedure TModernProfileEditorNetworkFrame.ShowFrame(Sender : TObject);
begin
  If FTempGame.IsGeardox then begin
    ReloadComboFromConfOpt(NE2000BaseAddressComboBox,FNE2000BaseGeardoxConfOpt,True,FLoadedNE2000Base);
    ReloadComboFromConfOpt(NE2000InterruptComboBox,FNE2000IRQGeardoxConfOpt,True,FLoadedNE2000IRQ);
  end else If FTempGame.IsRustDOS then begin
    ReloadComboFromConfOpt(NE2000BaseAddressComboBox,FNE2000BaseRustConfOpt,True,FLoadedNE2000Base);
    ReloadComboFromConfOpt(NE2000InterruptComboBox,FNE2000IRQRustConfOpt,True,FLoadedNE2000IRQ);
  end else begin
    ReloadComboFromConfOpt(NE2000BaseAddressComboBox,FNE2000BaseConfOpt,True,FLoadedNE2000Base);
    ReloadComboFromConfOpt(NE2000InterruptComboBox,FNE2000IRQConfOpt,True,FLoadedNE2000IRQ);
  end;
  ApplyKindControls;
end;

procedure TModernProfileEditorNetworkFrame.Invalidate(Sender : TObject);
begin
  NE2000BaseAddressComboBox.ItemIndex:=-1;
  NE2000InterruptComboBox.ItemIndex:=-1;
end;

procedure TModernProfileEditorNetworkFrame.SetGame(const Game: TGame; const LoadFromTemplate: Boolean);
Var S : String;
    I : Integer;
begin
 ActivateCheckBox.Checked:=Game.IPX;
 ConnectionsRadioGroup.ItemIndex:=0;
 S:=Trim(ExtUpperCase(Game.IPXType));
 If (S='') or (S='NONE') then ConnectionsRadioGroup.ItemIndex:=0;
 If S='CLIENT' then ConnectionsRadioGroup.ItemIndex:=1;
 If S='SERVER' then ConnectionsRadioGroup.ItemIndex:=2;
 ServerAddressEdit.Text:=Game.IPXAddress;
 If TryStrToInt(Game.IPXPort,I) then PortEdit.Value:=I else PortEdit.Value:=1;

  NE2000CheckBox.Checked:=Game.NE2000;
  FLoadedNE2000Base:=Trim(Game.NE2000Base);
  FLoadedNE2000IRQ:=IntToStr(Game.NE2000IRQ);
  NE2000MACAddressEdit.Text:=Game.NE2000MACAddress;
  NE2000RealNICEdit.Text:=Game.NE2000RealInterface;
  ShowFrame(nil);
end;

procedure TModernProfileEditorNetworkFrame.ActivateCheckBoxClick(Sender: TObject);
Var AllowIPXNet : Boolean;
begin
  AllowIPXNet:=ActivateCheckBox.Checked and ActivateCheckBox.Enabled and (not FTempGame.IsRustDOS);
  ConnectionsRadioGroup.Enabled:=AllowIPXNet;
  ServerAddressEdit.Enabled:=AllowIPXNet and (ConnectionsRadioGroup.ItemIndex=1);
  PortLabel.Enabled:=AllowIPXNet;
  PortEdit.Enabled:=AllowIPXNet;
end;

procedure TModernProfileEditorNetworkFrame.GetGame(const Game: TGame);
Var I : Integer;
begin
  Game.IPX:=ActivateCheckBox.Checked;
  Case ConnectionsRadioGroup.ItemIndex of
    0 : Game.IPXType:='none';
    1 : Game.IPXType:='client';
    2 : Game.IPXType:='server';
  end;
  Game.IPXAddress:=ServerAddressEdit.Text;
  Game.IPXPort:=IntToStr(Min(99999,Max(1,PortEdit.Value)));

  Game.NE2000:=NE2000CheckBox.Checked;
  If NE2000BaseAddressComboBox.ItemIndex>=0 then
    Game.NE2000Base:=NE2000BaseAddressComboBox.Items[NE2000BaseAddressComboBox.ItemIndex];
  If (NE2000InterruptComboBox.ItemIndex>=0) and TryStrToInt(NE2000InterruptComboBox.Items[NE2000InterruptComboBox.ItemIndex],I) then
    Game.NE2000IRQ:=I;
  Game.NE2000MACAddress:=NE2000MACAddressEdit.Text;
  Game.NE2000RealInterface:=NE2000RealNICEdit.Text;
end;

procedure TModernProfileEditorNetworkFrame.ResetMACButtonClick(Sender: TObject);
begin
  NE2000MACAddressEdit.Text:='AC:DE:48:88:99:AA';
end;

procedure TModernProfileEditorNetworkFrame.ListNICButtonClick(Sender: TObject);
Var TempGame : TTempGame;
begin
  TempGame:=TTempGame.Create;
  try
    TempGame.SetSimpleDefaults;
    TempGame.Game.NE2000:=True;
    TempGame.Game.NE2000Base:='300';
    TempGame.Game.NE2000IRQ:=3;
    TempGame.Game.NE2000MACAddress:='AC:DE:48:88:99:AA';
    TempGame.Game.NE2000RealInterface:='list';
    TempGame.Game.ShowConsoleWindow:=2;
    TempGame.Game.CustomDOSBoxDir:=FTempGame.CustomDOSBoxDir;
    RunCommand(TempGame.Game,DFendReloadedMainForm.DeleteOnExit,'',True);
  finally
    TempGame.Free;
  end;
end;

end.
