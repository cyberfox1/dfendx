unit ModernProfileEditorPrinterFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Spin, GameDBUnit, ModernProfileEditorFormUnit;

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
  private
    { Private-Deklarationen }
    FTempGame : TGame;
    FOutputFormatConfOpt, FOutputFormatRustConfOpt : String;
    FLoadedOutputFormat : String;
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

uses VistaToolsUnit, LanguageSetupUnit, CommonHelpers, PrgSetupUnit, HelpConsts;

{$R *.dfm}

{ TFrame1 }

constructor TModernProfileEditorPrinterFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTempGame:=TModernProfileEditorForm(AOwner).TempGame;
end;

procedure TModernProfileEditorPrinterFrame.ShowFrame(Sender: TObject);
begin
  If FTempGame.IsRustDOS then
    ReloadComboFromConfOpt(OutputFormatComboBox,FOutputFormatRustConfOpt,True,FLoadedOutputFormat)
  else
    ReloadComboFromConfOpt(OutputFormatComboBox,FOutputFormatConfOpt,True,FLoadedOutputFormat);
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

  HelpContext:=ID_ProfileEditPrinter;
end;

procedure TModernProfileEditorPrinterFrame.SetGame(const Game: TGame; const LoadFromTemplate: Boolean);
begin
  EnablePrinterEmulationCheckBox.Checked:=Game.EnablePrinterEmulation;
  ResolutionEdit.Value:=Game.PrinterResolution;
  PaperWidthEdit.Value:=Game.PaperWidth;
  PaperHeightEdit.Value:=Game.PaperHeight;
  FLoadedOutputFormat:=Trim(Game.PrinterOutputFormat);
  MultiPageCheckBox.Checked:=Game.PrinterMultiPage;
  ShowFrame(nil);
end;

procedure TModernProfileEditorPrinterFrame.GetGame(const Game: TGame);
begin
  Game.EnablePrinterEmulation:=EnablePrinterEmulationCheckBox.Checked;
  Game.PrinterResolution:=ResolutionEdit.Value;
  Game.PaperWidth:=PaperWidthEdit.Value;
  Game.PaperHeight:=PaperHeightEdit.Value;
  If OutputFormatComboBox.ItemIndex>=0 then
    Game.PrinterOutputFormat:=OutputFormatComboBox.Text;
  Game.PrinterMultiPage:=MultiPageCheckBox.Checked;
end;

end.
