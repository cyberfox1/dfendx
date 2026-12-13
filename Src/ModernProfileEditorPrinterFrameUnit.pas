unit ModernProfileEditorPrinterFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Spin, GameDBUnit, ModernProfileEditorFormUnit;

type
  TModernProfileEditorPrinterFrame = class(TFrame, IModernProfileEditorFrame)
    EnablePrinterEmulationCheckBox: TCheckBox;
    ResolutionLabel: TLabel;
    ResolutionEdit: TSpinEdit;
    PaperWidthLabel: TLabel;
    PaperHeightLabel: TLabel;
    PaperWidthEdit: TSpinEdit;
    PaperHeightEdit: TSpinEdit;
    PaperSizeInfoLabel: TLabel;
    OutputFormatLabel: TLabel;
    OutputFormatComboBox: TComboBox;
    MultiPageCheckBox: TCheckBox;
    OutputFormatInfoLabel: TLabel;
    MultiPageInfoLabel: TLabel;
    PrinterDeviceLabel: TLabel;
    PrinterDeviceComboBox: TComboBox;
    PrinterFontPathLabel: TLabel;
    PrinterFontPathEdit: TEdit;
    PrinterFontPathButton: TBitBtn;
    procedure EnablePrinterEmulationCheckBoxClick(Sender: TObject);
    procedure OutputFormatComboBoxChange(Sender: TObject);
    procedure PrinterFontPathButtonClick(Sender: TObject);
  private
    { Private-Deklarationen }
    FTempGame : TGame;
    FOutputFormatConfOpt, FOutputFormatRustConfOpt : String;
    FLoadedOutputFormat : String;
    FLoadedPrinterDevice, FLoadedPrinterFontPath : String;
    FShowingRust : Boolean;
    Procedure ApplyEnabled;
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

uses Printers, VistaToolsUnit, LanguageSetupUnit, CommonHelpers, CommonTools, PrgSetupUnit, IconLoaderUnit, HelpConsts;

{$R *.dfm}

{ TFrame1 }

constructor TModernProfileEditorPrinterFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTempGame:=TModernProfileEditorForm(AOwner).TempGame;
end;

procedure TModernProfileEditorPrinterFrame.ApplyEnabled;
Var PrinterOn, Rust, Active, DeviceActive, FontActive : Boolean;
    Fmt : String;
begin
  PrinterOn:=EnablePrinterEmulationCheckBox.Checked;
  ResolutionLabel.Enabled:=PrinterOn;
  ResolutionEdit.Enabled:=PrinterOn;
  PaperWidthLabel.Enabled:=PrinterOn;
  PaperWidthEdit.Enabled:=PrinterOn;
  PaperHeightLabel.Enabled:=PrinterOn;
  PaperHeightEdit.Enabled:=PrinterOn;
  PaperSizeInfoLabel.Enabled:=PrinterOn;
  OutputFormatLabel.Enabled:=PrinterOn;
  OutputFormatComboBox.Enabled:=PrinterOn;
  OutputFormatInfoLabel.Enabled:=PrinterOn;
  MultiPageCheckBox.Enabled:=PrinterOn;
  MultiPageInfoLabel.Enabled:=PrinterOn;

  Rust:=FTempGame.IsRustDOS;
  Active:=Rust and PrinterOn;
  If OutputFormatComboBox.ItemIndex>=0 then
    Fmt:=Trim(ExtLowerCase(OutputFormatComboBox.Items[OutputFormatComboBox.ItemIndex]))
  else
    Fmt:='';
  DeviceActive:=Active and (Fmt='printer');
  FontActive:=Active and (Fmt<>'file');
  PrinterDeviceLabel.Enabled:=DeviceActive;
  PrinterDeviceComboBox.Enabled:=DeviceActive;
  PrinterFontPathLabel.Enabled:=FontActive;
  PrinterFontPathEdit.Enabled:=FontActive;
  PrinterFontPathButton.Enabled:=FontActive;
end;

procedure TModernProfileEditorPrinterFrame.EnablePrinterEmulationCheckBoxClick(Sender: TObject);
begin
  ApplyEnabled;
end;

procedure TModernProfileEditorPrinterFrame.OutputFormatComboBoxChange(Sender: TObject);
begin
  ApplyEnabled;
end;

procedure TModernProfileEditorPrinterFrame.PrinterFontPathButtonClick(Sender: TObject);
Var S : String;
begin
  S:=Trim(PrinterFontPathEdit.Text);
  If S='' then S:=PrgSetup.BaseDir else S:=MakeAbsPath(S,PrgSetup.BaseDir);
  If not DirectoryExists(S) then S:=PrgSetup.BaseDir;
  If not SelectDirectory(Handle,LanguageSetup.ChooseFolder,S) then exit;
  S:=MakeRelPath(S,PrgSetup.BaseDir,True);
  If S='' then exit;
  PrinterFontPathEdit.Text:=S;
end;

procedure TModernProfileEditorPrinterFrame.ShowFrame(Sender: TObject);
begin
  If FTempGame.IsRustDOS then begin
    ReloadComboFromConfOpt(OutputFormatComboBox,FOutputFormatRustConfOpt,True,FLoadedOutputFormat);
    If not FShowingRust then begin
      PrinterDeviceComboBox.Text:=FLoadedPrinterDevice;
      PrinterFontPathEdit.Text:=FLoadedPrinterFontPath;
      FShowingRust:=True;
    end;
  end else begin
    ReloadComboFromConfOpt(OutputFormatComboBox,FOutputFormatConfOpt,True,FLoadedOutputFormat);
    If FShowingRust then begin
      FLoadedPrinterDevice:=Trim(PrinterDeviceComboBox.Text);
      FLoadedPrinterFontPath:=Trim(PrinterFontPathEdit.Text);
      FShowingRust:=False;
    end;
    PrinterDeviceComboBox.Text:='';
    PrinterFontPathEdit.Text:='';
  end;
  ApplyEnabled;
end;

procedure TModernProfileEditorPrinterFrame.Invalidate(Sender: TObject);
begin
  OutputFormatComboBox.ItemIndex:=-1;
end;

procedure TModernProfileEditorPrinterFrame.InitGUI(var InitData : TModernProfileEditorInitData);
begin
  NoFlicker(EnablePrinterEmulationCheckBox);
  NoFlicker(ResolutionEdit);
  NoFlicker(PaperWidthEdit);
  NoFlicker(PaperHeightEdit);
  NoFlicker(OutputFormatComboBox);
  NoFlicker(MultiPageCheckBox);
  NoFlicker(PrinterDeviceComboBox);
  NoFlicker(PrinterFontPathEdit);
  NoFlicker(PrinterFontPathButton);

  FOutputFormatConfOpt:=InitData.GameDB.ConfOpt.PrinterOutputFormat;
  FOutputFormatRustConfOpt:=InitData.GameDB.ConfOpt.PrinterOutputFormatRust;
  InitData.OnShowFrame:=ShowFrame;
  InitData.OnInvalidate:=Invalidate;

  EnablePrinterEmulationCheckBox.Caption:=LanguageSetup.GameEnablePrinterEmulation;
  ResolutionLabel.Caption:=LanguageSetup.GamePrinterResolution;
  PaperWidthLabel.Caption:=LanguageSetup.GamePaperWidth;
  PaperHeightLabel.Caption:=LanguageSetup.GamePaperHeight;
  PaperSizeInfoLabel.Caption:=LanguageSetup.GamePaperSizeInfo;
  OutputFormatLabel.Caption:=LanguageSetup.GamePrinterOutputFormat;
  OutputFormatInfoLabel.Caption:=LanguageSetup.GamePrinterOutputFormatInfo;
  RebuildComboFromConfOpt(OutputFormatComboBox,FOutputFormatConfOpt,'');
  AddDefaultValueHint(OutputFormatComboBox);
  MultiPageCheckBox.Caption:=LanguageSetup.GamePrinterMultiPage;
  MultiPageInfoLabel.Caption:=LanguageSetup.GamePrinterMultiPageInfo;
  PrinterDeviceLabel.Caption:=LanguageSetup.GamePrinterDevice;
  PrinterFontPathLabel.Caption:=LanguageSetup.GamePrinterFontPath;
  UserIconLoader.DialogImage(DI_SelectFolder,PrinterFontPathButton);

  PrinterDeviceComboBox.Items.Clear;
  try
    PrinterDeviceComboBox.Items.Assign(Printer.Printers);
  except
  end;

  HelpContext:=ID_ProfileEditPrinter;
end;

procedure TModernProfileEditorPrinterFrame.SetGame(const Game: TGame; const LoadFromTemplate: Boolean);
begin
  EnablePrinterEmulationCheckBox.Checked:=Game.EnablePrinterEmulation;
  ResolutionEdit.Value:=Game.PrinterResolution;
  PaperWidthEdit.Value:=Game.PaperWidth;
  PaperHeightEdit.Value:=Game.PaperHeight;
  FLoadedOutputFormat:=Trim(Game.PrinterOutputFormat);
  FLoadedPrinterDevice:=Trim(Game.PrinterDevice);
  FLoadedPrinterFontPath:=Trim(Game.PrinterFontPath);
  FShowingRust:=False;
  MultiPageCheckBox.Checked:=Game.PrinterMultiPage;
  ShowFrame(nil);
end;

procedure TModernProfileEditorPrinterFrame.GetGame(const Game: TGame);
begin
  Game.EnablePrinterEmulation:=EnablePrinterEmulationCheckBox.Checked;
  If ResolutionEdit.Enabled then
    Game.PrinterResolution:=ResolutionEdit.Value;
  If PaperWidthEdit.Enabled then
    Game.PaperWidth:=PaperWidthEdit.Value;
  If PaperHeightEdit.Enabled then
    Game.PaperHeight:=PaperHeightEdit.Value;
  If OutputFormatComboBox.Enabled and (OutputFormatComboBox.ItemIndex>=0) then
    Game.PrinterOutputFormat:=OutputFormatComboBox.Items[OutputFormatComboBox.ItemIndex];
  If MultiPageCheckBox.Enabled then
    Game.PrinterMultiPage:=MultiPageCheckBox.Checked;
  If PrinterDeviceComboBox.Enabled then
    Game.PrinterDevice:=Trim(PrinterDeviceComboBox.Text);
  If PrinterFontPathEdit.Enabled then
    Game.PrinterFontPath:=Trim(PrinterFontPathEdit.Text);
end;

end.
