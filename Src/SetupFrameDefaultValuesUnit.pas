unit SetupFrameDefaultValuesUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, ComCtrls, Menus, SetupFormUnit, GameDBUnit;

type
  TSetupFrameDefaultValues = class(TFrame, ISetupFrame)
    DefaultValueLabel: TLabel;
    DefaultValueComboBox: TComboBox;
    DefaultValueMemo: TRichEdit;
    DefaultValueSpeedButton: TBitBtn;
    DefaultValuePopupMenu: TPopupMenu;
    PopupThisValue: TMenuItem;
    PopupAllValues: TMenuItem;
    procedure DefaultValueSpeedButtonClick(Sender: TObject);
    procedure DefaultValueComboBoxChange(Sender: TObject);
    procedure PopupMenuWork(Sender: TObject);
    procedure DefaultValueComboBoxDropDown(Sender: TObject);
  private
    { Private-Deklarationen }
    GameDB : TGameDB;
    LastIndex : Integer;
    DefaultValueLists : Array of TStringList;
  public
    { Public-Deklarationen }
    Constructor Create(AOwner : TComponent); override;
    Destructor Destroy; override;
    Function GetName : String;
    Procedure InitGUIAndLoadSetup(var InitData : TInitData);
    Procedure BeforeChangeLanguage;
    Procedure LoadLanguage;
    Procedure DOSBoxDirChanged;
    Procedure ShowFrame(const AdvancedMode : Boolean);
    procedure HideFrame;
    Procedure RestoreDefaults;
    Procedure SaveSetup;
  end;

implementation

uses Math, LanguageSetupUnit, VistaToolsUnit, PrgSetupUnit, CommonHelpers, CommonTools, GameDBHelpers,
     ConfOptDefaults, HelpConsts, IconLoaderUnit, TextEditPopupUnit, System.Types, PrgConsts;

{$R *.dfm}

{ TSetupFrameDefaultValues }

Constructor TSetupFrameDefaultValues.Create(AOwner : TComponent);
begin
  inherited Create(AOwner);
  LastIndex:=-1;
end;

destructor TSetupFrameDefaultValues.Destroy;
Var I : Integer;
begin
  for I:=0 to length(DefaultValueLists)-1 do DefaultValueLists[I].Free;
  inherited Destroy;
end;

function TSetupFrameDefaultValues.GetName: String;
begin
  result:=LanguageSetup.SetupFormDefaultValueSheet;
end;

procedure TSetupFrameDefaultValues.InitGUIAndLoadSetup(var InitData: TInitData);
begin
  GameDB:=InitData.GameDB;

  NoFlicker(DefaultValueComboBox);

  SetRichEditPopup(DefaultValueMemo);

  UserIconLoader.DialogImage(DI_ResetDefault,DefaultValueSpeedButton);
end;

procedure TSetupFrameDefaultValues.BeforeChangeLanguage;
begin
end;

procedure TSetupFrameDefaultValues.LoadLanguage;
Procedure AddString(const Lang, S : String); begin DefaultValueComboBox.Items.AddObject(Lang,ValueToList(S,';,')); end;
Var I,J : Integer;
    P1,P2,S1,S2,S3,S4 : String;
begin
  DefaultValueLabel.Caption:=LanguageSetup.SetupFormDefaultValueLabel;
  DefaultValueSpeedButton.Caption:=LanguageSetup.SetupFormDefaultValueReset;
  DefaultValueMemo.Font.Name:='Courier New';
  PopupThisValue.Caption:=LanguageSetup.SetupFormDefaultValueResetThis;
  PopupAllValues.Caption:=LanguageSetup.SetupFormDefaultValueResetAll;

  I:=DefaultValueComboBox.ItemIndex;
  DefaultValueComboBox.ItemIndex:=-1;
  DefaultValueComboBoxChange(self);

  For J:=0 to DefaultValueComboBox.Items.Count-1 do TStringList(DefaultValueComboBox.Items.Objects[J]).Free;
  DefaultValueComboBox.Items.Clear;
  SetLength(DefaultValueLists,0);

  P1:='(DOSBox) ';
  P2:='(ScummVM) ';
  S1:='SoundBlaster ';
  S2:='GUS ';
  S3:='MIDI ';
  S4:='NE2000 ';

  AddString(P1+LanguageSetup.GameCore,GameDB.ConfOpt.Core);
  AddString(P1+LanguageSetup.GameCore+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.CoreRust);
  AddString(P1+LanguageSetup.GameCPUType,GameDB.ConfOpt.CPUType);
  AddString(P1+LanguageSetup.GameCPUType+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.CPUTypeStaging);
  AddString(P1+LanguageSetup.GameCPUType+' ('+DosBoxKindDisplayX+')',GameDB.ConfOpt.CPUTypeX);
  AddString(P1+LanguageSetup.GameCPUType+' ('+DosBoxKindDisplayPure+')',GameDB.ConfOpt.CPUTypePure);
  AddString(P1+LanguageSetup.GameCPUType+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.CPUTypeRust);
  AddString(P1+LanguageSetup.GameCPUType+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.CPUTypeGeardox);
  AddString(P1+LanguageSetup.GameCPUFPUType+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.FPUGeardox);
  AddString(P1+LanguageSetup.GameCycles,GameDB.ConfOpt.Cycles);
  AddString(P1+LanguageSetup.GameCycles+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.CyclesGeardox);
  AddString(P1+LanguageSetup.GameCyclesDown,GameDB.ConfOpt.CyclesDown);
  AddString(P1+LanguageSetup.GameCyclesUp,GameDB.ConfOpt.CyclesUp);

  AddString(P1+LanguageSetup.GameVideo,GameDB.ConfOpt.Video);
  AddString(P1+LanguageSetup.GameVideo+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.VideoRust);
  AddString(P1+LanguageSetup.GameVideo+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.VideoGeardox);
  AddString(P1+LanguageSetup.GameMemory,GameDB.ConfOpt.Memory);
  AddString(P1+LanguageSetup.GameMemory+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.MemoryRust);
  AddString(P1+LanguageSetup.GameMemory+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.MemoryGeardox);
  AddString(P1+LanguageSetup.GameFrameskip,GameDB.ConfOpt.Frameskip);
  AddString(P1+LanguageSetup.GameWindowResolution,GameDB.ConfOpt.ResolutionWindow);
  AddString(P1+LanguageSetup.GameWindowResolutionScale+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.ResolutionWindowRust);
  AddString(P1+LanguageSetup.GameWindowResolutionScale+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.ResolutionWindowGeardox);
  AddString(P1+LanguageSetup.GameFullscreenResolution,GameDB.ConfOpt.ResolutionFullscreen);
  AddString(P1+LanguageSetup.GameScale,GameDB.ConfOpt.Scale);
  AddString(P1+LanguageSetup.GameScale+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.ScaleRust);
  AddString(P1+LanguageSetup.GameScale+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.ScaleGeardox);
  AddString(P1+LanguageSetup.GamePresentationMode+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.PresentationModeRust);
  AddString(P1+LanguageSetup.GameHostRate+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.DosRateRust);
  AddString(P1+LanguageSetup.GameRender,GameDB.ConfOpt.Render);
  AddString(P1+LanguageSetup.GameVGAChipset,GameDB.ConfOpt.VGAChipsets);
  AddString(P1+LanguageSetup.GameVideoRam,GameDB.ConfOpt.VGAVideoRAM);
  AddString(P1+LanguageSetup.GameGlideEmulation,GameDB.ConfOpt.GlideEmulation);
  AddString(P1+LanguageSetup.GameGlideEmulationPort,GameDB.ConfOpt.GlideEmulationPort);
  AddString(P1+LanguageSetup.GameGlideEmulationLFB,GameDB.ConfOpt.GlideEmulationLFB);

  AddString(P1+LanguageSetup.GameKeyboardLayout,GameDB.ConfOpt.KeyboardLayout);
  AddString(P1+LanguageSetup.GameKeyboardLayout+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.KeyboardLayoutGeardox);
  AddString(P1+LanguageSetup.ProfileEditorMouseDriverModel+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.MouseDriverModelGeardox);
  AddString(P1+LanguageSetup.GameKeyboardCodepage,GameDB.ConfOpt.Codepage);
  AddString(P1+LanguageSetup.GameMouseSensitivity,GameDB.ConfOpt.MouseSensitivity);
  AddString(P1+LanguageSetup.GameReportedDOSVersion,GameDB.ConfOpt.ReportedDOSVersion);
  AddString(P1+LanguageSetup.GameReportedDOSVersion+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.ReportedDOSVersionGeardox);
  AddString(P1+LanguageSetup.GameLFN+' ('+DosBoxKindDisplayX+')',GameDB.ConfOpt.LFNX);

  AddString(P1+LanguageSetup.ProfileEditorSoundSampleRate,GameDB.ConfOpt.Rate);
  AddString(P1+LanguageSetup.ProfileEditorSoundBlockSize,GameDB.ConfOpt.Blocksize);
  AddString(P1+LanguageSetup.ProfileEditorSoundBlockSize+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.BlocksizeRust);
  AddString(P1+LanguageSetup.ProfileEditorSoundPrebuffer,GameDB.ConfOpt.Prebuffer);
  AddString(P1+LanguageSetup.ProfileEditorSoundPrebuffer+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.PrebufferRust);

  AddString(P1+LanguageSetup.GameSblaster,GameDB.ConfOpt.Sblaster);
  AddString(P1+S1+LanguageSetup.ProfileEditorSoundSBAddress,GameDB.ConfOpt.SBBase);
  AddString(P1+S1+LanguageSetup.ProfileEditorSoundSBAddress+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.SBBaseRust);
  AddString(P1+S1+LanguageSetup.ProfileEditorSoundSBIRQ,GameDB.ConfOpt.IRQ);
  AddString(P1+S1+LanguageSetup.ProfileEditorSoundSBIRQ+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.IRQRust);
  AddString(P1+S1+LanguageSetup.ProfileEditorSoundSBIRQ+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.IRQGeardox);
  AddString(P1+S1+LanguageSetup.ProfileEditorSoundSBDMA,GameDB.ConfOpt.Dma);
  AddString(P1+S1+LanguageSetup.ProfileEditorSoundSBDMA+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.DMARust);
  AddString(P1+S1+LanguageSetup.ProfileEditorSoundSBDMA+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.DMAGeardox);
  AddString(P1+S1+LanguageSetup.ProfileEditorSoundSBHDMA,GameDB.ConfOpt.HDMA);
  AddString(P1+S1+LanguageSetup.ProfileEditorSoundSBHDMA+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.HDMARust);
  AddString(P1+LanguageSetup.GameOplmode,GameDB.ConfOpt.Oplmode);
  AddString(P1+LanguageSetup.GameOplemu,GameDB.ConfOpt.OplEmu);
  AddString(P1+LanguageSetup.GameSblaster+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.SblasterStaging);
  AddString(P1+LanguageSetup.GameSblaster+' ('+DosBoxKindDisplayX+')',GameDB.ConfOpt.SblasterX);
  AddString(P1+LanguageSetup.GameSblaster+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.SblasterRust);
  AddString(P1+LanguageSetup.GameSblaster+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.SblasterGeardox);
  AddString(P1+LanguageSetup.GameOplmode+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.OplmodeStaging);
  AddString(P1+LanguageSetup.GameOplmode+' ('+DosBoxKindDisplayX+')',GameDB.ConfOpt.OplmodeX);
  AddString(P1+LanguageSetup.GameOplmode+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.OplmodeRust);
  AddString(P1+LanguageSetup.GameOplemu+' ('+DosBoxKindDisplayX+')',GameDB.ConfOpt.OplEmuX);
  AddString(P1+LanguageSetup.GameOplemu+' ('+DosBoxKindDisplayPure+')',GameDB.ConfOpt.OplEmuPure);
  AddString(P1+LanguageSetup.ProfileEditorSoundMiscPCSpeakerMode+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.PCSpeakerStaging);
  AddString(P1+LanguageSetup.ProfileEditorSoundMiscLptDac+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.LptDacStaging);
  AddString(P1+LanguageSetup.ProfileEditorSoundMiscLptDac+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.LptDacRust);
  AddString(P1+LanguageSetup.ProfileEditorSoundSBFilter+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.SBFilterStaging);
  AddString(P1+LanguageSetup.ProfileEditorSoundSBFilter+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.SBFilterRust);
  AddString(P1+S1+LanguageSetup.ProfileEditorSoundSBAWE32MemSize,GameDB.ConfOpt.AWE32MemSize);
  AddString(P1+S1+LanguageSetup.ProfileEditorSoundSBAWE32MemSize+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.AWE32MemSizeRust);
  AddString(P1+LanguageSetup.ProfileEditorSoundSBOplRate,GameDB.ConfOpt.OPLRate);

  AddString(P1+S2+LanguageSetup.ProfileEditorSoundGUSAddress,GameDB.ConfOpt.GUSBase);
  AddString(P1+S2+LanguageSetup.ProfileEditorSoundGUSAddress+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.GUSBaseRust);
  AddString(P1+S2+LanguageSetup.ProfileEditorSoundGUSRate,GameDB.ConfOpt.GUSRate);
  AddString(P1+S2+LanguageSetup.ProfileEditorSoundGUSIRQ,GameDB.ConfOpt.GUSIRQ);
  AddString(P1+S2+LanguageSetup.ProfileEditorSoundGUSIRQ+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.GUSIRQRust);
  AddString(P1+S2+LanguageSetup.ProfileEditorSoundGUSDMA,GameDB.ConfOpt.GUSDma);
  AddString(P1+S2+LanguageSetup.ProfileEditorSoundGUSDMA+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.GUSDMARust);
  AddString(P1+S2+LanguageSetup.ProfileEditorSoundGUSFilter+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.GUSFilterStaging);
  AddString(P1+S2+LanguageSetup.ProfileEditorSoundGUSMemSize+' ('+DosBoxKindDisplayX+')',GameDB.ConfOpt.GUSMemSizeX);
  AddString(P1+S2+LanguageSetup.ProfileEditorSoundGUSType+' ('+DosBoxKindDisplayX+')',GameDB.ConfOpt.GUSTypeX);
  AddString(P1+S2+LanguageSetup.ProfileEditorSoundGUSMasterVolume+' ('+DosBoxKindDisplayX+')',GameDB.ConfOpt.GUSMasterVolumeX);
  AddString(P1+LanguageSetup.ProfileEditorSoundMixerCrossfeed+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.CrossfeedStaging);
  AddString(P1+LanguageSetup.ProfileEditorSoundMixerCrossfeed+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.CrossfeedRust);
  AddString(P1+LanguageSetup.ProfileEditorSoundMixerReverb+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.ReverbStaging);
  AddString(P1+LanguageSetup.ProfileEditorSoundMixerReverb+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.ReverbRust);
  AddString(P1+LanguageSetup.ProfileEditorSoundMixerChorus+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.ChorusStaging);
  AddString(P1+LanguageSetup.ProfileEditorSoundMixerChorus+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.ChorusRust);
  AddString(P1+LanguageSetup.ProfileEditorSoundMiscPCSpeakerFilter+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.PCSpeakerFilterStaging);
  AddString(P1+LanguageSetup.ProfileEditorSoundMiscLptDacFilter+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.LptDacFilterStaging);
  AddString(P1+LanguageSetup.ProfileEditorSoundMiscPS1Audio+' ('+DosBoxKindDisplayX+')',GameDB.ConfOpt.PS1AudioX);

  AddString(P1+LanguageSetup.ProfileEditorSoundMIDIDevice,GameDB.ConfOpt.MIDIDevice);
  AddString(P1+LanguageSetup.ProfileEditorSoundMIDIDevice+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.MIDIDeviceRust);
  AddString(P1+LanguageSetup.ProfileEditorSoundMIDIDevice+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.MIDIDeviceGeardox);
  AddString(P1+S3+LanguageSetup.ProfileEditorSoundMIDIType,GameDB.ConfOpt.MPU401);
  AddString(P1+S3+LanguageSetup.ProfileEditorSoundMIDIType+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.MPU401Geardox);
  AddString(P1+S3+LanguageSetup.ProfileEditorSoundMIDIMT32+' '+LanguageSetup.ProfileEditorSoundMIDIMT32Mode+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.MT32ModelGeardox);
  AddString(P1+S3+LanguageSetup.ProfileEditorSoundMIDIMT32+' '+LanguageSetup.ProfileEditorSoundMIDIMT32Mode,GameDB.ConfOpt.MT32ReverbMode);
  AddString(P1+S3+LanguageSetup.ProfileEditorSoundMIDIMT32+' '+LanguageSetup.ProfileEditorSoundMIDIMT32Time,GameDB.ConfOpt.MT32ReverbTime);
  AddString(P1+S3+LanguageSetup.ProfileEditorSoundMIDIMT32+' '+LanguageSetup.ProfileEditorSoundMIDIMT32Level,GameDB.ConfOpt.MT32ReverbLevel);
  AddString(P1+S3+LanguageSetup.ProfileEditorSoundMIDIFluidSynthChorus+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.FluidChorusStaging);
  AddString(P1+S3+LanguageSetup.ProfileEditorSoundMIDIFluidSynthReverb+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.FluidReverbStaging);
  AddString(P1+S3+LanguageSetup.ProfileEditorSoundMIDIFluidSynthFilter+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.FluidFilterStaging);
  AddString(P1+S3+LanguageSetup.ProfileEditorSoundMIDIFluidSynthChorus+' ('+DosBoxKindDisplayX+')',GameDB.ConfOpt.FluidChorusX);
  AddString(P1+S3+LanguageSetup.ProfileEditorSoundMIDIFluidSynthReverb+' ('+DosBoxKindDisplayX+')',GameDB.ConfOpt.FluidReverbX);
  AddString(P1+S3+LanguageSetup.ProfileEditorSoundMIDIFluidSynthDriver+' ('+DosBoxKindDisplayX+')',GameDB.ConfOpt.FluidDriverX);
  AddString(P1+S3+LanguageSetup.ProfileEditorSoundMIDIPort+' ('+DosBoxKindDisplayX+')',GameDB.ConfOpt.MIDIBaseX);
  AddString(P1+S3+LanguageSetup.ProfileEditorSoundMIDIIRQ+' ('+DosBoxKindDisplayX+')',GameDB.ConfOpt.MIDIIRQX);
  AddString(P1+S3+LanguageSetup.ProfileEditorSoundMIDISampleRate+' ('+DosBoxKindDisplayX+')',GameDB.ConfOpt.MIDISampleRateX);
  AddString(P1+LanguageSetup.ProfileEditorVideoReelMagic+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.ReelMagic);
  AddString(P1+LanguageSetup.ProfileEditorVideoReelMagicKey+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.ReelMagicKey);
  AddString(P1+LanguageSetup.ProfileEditorVideoReelMagicFCode+' ('+DosBoxKindDisplayStaging+')',GameDB.ConfOpt.ReelMagicFCode);

  AddString(P1+LanguageSetup.ProfileEditorSoundInnovaSampleRate,GameDB.ConfOpt.InnovaEmulationSampleRate);
  AddString(P1+LanguageSetup.ProfileEditorSoundInnovaBaseAddress,GameDB.ConfOpt.InnovaEmulationBaseAddress);
  AddString(P1+LanguageSetup.ProfileEditorSoundInnovaQuality,GameDB.ConfOpt.InnovaEmulationQuality);

  AddString(P1+LanguageSetup.ProfileEditorSoundMiscPCSpeakerRate,GameDB.ConfOpt.PCRate);
  AddString(P1+LanguageSetup.ProfileEditorSoundMiscTandyRate,GameDB.ConfOpt.TandyRate);
  AddString(P1+LanguageSetup.GameJoysticks,GameDB.ConfOpt.Joysticks);
  AddString(P1+LanguageSetup.GameJoysticks+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.JoysticksRust);
  AddString(P1+LanguageSetup.GameJoysticks+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.JoysticksGeardox);

  AddString(P1+S4+LanguageSetup.GameNE2000BaseAddress,GameDB.ConfOpt.NE2000EmulationBaseAddress);
  AddString(P1+S4+LanguageSetup.GameNE2000BaseAddress+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.NE2000BaseRust);
  AddString(P1+S4+LanguageSetup.GameNE2000BaseAddress+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.NE2000BaseGeardox);
  AddString(P1+S4+LanguageSetup.GameNE2000Interrupt,GameDB.ConfOpt.NE2000EmulationInterrupt);
  AddString(P1+S4+LanguageSetup.GameNE2000Interrupt+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.NE2000IRQRust);
  AddString(P1+S4+LanguageSetup.GameNE2000Interrupt+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.NE2000IRQGeardox);
  AddString(P1+LanguageSetup.ProfileEditorMountingHardDiskSpeed+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.DiskSpeedGeardox);
  AddString(P1+LanguageSetup.ProfileEditorMountingCDSpeed+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.CDSpeedRust);
  AddString(P1+LanguageSetup.ProfileEditorMountingCDSpeed+' ('+DosBoxKindDisplayGeardox+')',GameDB.ConfOpt.CDSpeedGeardox);
  AddString(P1+LanguageSetup.GamePrinterOutputFormat,GameDB.ConfOpt.PrinterOutputFormat);
  AddString(P1+LanguageSetup.GamePrinterOutputFormat+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.PrinterOutputFormatRust);
  AddString(P1+LanguageSetup.ProfileEditorWindowsVersion+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.Win32VersionRust);
  AddString(P1+LanguageSetup.ProfileEditorWindowsDepth+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.Win32DepthRust);
  AddString(P1+LanguageSetup.ProfileEditorWindowsDesktop+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.Win32DesktopRust);
  AddString(P1+LanguageSetup.ProfileEditorWindowsShims+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.Win32ShimsRust);
  AddString(P1+LanguageSetup.ProfileEditorWindowsFonts+' ('+DosBoxKindDisplayRust+')',GameDB.ConfOpt.Win32FontsRust);

  AddString(P2+LanguageSetup.ProfileEditorScummVMPlatform,GameDB.ConfOpt.ScummVMPlatform);
  AddString(P2+LanguageSetup.ProfileEditorScummVMLanguageLong,GameDB.ConfOpt.ScummVMLanguages);
  AddString(P2+LanguageSetup.ProfileEditorScummVMRenderMode,GameDB.ConfOpt.ScummVMRenderMode);
  AddString(P2+LanguageSetup.ProfileEditorScummVMFilter,GameDB.ConfOpt.ScummVMFilter);
  AddString(P2+LanguageSetup.ProfileEditorScummVMMusicDriver,GameDB.ConfOpt.ScummVMMusicDriver);
  AddString(P2+LanguageSetup.ProfileEditorScummVMGfxMode,GameDB.ConfOpt.ScummVMGfxMode);
  AddString(P2+LanguageSetup.ProfileEditorScummVMScaler,GameDB.ConfOpt.ScummVMScaler);
  AddString(P2+LanguageSetup.ProfileEditorScummVMScaleFactor,GameDB.ConfOpt.ScummVMScaleFactor);
  AddString(P2+LanguageSetup.ProfileEditorScummVMStretchMode,GameDB.ConfOpt.ScummVMStretchMode);
  AddString(P2+LanguageSetup.ProfileEditorScummVMShader,GameDB.ConfOpt.ScummVMShader);
  AddString(P2+LanguageSetup.ProfileEditorScummVMRenderer,GameDB.ConfOpt.ScummVMRenderer);
  AddString(P2+LanguageSetup.ProfileEditorScummVMAntialiasing,GameDB.ConfOpt.ScummVMAntialiasing);
  AddString(P2+LanguageSetup.ProfileEditorScummVMOplDriver,GameDB.ConfOpt.ScummVMOplDriver);

  SetLength(DefaultValueLists,DefaultValueComboBox.Items.Count);
  For J:=0 to length(DefaultValueLists)-1 do DefaultValueLists[J]:=TStringList(DefaultValueComboBox.Items.Objects[J]);

  DefaultValueComboBox.ItemIndex:=Max(0,I);
  DefaultValueComboBoxChange(self);

  HelpContext:=ID_FileOptionsDefaultValues;
end;

procedure TSetupFrameDefaultValues.DOSBoxDirChanged;
begin
end;

procedure TSetupFrameDefaultValues.ShowFrame(const AdvancedMode: Boolean);
begin
end;

procedure TSetupFrameDefaultValues.HideFrame;
begin
end;

procedure TSetupFrameDefaultValues.RestoreDefaults;
begin
  PopupMenuWork(PopupAllValues);
end;

procedure TSetupFrameDefaultValues.SaveSetup;
Var I : Integer;
Function GetString : String; begin result:=ListToValue(TStringList(DefaultValueComboBox.Items.Objects[I]),','); inc(I); end;
begin
  DefaultValueComboBoxChange(self);

  I:=0;
  GameDB.ConfOpt.Core:=GetString;
  GameDB.ConfOpt.CoreRust:=GetString;
  GameDB.ConfOpt.CPUType:=GetString;
  GameDB.ConfOpt.CPUTypeStaging:=GetString;
  GameDB.ConfOpt.CPUTypeX:=GetString;
  GameDB.ConfOpt.CPUTypePure:=GetString;
  GameDB.ConfOpt.CPUTypeRust:=GetString;
  GameDB.ConfOpt.CPUTypeGeardox:=GetString;
  GameDB.ConfOpt.FPUGeardox:=GetString;
  GameDB.ConfOpt.Cycles:=GetString;
  GameDB.ConfOpt.CyclesGeardox:=GetString;
  GameDB.ConfOpt.CyclesDown:=GetString;
  GameDB.ConfOpt.CyclesUp:=GetString;

  GameDB.ConfOpt.Video:=GetString;
  GameDB.ConfOpt.VideoRust:=GetString;
  GameDB.ConfOpt.VideoGeardox:=GetString;
  GameDB.ConfOpt.Memory:=GetString;
  GameDB.ConfOpt.MemoryRust:=GetString;
  GameDB.ConfOpt.MemoryGeardox:=GetString;
  GameDB.ConfOpt.Frameskip:=GetString;
  GameDB.ConfOpt.ResolutionWindow:=GetString;
  GameDB.ConfOpt.ResolutionWindowRust:=GetString;
  GameDB.ConfOpt.ResolutionWindowGeardox:=GetString;
  GameDB.ConfOpt.ResolutionFullscreen:=GetString;
  GameDB.ConfOpt.Scale:=GetString;
  GameDB.ConfOpt.ScaleRust:=GetString;
  GameDB.ConfOpt.ScaleGeardox:=GetString;
  GameDB.ConfOpt.PresentationModeRust:=GetString;
  GameDB.ConfOpt.DosRateRust:=GetString;
  GameDB.ConfOpt.Render:=GetString;
  GameDB.ConfOpt.VGAChipsets:=GetString;
  GameDB.ConfOpt.VGAVideoRAM:=GetString;
  GameDB.ConfOpt.GlideEmulation:=GetString;
  GameDB.ConfOpt.GlideEmulationPort:=GetString;
  GameDB.ConfOpt.GlideEmulationLFB:=GetString;

  GameDB.ConfOpt.KeyboardLayout:=GetString;
  GameDB.ConfOpt.KeyboardLayoutGeardox:=GetString;
  GameDB.ConfOpt.MouseDriverModelGeardox:=GetString;
  GameDB.ConfOpt.Codepage:=GetString;
  GameDB.ConfOpt.MouseSensitivity:=GetString;
  GameDB.ConfOpt.ReportedDOSVersion:=GetString;
  GameDB.ConfOpt.ReportedDOSVersionGeardox:=GetString;
  GameDB.ConfOpt.LFNX:=GetString;

  GameDB.ConfOpt.Rate:=GetString;
  GameDB.ConfOpt.Blocksize:=GetString;
  GameDB.ConfOpt.BlocksizeRust:=GetString;
  GameDB.ConfOpt.Prebuffer:=GetString;
  GameDB.ConfOpt.PrebufferRust:=GetString;

  GameDB.ConfOpt.Sblaster:=GetString;
  GameDB.ConfOpt.SBBase:=GetString;
  GameDB.ConfOpt.SBBaseRust:=GetString;
  GameDB.ConfOpt.IRQ:=GetString;
  GameDB.ConfOpt.IRQRust:=GetString;
  GameDB.ConfOpt.IRQGeardox:=GetString;
  GameDB.ConfOpt.Dma:=GetString;
  GameDB.ConfOpt.DMARust:=GetString;
  GameDB.ConfOpt.DMAGeardox:=GetString;
  GameDB.ConfOpt.HDMA:=GetString;
  GameDB.ConfOpt.HDMARust:=GetString;
  GameDB.ConfOpt.Oplmode:=GetString;
  GameDB.ConfOpt.OplEmu:=GetString;
  GameDB.ConfOpt.SblasterStaging:=GetString;
  GameDB.ConfOpt.SblasterX:=GetString;
  GameDB.ConfOpt.SblasterRust:=GetString;
  GameDB.ConfOpt.SblasterGeardox:=GetString;
  GameDB.ConfOpt.OplmodeStaging:=GetString;
  GameDB.ConfOpt.OplmodeX:=GetString;
  GameDB.ConfOpt.OplmodeRust:=GetString;
  GameDB.ConfOpt.OplEmuX:=GetString;
  GameDB.ConfOpt.OplEmuPure:=GetString;
  GameDB.ConfOpt.PCSpeakerStaging:=GetString;
  GameDB.ConfOpt.LptDacStaging:=GetString;
  GameDB.ConfOpt.LptDacRust:=GetString;
  GameDB.ConfOpt.SBFilterStaging:=GetString;
  GameDB.ConfOpt.SBFilterRust:=GetString;
  GameDB.ConfOpt.AWE32MemSize:=GetString;
  GameDB.ConfOpt.AWE32MemSizeRust:=GetString;
  GameDB.ConfOpt.OPLRate:=GetString;

  GameDB.ConfOpt.GUSBase:=GetString;
  GameDB.ConfOpt.GUSBaseRust:=GetString;
  GameDB.ConfOpt.GUSRate:=GetString;
  GameDB.ConfOpt.GUSIRQ:=GetString;
  GameDB.ConfOpt.GUSIRQRust:=GetString;
  GameDB.ConfOpt.GUSDma:=GetString;
  GameDB.ConfOpt.GUSDMARust:=GetString;
  GameDB.ConfOpt.GUSFilterStaging:=GetString;
  GameDB.ConfOpt.GUSMemSizeX:=GetString;
  GameDB.ConfOpt.GUSTypeX:=GetString;
  GameDB.ConfOpt.GUSMasterVolumeX:=GetString;
  GameDB.ConfOpt.CrossfeedStaging:=GetString;
  GameDB.ConfOpt.CrossfeedRust:=GetString;
  GameDB.ConfOpt.ReverbStaging:=GetString;
  GameDB.ConfOpt.ReverbRust:=GetString;
  GameDB.ConfOpt.ChorusStaging:=GetString;
  GameDB.ConfOpt.ChorusRust:=GetString;
  GameDB.ConfOpt.PCSpeakerFilterStaging:=GetString;
  GameDB.ConfOpt.LptDacFilterStaging:=GetString;
  GameDB.ConfOpt.PS1AudioX:=GetString;

  GameDB.ConfOpt.MIDIDevice:=GetString;
  GameDB.ConfOpt.MIDIDeviceRust:=GetString;
  GameDB.ConfOpt.MIDIDeviceGeardox:=GetString;
  GameDB.ConfOpt.MPU401:=GetString;
  GameDB.ConfOpt.MPU401Geardox:=GetString;
  GameDB.ConfOpt.MT32ModelGeardox:=GetString;
  GameDB.ConfOpt.MT32ReverbMode:=GetString;
  GameDB.ConfOpt.MT32ReverbTime:=GetString;
  GameDB.ConfOpt.MT32ReverbLevel:=GetString;
  GameDB.ConfOpt.FluidChorusStaging:=GetString;
  GameDB.ConfOpt.FluidReverbStaging:=GetString;
  GameDB.ConfOpt.FluidFilterStaging:=GetString;
  GameDB.ConfOpt.FluidChorusX:=GetString;
  GameDB.ConfOpt.FluidReverbX:=GetString;
  GameDB.ConfOpt.FluidDriverX:=GetString;
  GameDB.ConfOpt.MIDIBaseX:=GetString;
  GameDB.ConfOpt.MIDIIRQX:=GetString;
  GameDB.ConfOpt.MIDISampleRateX:=GetString;
  GameDB.ConfOpt.ReelMagic:=GetString;
  GameDB.ConfOpt.ReelMagicKey:=GetString;
  GameDB.ConfOpt.ReelMagicFCode:=GetString;

  GameDB.ConfOpt.InnovaEmulationSampleRate:=GetString;
  GameDB.ConfOpt.InnovaEmulationBaseAddress:=GetString;
  GameDB.ConfOpt.InnovaEmulationQuality:=GetString;

  GameDB.ConfOpt.PCRate:=GetString;
  GameDB.ConfOpt.TandyRate:=GetString;
  GameDB.ConfOpt.Joysticks:=GetString;
  GameDB.ConfOpt.JoysticksRust:=GetString;
  GameDB.ConfOpt.JoysticksGeardox:=GetString;

  GameDB.ConfOpt.NE2000EmulationBaseAddress:=GetString;
  GameDB.ConfOpt.NE2000BaseRust:=GetString;
  GameDB.ConfOpt.NE2000BaseGeardox:=GetString;
  GameDB.ConfOpt.NE2000EmulationInterrupt:=GetString;
  GameDB.ConfOpt.NE2000IRQRust:=GetString;
  GameDB.ConfOpt.NE2000IRQGeardox:=GetString;
  GameDB.ConfOpt.DiskSpeedGeardox:=GetString;
  GameDB.ConfOpt.CDSpeedRust:=GetString;
  GameDB.ConfOpt.CDSpeedGeardox:=GetString;
  GameDB.ConfOpt.PrinterOutputFormat:=GetString;
  GameDB.ConfOpt.PrinterOutputFormatRust:=GetString;
  GameDB.ConfOpt.Win32VersionRust:=GetString;
  GameDB.ConfOpt.Win32DepthRust:=GetString;
  GameDB.ConfOpt.Win32DesktopRust:=GetString;
  GameDB.ConfOpt.Win32ShimsRust:=GetString;
  GameDB.ConfOpt.Win32FontsRust:=GetString;

  GameDB.ConfOpt.ScummVMPlatform:=GetString;
  GameDB.ConfOpt.ScummVMLanguages:=GetString;
  GameDB.ConfOpt.ScummVMRenderMode:=GetString;
  GameDB.ConfOpt.ScummVMFilter:=GetString;
  GameDB.ConfOpt.ScummVMMusicDriver:=GetString;
  GameDB.ConfOpt.ScummVMGfxMode:=GetString;
  GameDB.ConfOpt.ScummVMScaler:=GetString;
  GameDB.ConfOpt.ScummVMScaleFactor:=GetString;
  GameDB.ConfOpt.ScummVMStretchMode:=GetString;
  GameDB.ConfOpt.ScummVMShader:=GetString;
  GameDB.ConfOpt.ScummVMRenderer:=GetString;
  GameDB.ConfOpt.ScummVMAntialiasing:=GetString;
  GameDB.ConfOpt.ScummVMOplDriver:=GetString;
end;

procedure TSetupFrameDefaultValues.DefaultValueComboBoxChange(Sender: TObject);
begin
  If LastIndex>=0 then begin
    TStringList(DefaultValueComboBox.Items.Objects[LastIndex]).Clear;
    TStringList(DefaultValueComboBox.Items.Objects[LastIndex]).Assign(DefaultValueMemo.Lines);
  end;

  LastIndex:=DefaultValueComboBox.ItemIndex;
  DefaultValueMemo.Lines.Clear;
  If LastIndex<0 then exit;
  DefaultValueMemo.Lines.Assign(TStringList(DefaultValueComboBox.Items.Objects[LastIndex]));

  SetComboHint(DefaultValueComboBox);
end;

procedure TSetupFrameDefaultValues.DefaultValueComboBoxDropDown(Sender: TObject);
begin
  SetComboDropDownDropDownWidth(DefaultValueComboBox);
end;

procedure TSetupFrameDefaultValues.DefaultValueSpeedButtonClick(Sender: TObject);
Var P : TPoint;
begin
  P:=ClientToScreen(Point(DefaultValueSpeedButton.Left,DefaultValueSpeedButton.Top));
  DefaultValuePopupMenu.Popup(P.X+5,P.Y+5);
end;

procedure TSetupFrameDefaultValues.PopupMenuWork(Sender: TObject);
Var All : Boolean;
    I,J : Integer;
Procedure Work(S : String);
begin
  try
    If (I<>J) and (not All) then exit;
    TStringList(DefaultValueComboBox.Items.Objects[J]).Free;
    DefaultValueComboBox.Items.Objects[J]:=ValueToList(S,';,');
    DefaultValueLists[J]:=TStringList(DefaultValueComboBox.Items.Objects[J]);
  finally
    inc(J);
  end;
end;
begin
  All:=((Sender as TComponent).Tag=1);

  If LastIndex<0 then LastIndex:=DefaultValueComboBox.ItemIndex;

  I:=LastIndex; LastIndex:=-1; J:=0;

  Work(DefaultValuesCore);
  Work(DefaultValuesCoreRust);
  Work(DefaultValuesCPUType);
  Work(DefaultValuesCPUTypeStaging);
  Work(DefaultValuesCPUTypeX);
  Work(DefaultValuesCPUTypePure);
  Work(DefaultValuesCPUTypeRust);
  Work(DefaultValuesCPUTypeGeardox);
  Work(DefaultValuesFPUGeardox);
  Work(DefaultValueCycles);
  Work(DefaultValueCyclesGeardox);
  Work(DefaultValuesCyclesDown);
  Work(DefaultValuesCyclesUp);

  Work(DefaultValuesVideo);
  Work(DefaultValuesVideoRust);
  Work(DefaultValuesVideoGeardox);
  Work(DefaultValuesMemory);
  Work(DefaultValuesMemoryRust);
  Work(DefaultValuesMemoryGeardox);
  Work(DefaultValuesFrameSkip);
  Work(DefaultValuesResolutionWindow);
  Work(DefaultValuesResolutionWindowRust);
  Work(DefaultValuesResolutionWindowGeardox);
  Work(DefaultValuesResolutionFullscreen);
  Work(DefaultValuesScale);
  Work(DefaultValueScaleRust);
  Work(DefaultValueScaleGeardox);
  Work(DefaultValuePresentationModeRust);
  Work(DefaultValueDosRateRust);
  Work(DefaultValueRender);
  Work(DefaultValuesVGAChipsets);
  Work(DefaultValuesVGAVideoRAM);
  Work(DefaultValuesGlideEmulation);
  Work(DefaultValuesGlideEmulationPort);
  Work(DefaultValuesGlideEmulationLFB);

  Work(DefaultValuesKeyboardLayout);
  Work(DefaultValuesKeyboardLayoutGeardox);
  Work(DefaultValuesMouseDriverModelGeardox);
  Work(DefaultValuesCodepage);
  Work(DefaultValuesMouseSensitivity);
  Work(DefaultValuesReportedDOSVersion);
  Work(DefaultValuesReportedDOSVersionGeardox);
  Work(DefaultValuesLFNX);

  Work(DefaultValuesRate);
  Work(DefaultValuesBlocksize);
  Work(DefaultValuesBlocksizeRust);
  Work(DefaultValuesPrebuffer);
  Work(DefaultValuesPrebufferRust);

  Work(DefaultValuesSBlaster);
  Work(DefaultValuesSBBase);
  Work(DefaultValuesSBBaseRust);
  Work(DefaultValuesIRQ);
  Work(DefaultValuesIRQRust);
  Work(DefaultValuesIRQGeardox);
  Work(DefaultValuesDMA);
  Work(DefaultValuesDMARust);
  Work(DefaultValuesDMAGeardox);
  Work(DefaultValuesHDMA);
  Work(DefaultValuesHDMARust);
  Work(DefaultValuesOPLModes);
  Work(DefaultValuesOplEmu);
  Work(DefaultValuesSBlasterStaging);
  Work(DefaultValuesSBlasterX);
  Work(DefaultValuesSBlasterRust);
  Work(DefaultValuesSBlasterGeardox);
  Work(DefaultValuesOPLModesStaging);
  Work(DefaultValuesOPLModesX);
  Work(DefaultValuesOPLModesRust);
  Work(DefaultValuesOplEmuX);
  Work(DefaultValuesOplEmuPure);
  Work(DefaultValuesPCSpeakerStaging);
  Work(DefaultValuesLptDacStaging);
  Work(DefaultValuesLptDacRust);
  Work(DefaultValuesSBFilterStaging);
  Work(DefaultValuesSBFilterRust);
  Work(DefaultValuesAWE32MemSize);
  Work(DefaultValuesAWE32MemSizeRust);
  Work(DefaultValuesOPLRate);

  Work(DefaultValuesGUSBase);
  Work(DefaultValuesGUSBaseRust);
  Work(DefaultValuesGUSRate);
  Work(DefaultValuesIRQ1);
  Work(DefaultValuesGUSIRQRust);
  Work(DefaultValuesDMA1);
  Work(DefaultValuesGUSDMARust);
  Work(DefaultValuesGUSFilterStaging);
  Work(DefaultValuesGUSMemSizeX);
  Work(DefaultValuesGUSTypeX);
  Work(DefaultValuesGUSMasterVolumeX);
  Work(DefaultValuesCrossfeedStaging);
  Work(DefaultValuesCrossfeedRust);
  Work(DefaultValuesReverbStaging);
  Work(DefaultValuesReverbRust);
  Work(DefaultValuesChorusStaging);
  Work(DefaultValuesChorusRust);
  Work(DefaultValuesPCSpeakerFilterStaging);
  Work(DefaultValuesLptDacFilterStaging);
  Work(DefaultValuesPS1AudioX);

  Work(DefaultValuesMIDIDevice);
  Work(DefaultValuesMIDIDeviceRust);
  Work(DefaultValuesMIDIDeviceGeardox);
  Work(DefaultValuesMPU401);
  Work(DefaultValuesMPU401Geardox);
  Work(DefaultValuesMT32ModelGeardox);
  Work(DefaultValuesMT32ReverbMode);
  Work(DefaultValuesMT32ReverbTime);
  Work(DefaultValuesMT32ReverbLevel);
  Work(DefaultValuesFluidChorusStaging);
  Work(DefaultValuesFluidReverbStaging);
  Work(DefaultValuesFluidFilterStaging);
  Work(DefaultValuesFluidChorusX);
  Work(DefaultValuesFluidReverbX);
  Work(DefaultValuesFluidDriverX);
  Work(DefaultValuesMIDIBaseX);
  Work(DefaultValuesMIDIIRQX);
  Work(DefaultValuesMIDISampleRateX);
  Work(DefaultValuesReelMagic);
  Work(DefaultValuesReelMagicKey);
  Work(DefaultValuesReelMagicFCode);

  Work(DefaultValuesInnovaEmulationSampleRate);
  Work(DefaultValuesInnovaEmulationBaseAddress);
  Work(DefaultValuesInnovaEmulationQuality);

  Work(DefaultValuesPCRate);
  Work(DefaultValuesTandyRate);
  Work(DefaultValuesJoysticks);
  Work(DefaultValuesJoysticksRust);
  Work(DefaultValuesJoysticksGeardox);

  Work(DefaultValuesNE2000EmulationBaseAddress);
  Work(DefaultValuesNE2000BaseRust);
  Work(DefaultValuesNE2000BaseGeardox);
  Work(DefaultValuesNE2000EmulationInterrupt);
  Work(DefaultValuesNE2000IRQRust);
  Work(DefaultValuesNE2000IRQGeardox);
  Work(DefaultValuesDiskSpeedGeardox);
  Work(DefaultValuesCDSpeedRust);
  Work(DefaultValuesCDSpeedGeardox);
  Work(DefaultValuesPrinterOutputFormat);
  Work(DefaultValuesPrinterOutputFormatRust);
  Work(DefaultValuesWin32VersionRust);
  Work(DefaultValuesWin32DepthRust);
  Work(DefaultValuesWin32DesktopRust);
  Work(DefaultValuesWin32ShimsRust);
  Work(DefaultValuesWin32FontsRust);

  Work(DefaultValuesScummVMPlatform);
  Work(DefaultValuesScummVMLanguages);
  Work(DefaultValuesScummVMRenderMode);
  Work(DefaultValuesScummVMFilter);
  Work(DefaultValuesScummVMMusicDriver);
  Work(DefaultValuesScummVMGfxMode);
  Work(DefaultValuesScummVMScaler);
  Work(DefaultValuesScummVMScaleFactor);
  Work(DefaultValuesScummVMStretchMode);
  Work(DefaultValuesScummVMShader);
  Work(DefaultValuesScummVMRenderer);
  Work(DefaultValuesScummVMAntialiasing);
  Work(DefaultValuesScummVMOplDriver);

  DefaultValueComboBox.ItemIndex:=I; DefaultValueComboBoxChange(Sender);
end;

end.
