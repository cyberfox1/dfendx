unit GameDBHelpers;
interface

{DEFINE SpeedTest}

uses Classes, Generics.Collections, CommonComponents, PrgConsts, PrgSetupUnit, ConfOptDefaults;

Type TConfOptH=class(TBasePrgSetup)
  public
    Constructor Create;
    Destructor Destroy; override;
    property ResolutionFullscreen : String index 0 read GetString write SetString;
    property ResolutionWindow : String index 1 read GetString write SetString;
    property Joysticks : String index 2 read GetString write SetString;
    property Scale : String index 3 read GetString write SetString;
    property Render : String index 4 read GetString write SetString;
    property Cycles : String index 5 read GetString write SetString;
    property Video : String index 6 read GetString write SetString;
    property Memory : String index 7 read GetString write SetString;
    property Frameskip : String index 8 read GetString write SetString;
    property Core : String index 9 read GetString write SetString;
    property Sblaster : String index 10 read GetString write SetString;
    property Oplmode : String index 11 read GetString write SetString;
    property KeyboardLayout : String index 12 read GetString write SetString;
    property Codepage : String index 13 read GetString write SetString;
    property ReportedDOSVersion : String index 14 read GetString write SetString;
    property LFNX : String index 135 read GetString write SetString;
    property MIDIDevice : String index 15 read GetString write SetString;
    property Blocksize : String index 16 read GetString write SetString;
    property CyclesDown : String index 17 read GetString write SetString;
    property CyclesUp : String index 18 read GetString write SetString;
    property Dma : String index 19 read GetString write SetString;
    property GUSDma : String index 20 read GetString write SetString;
    property GUSBase : String index 21 read GetString write SetString;
    property GUSRate : String index 22 read GetString write SetString;
    property HDMA : String index 23 read GetString write SetString;
    property IRQ : String index 24 read GetString write SetString;
    property GUSIRQ : String index 25 read GetString write SetString;
    property MPU401 : String index 26 read GetString write SetString;
    property OPLRate : String index 27 read GetString write SetString;
    property PCRate : String index 28 read GetString write SetString;
    property Rate : String index 29 read GetString write SetString;
    property SBBase : String index 30 read GetString write SetString;
    property MouseSensitivity : String index 31 read GetString write SetString;
    property TandyRate : String index 32 read GetString write SetString;
    property ScummVMFilter : String index 33 read GetString write SetString;
    property ScummVMMusicDriver : String index 34 read GetString write SetString;
    property VGAChipsets : String index 35 read GetString write SetString;
    property VGAVideoRAM : String index 36 read GetString write SetString;
    property ScummVMRenderMode : String index 37 read GetString write SetString;
    property ScummVMPlatform : String index 38 read GetString write SetString;
    property ScummVMLanguages : String index 39 read GetString write SetString;
    property CPUType : String index 40 read GetString write SetString;
    property OplEmu : String index 41 read GetString write SetString;
    property GlideEmulation : String index 42 read GetString write SetString;
    property GlideEmulationPort : String index 43 read GetString write SetString;
    property GlideEmulationLFB : String index 44 read GetString write SetString;
    property GlideEmulationLFBX : String index 67 read GetString write SetString;
    property GlideVoodooMem : String index 68 read GetString write SetString;
    property GlideVoodooMemPure : String index 69 read GetString write SetString;
    property GlideVoodooCardX : String index 70 read GetString write SetString;
    property GlideVoodooPerfPure : String index 71 read GetString write SetString;
    property GlideVoodooThreads : String index 72 read GetString write SetString;
    property GlideVoodooBilinear : String index 73 read GetString write SetString;
    property GlideVoodooScale : String index 74 read GetString write SetString;
    property GlideVoodooGamma : String index 75 read GetString write SetString;
    property InnovaEmulationSampleRate : String index 45 read GetString write SetString;
    property InnovaEmulationBaseAddress : String index 46 read GetString write SetString;
    property InnovaEmulationQuality : String index 47 read GetString write SetString;
    property NE2000EmulationBaseAddress : String index 48 read GetString write SetString;
    property NE2000EmulationInterrupt : String index 49 read GetString write SetString;
    property MT32ReverbMode : String index 50 read GetString write SetString;
    property MT32ReverbTime : String index 51 read GetString write SetString;
    property MT32ReverbLevel : String index 52 read GetString write SetString;
    { Per-DOSBox-kind option lists (same ConfOpt multi-list pattern as Render). }
    property RenderStaging : String index 53 read GetString write SetString;
    property RenderX : String index 54 read GetString write SetString;
    property VSyncStaging : String index 55 read GetString write SetString;
    property VSyncStagingOld : String index 56 read GetString write SetString;
    property VSyncX : String index 57 read GetString write SetString;
    property VSyncPure : String index 63 read GetString write SetString;
    property ScalePure : String index 64 read GetString write SetString;
    property ShaderPure : String index 65 read GetString write SetString;
    property MIDIDeviceStaging : String index 58 read GetString write SetString;
    property MIDIDeviceStagingOld : String index 59 read GetString write SetString;
    property MIDIDeviceX : String index 60 read GetString write SetString;
    property MIDIDevicePure : String index 66 read GetString write SetString;
    { MT-32 model conf values: Staging [mt32] model / DOSBox-X mt32.model }
    property MT32ModelStaging : String index 61 read GetString write SetString;
    property MT32ModelX : String index 62 read GetString write SetString;
    property SoundCanvasModelStaging : String index 86 read GetString write SetString;
    property DeinterlacingStaging : String index 87 read GetString write SetString;
    property DeditheringStaging : String index 88 read GetString write SetString;
    property CrtColorProfileStaging : String index 89 read GetString write SetString;
    property ColorSpaceStaging : String index 90 read GetString write SetString;
    property IntegerScalingStaging : String index 91 read GetString write SetString;
    property ColorTemperatureStaging : String index 92 read GetString write SetString;
    property MouseDriverModelStaging : String index 93 read GetString write SetString;
    property MouseMoveThresholdStaging : String index 94 read GetString write SetString;
    property Ps2MouseModelStaging : String index 97 read GetString write SetString;
    property Ps2MouseModelX : String index 98 read GetString write SetString;
    property Ps2ReportRateStaging : String index 99 read GetString write SetString;
    property Ps2ReportRateX : String index 100 read GetString write SetString;
    property DiskSpeedStaging : String index 95 read GetString write SetString;
    property DiskNoiseStaging : String index 96 read GetString write SetString;
    property SblasterStaging : String index 101 read GetString write SetString;
    property SblasterX : String index 102 read GetString write SetString;
    property OplmodeStaging : String index 103 read GetString write SetString;
    property OplmodeX : String index 104 read GetString write SetString;
    property OplEmuX : String index 105 read GetString write SetString;
    property OplEmuPure : String index 106 read GetString write SetString;
    property PCSpeakerStaging : String index 107 read GetString write SetString;
    property LptDacStaging : String index 108 read GetString write SetString;
    property SBFilterStaging : String index 109 read GetString write SetString;
    property GUSFilterStaging : String index 110 read GetString write SetString;
    property GUSMemSizeX : String index 111 read GetString write SetString;
    property AWE32MemSize : String index 136 read GetString write SetString;
    property GUSTypeX : String index 112 read GetString write SetString;
    property GUSMasterVolumeX : String index 113 read GetString write SetString;
    property CrossfeedStaging : String index 114 read GetString write SetString;
    property ReverbStaging : String index 115 read GetString write SetString;
    property ChorusStaging : String index 116 read GetString write SetString;
    property PCSpeakerFilterStaging : String index 117 read GetString write SetString;
    property LptDacFilterStaging : String index 118 read GetString write SetString;
    property PS1AudioX : String index 119 read GetString write SetString;
    property FluidChorusStaging : String index 120 read GetString write SetString;
    property FluidReverbStaging : String index 121 read GetString write SetString;
    property FluidFilterStaging : String index 122 read GetString write SetString;
    property FluidChorusX : String index 123 read GetString write SetString;
    property FluidReverbX : String index 124 read GetString write SetString;
    property FluidDriverX : String index 125 read GetString write SetString;
    property MIDIBaseX : String index 126 read GetString write SetString;
    property MIDIIRQX : String index 127 read GetString write SetString;
    property MIDISampleRateX : String index 128 read GetString write SetString;
    property ReelMagic : String index 129 read GetString write SetString;
    property ReelMagicKey : String index 130 read GetString write SetString;
    property ReelMagicFCode : String index 131 read GetString write SetString;
    property CPUTypeStaging : String index 132 read GetString write SetString;
    property CPUTypeX : String index 133 read GetString write SetString;
    property CPUTypePure : String index 134 read GetString write SetString;
    property PresentationModeStaging : String index 76 read GetString write SetString;
    property DosRateStaging : String index 77 read GetString write SetString;
    property ScummVMGfxMode : String index 78 read GetString write SetString;
    property ScummVMScaler : String index 79 read GetString write SetString;
    property ScummVMScaleFactor : String index 80 read GetString write SetString;
    property ScummVMStretchMode : String index 81 read GetString write SetString;
    property ScummVMShader : String index 82 read GetString write SetString;
    property ScummVMRenderer : String index 83 read GetString write SetString;
    property ScummVMAntialiasing : String index 84 read GetString write SetString;
    property ScummVMOplDriver : String index 85 read GetString write SetString;
    property ScaleRust : String index 137 read GetString write SetString;
    property ShaderRust : String index 138 read GetString write SetString;
    property VideoRust : String index 139 read GetString write SetString;
    property MemoryRust : String index 140 read GetString write SetString;
    property CoreRust : String index 141 read GetString write SetString;
    property CPUTypeRust : String index 142 read GetString write SetString;
    property SblasterRust : String index 143 read GetString write SetString;
    property SBBaseRust : String index 144 read GetString write SetString;
    property IRQRust : String index 145 read GetString write SetString;
    property DMARust : String index 146 read GetString write SetString;
    property HDMARust : String index 147 read GetString write SetString;
    property OplmodeRust : String index 148 read GetString write SetString;
    property AWE32MemSizeRust : String index 149 read GetString write SetString;
    property GUSBaseRust : String index 150 read GetString write SetString;
    property GUSIRQRust : String index 151 read GetString write SetString;
    property GUSDMARust : String index 152 read GetString write SetString;
    property MIDIDeviceRust : String index 153 read GetString write SetString;
    property SoundCanvasModelRust : String index 154 read GetString write SetString;
    property LptDacRust : String index 155 read GetString write SetString;
    property SBFilterRust : String index 156 read GetString write SetString;
    property BlocksizeRust : String index 157 read GetString write SetString;
    property ReverbRust : String index 158 read GetString write SetString;
    property ChorusRust : String index 159 read GetString write SetString;
    property JoysticksRust : String index 160 read GetString write SetString;
    property NE2000BaseRust : String index 161 read GetString write SetString;
    property NE2000IRQRust : String index 162 read GetString write SetString;
    property GlideVoodooCardRust : String index 163 read GetString write SetString;
    property GlideVoodooScaleRust : String index 164 read GetString write SetString;
    property GlideVoodooGammaRust : String index 165 read GetString write SetString;
    property Prebuffer : String index 167 read GetString write SetString;
    property PrebufferRust : String index 166 read GetString write SetString;
    property PrinterOutputFormat : String index 168 read GetString write SetString;
    property PrinterOutputFormatRust : String index 169 read GetString write SetString;
    property PresentationModeRust : String index 170 read GetString write SetString;
    property DosRateRust : String index 171 read GetString write SetString;
    property CrossfeedRust : String index 172 read GetString write SetString;
    property ResolutionWindowRust : String index 173 read GetString write SetString;
    property Win32VersionRust : String index 174 read GetString write SetString;
    property Win32DepthRust : String index 175 read GetString write SetString;
    property Win32DesktopRust : String index 176 read GetString write SetString;
    property Win32ShimsRust : String index 177 read GetString write SetString;
    property GlideVoodooModelRust : String index 178 read GetString write SetString;
    property GlideVoodooMSAARust : String index 179 read GetString write SetString;
    property GlideVoodooAnisotropyRust : String index 180 read GetString write SetString;
    property GlideVoodooDitherRust : String index 181 read GetString write SetString;
    property GlideVoodooScaleShaderRust : String index 182 read GetString write SetString;
    property GlideVoodooReadbackRust : String index 183 read GetString write SetString;
    property PowerVRModelRust : String index 184 read GetString write SetString;
    property PowerVRFilterRust : String index 185 read GetString write SetString;
    property CompositeEraRust : String index 186 read GetString write SetString;
    property MonochromeRust : String index 187 read GetString write SetString;
    property MonitorEffectsRust : String index 188 read GetString write SetString;
    property FPURust : String index 189 read GetString write SetString;
    property BIOSPostRust : String index 190 read GetString write SetString;
    property GameFixesRust : String index 191 read GetString write SetString;
    property SerialUARTRust : String index 192 read GetString write SetString;
    property Win32FontsRust : String index 193 read GetString write SetString;
    property VeriteRiscRust : String index 194 read GetString write SetString;
    property ToadForceMemRust : String index 195 read GetString write SetString;
    property ToadForceRendererRust : String index 196 read GetString write SetString;
    property ToadForceIdentityRust : String index 197 read GetString write SetString;
    property WindowViewportStaging : String index 198 read GetString write SetString;
    property CPUTypeGeardox : String index 199 read GetString write SetString;
    property CyclesGeardox : String index 200 read GetString write SetString;
    property VideoGeardox : String index 201 read GetString write SetString;
    property MemoryGeardox : String index 202 read GetString write SetString;
    property SblasterGeardox : String index 203 read GetString write SetString;
    property IRQGeardox : String index 204 read GetString write SetString;
    property DMAGeardox : String index 205 read GetString write SetString;
    property MPU401Geardox : String index 206 read GetString write SetString;
    property MIDIDeviceGeardox : String index 207 read GetString write SetString;
    property MT32ModelGeardox : String index 208 read GetString write SetString;
    property JoysticksGeardox : String index 209 read GetString write SetString;
    property NE2000BaseGeardox : String index 210 read GetString write SetString;
    property NE2000IRQGeardox : String index 211 read GetString write SetString;
    property KeyboardLayoutGeardox : String index 212 read GetString write SetString;
    property ReportedDOSVersionGeardox : String index 213 read GetString write SetString;
    property DiskSpeedGeardox : String index 214 read GetString write SetString;
    property FPUGeardox : String index 215 read GetString write SetString;
    property MouseDriverModelGeardox : String index 216 read GetString write SetString;
    property CDSpeedRust : String index 217 read GetString write SetString;
    property CDSpeedGeardox : String index 218 read GetString write SetString;
    property CompositeGeardox : String index 219 read GetString write SetString;
    property Win32Indeo3DitherRust : String index 220 read GetString write SetString;
    property CyclesModeStaging : String index 221 read GetString write SetString;
    property ScaleGeardox : String index 222 read GetString write SetString;
    property ResolutionWindowGeardox : String index 223 read GetString write SetString;
    property UpscalerRust : String index 224 read GetString write SetString;
end;

const NR_Name=1;
      NR_GameTitle=2;

      NR_Icon=11;
      NR_GameExe=12;
      NR_GameExeMD5=13;
      NR_SetupExe=14;
      NR_SetupExeMD5=15;
      NR_GameParameters=16;
      NR_SetupParameters=17;
      NR_LoadFix=18;
      NR_LoadFixMemory=19;
      NR_CaptureFolder=20;
      NR_ExtraDirs=21;
      NR_ExtraFiles=22;
      NR_LastModification=23;
      NR_SelectedScreenshotImage=24;
      NR_IgnoreWindowsFileWarnings=25;
      NR_NoDOSBoxFailedDialog=26;
      NR_SelectedTitleImage=27;
      NR_SelectedCoverImage=28;

      NR_ExtraPrgFile=30; {30-79}
      NR_ExtraPrgFileParameter=80; {80-129}

      NR_Genre=151;
      NR_Developer=152;
      NR_Publisher=153;
      NR_Year=154;
      NR_DataDir=155;
      NR_Favorite=156;
      NR_Notes=157;
      NR_Language=158;
      NR_UserInfo=159;
      NR_WWW1Name=160;
      NR_WWW1=161;
      NR_WWW2Name=162;
      NR_WWW2=163;
      NR_WWW3Name=164;
      NR_WWW3=165;
      NR_WWW4Name=166;
      NR_WWW4=167;
      NR_WWW5Name=168;
      NR_WWW5=169;
      NR_WWW6Name=170;
      NR_WWW6=171;
      NR_WWW7Name=172;
      NR_WWW7=173;
      NR_WWW8Name=174;
      NR_WWW8=175;
      NR_WWW9Name=176;
      NR_WWW9=177;

      NR_CloseDosBoxAfterGameExit=201;
      NR_ShowConsoleWindow=202;
      NR_StartFullscreen=203;
      NR_AutoLockMouse=204;
      NR_Force2ButtonMouseMode=205;
      NR_SwapMouseButtons=206;
      NR_UseDoublebuffering=207;
      NR_AspectCorrection=208;
      NR_UseScanCodesOld=209;
      NR_UseScanCodes=210;
      NR_MouseSensitivity=211;
      NR_Render=212;
      NR_WindowResolution=213;
      NR_FullscreenResolution=214;
      NR_Scale=215;
      NR_TextModeLines=216;
      NR_Priority=217;
      NR_CustomDOSBoxDir=218;
      NR_CustomKeyMappingFile=219;
      NR_CustomDOSBoxLanguage=220;

      NR_Memory=231;
      NR_XMS=232;
      NR_EMS=233;
      NR_UMB=234;
      NR_Core=235;
      NR_Cycles=236;
      NR_CyclesUp=237;
      NR_CyclesDown=238;
      NR_CPUType=239;
      NR_FrameSkip=240;
      NR_VideoCard=241;
      NR_KeyboardLayout=242;
      NR_Codepage=243;
      NR_Serial1=244;
      NR_Serial2=245;
      NR_Serial3=246;
      NR_Serial4=247;
      NR_IPX=248;
      NR_IPXType=249;
      NR_IPXAddress=250;
      NR_IPXPort=251;
      NR_Use4DOS=252;
      NR_UseDOS32A=253;
      NR_ReportedDOSVersion=254;
      NR_NumLockStatus=255;
      NR_CapsLockStatus=256;
      NR_ScrollLockStatus=257;
      NR_VGAChipset=258;
      NR_VideoRam=259;
      NR_GlideEnabled=430;
      NR_GlideEmulation=260;
      NR_GlidePort=261;
      NR_GlideLFB=262;
      NR_GlideVoodooMem=294;
      NR_GlideVoodooCard=295;
      NR_GlideVoodooThreads=296;
      NR_GlideBilinear=297;
      NR_GlideVoodooScale=298;
      NR_GlideVoodooGamma=299;
      NR_GlidePurePerf=300;
      NR_PixelShader=263;
      NR_ShaderPreset=264;
      NR_VSync=265;
      NR_FluidSoundFont=266;
      NR_MIDIDeviceGainValue=267;
      NR_MuteWhenInactive=268;
      NR_PauseWhenInactive=269;
      NR_OnScreenInactive=270;

      NR_EnablePrinterEmulation=271;
      NR_PrinterResolution=272;
      NR_PaperWidth=273;
      NR_PaperHeight=274;
      NR_PrinterOutputFormat=275;
      NR_PrinterMultiPage=276;

      NR_NrOfMounts=281;
      NR_Mount0=282;
      NR_Mount1=283;
      NR_Mount2=284;
      NR_Mount3=285;
      NR_Mount4=286;
      NR_Mount5=287;
      NR_Mount6=288;
      NR_Mount7=289;
      NR_Mount8=290;
      NR_Mount9=291;
      NR_AutoMountCDs=292;
      NR_SecureMode=293;

      NR_MixerNosound=301;
      NR_MixerRate=302;
      NR_MixerBlocksize=303;
      NR_MixerPrebuffer=304;
      NR_MixerVolumeMasterLeft=305;
      NR_MixerVolumeMasterRight=306;
      NR_MixerVolumeDisneyLeft=307;
      NR_MixerVolumeDisneyRight=308;
      NR_MixerVolumeSpeakerLeft=309;
      NR_MixerVolumeSpeakerRight=310;
      NR_MixerVolumeGUSLeft=311;
      NR_MixerVolumeGUSRight=312;
      NR_MixerVolumeSBLeft=313;
      NR_MixerVolumeSBRight=314;
      NR_MixerVolumeFMLeft=315;
      NR_MixerVolumeFMRight=316;
      NR_MixerVolumeCDLeft=317;
      NR_MixerVolumeCDRight=318;
      NR_PureVolumeBoost=319;
      NR_PresentationMode=320;
      NR_DosRefreshRate=321;
      NR_Deinterlacing=322;
      NR_Dedithering=323;
      NR_CrtColorProfile=324;
      NR_ColorSpace=325;
      NR_ImageAdjustments=326;
      NR_ImageBrightness=327;
      NR_ImageContrast=328;
      NR_ImageSaturation=329;
      NR_ImageColorTemperature=330;
      NR_IntegerScaling=392;
      NR_MouseDriverModel=393;
      NR_MouseMoveThreshold=394;
      NR_MouseDriverOptions=395;
      NR_HardDiskSpeed=396;
      NR_FloppyDiskSpeed=397;
      NR_HardDiskNoise=398;
      NR_FloppyDiskNoise=399;
      NR_Ps2MouseEnabled=406;
      NR_Ps2MouseModel=407;
      NR_VMwareMouse=408;
      NR_VirtualBoxMouse=409;
      NR_BiosPs2=410;
      NR_CtmouseEnabled=429;
      NR_Ps2ReportRate=400;

      NR_SBType=331;
      NR_SBBase=332;
      NR_SBIRQ=333;
      NR_SBDMA=334;
      NR_SBHDMA=335;
      NR_SBMixer=336;
      NR_SBOplMode=337;
      NR_SBOplRate=338;
      NR_SBOplEmu=339;
      NR_SBCMS=340;
      NR_SBAdlibGoldSurround=498;
      NR_SBGoldplay=341;
      NR_SpeakerPCMode=342;
      NR_SpeakerLptDac=343;
      NR_SBFilter=344;
      NR_SBFilterAlwaysOn=345;
      NR_SBWarmup=346;
      NR_AWE32MemorySize=434;
      NR_AWE32RomFile=435;
      NR_GUSFilter=347;
      NR_GUSMemSize=348;
      NR_GUSType=349;
      NR_GUSMasterVolume=350;
      NR_GUSMixer=436;
      NR_VideoComposite=437;
      NR_EnableSSE2=438;
      NR_InnovaEntertainer=439;
      NR_LocalePeriod=440;
      NR_MixerSwapStereo=357;
      NR_MixerSampleAccurate=358;
      NR_MixerDCBiasCorrection=359;
      NR_MixerCompressor=360;
      NR_MixerCrossfeed=361;
      NR_MixerReverb=362;
      NR_MixerChorus=363;
      NR_SpeakerPCFilter=364;
      NR_SpeakerLptDacFilter=365;
      NR_PS1Audio=366;
      NR_PS1AudioRate=367;
      NR_FluidChorus=368;
      NR_FluidReverb=369;
      NR_FluidFilter=370;
      NR_FluidDriver=418;
      NR_MIDIBase=419;
      NR_MIDIIRQ=420;
      NR_MIDISampleRate=428;
      NR_ReelMagic=415;
      NR_ReelMagicKey=416;
      NR_ReelMagicFCode=417;
      NR_GUS=351;
      NR_GUSRate=352;
      NR_GUSBase=353;
      NR_GUSIRQ=354;
      NR_GUSDMA=355;
      NR_GUSUltraDir=356;
      NR_MIDIType=371;
      NR_MIDIDevice=372;
      NR_MIDIConfig=373;
      NR_MIDIMT32Mode=374;
      NR_MIDIMT32Time=375;
      NR_MIDIMT32Level=376;
      NR_MIDIMT32RomDir=377;
      NR_MIDIMT32Model=378;
      NR_SoundCanvasRomDir=379;
      NR_SoundCanvasModel=380;
      NR_SoundCanvasFilter=391;
      NR_SpeakerPC=381;
      NR_SpeakerRate=382;
      NR_SpeakerTandy=383;
      NR_SpeakerTandyRate=384;
      NR_SpeakerDisney=385;
      NR_JoystickType=386;
      NR_JoystickTimed=387;
      NR_JoystickAutoFire=388;
      NR_JoystickSwap34=389;
      NR_JoystickButtonwrap=390;

      NR_NE2000=401;
      NR_NE2000Base=402;
      NR_NE2000IRQ=403;
      NR_NE2000MACAddress=404;
      NR_NE2000RealInterface=405;

      NR_Innova=411;
      NR_InnovaRate=412;
      NR_InnovaBase=413;
      NR_InnovaQuality=414;

      NR_Autoexec=421;
      NR_AutoexecOverridegamestart=422;
      NR_AutoexecOverrideMount=423;
      NR_AutoexecBootImage=424;
      NR_AutoexecFinalization=425;
      NR_CustomSettings=426;
      NR_Environment=427;

      NR_LastOpenTab=431;
      NR_LastOpenTabModern=432;
      NR_ProfileMode=433;
      NR_DisableMouseAxis=29;

      NR_ScummVMGame=441;
      NR_ScummVMPath=442;
      NR_ScummVMZip=443;
      NR_ScummVMFilter=444;
      NR_ScummVMRenderMode=445;
      NR_ScummVMAutosave=446;
      NR_ScummVMLanguage=447;
      NR_ScummVMMusicVolume=448;
      NR_ScummVMSpeechVolume=449;
      NR_ScummVMSFXVolume=450;
      NR_ScummVMMIDIGain=451;
      NR_ScummVMSampleRate=452;
      NR_ScummVMMusicDriver=453;
      NR_ScummVMNativeMT32=454;
      NR_ScummVMEnableGS=455;
      NR_ScummVMMultiMIDI=456;
      NR_ScummVMTalkSpeed=457;
      NR_ScummVMSpeechMute=458;
      NR_ScummVMSubtitles=459;
      NR_ScummVMSavePath=460;
      NR_ScummVMConfirmExit=461;
      NR_ScummVMCDROM=462;
      NR_ScummVMJoystickNum=463;
      NR_ScummVMAltIntro=464;
      NR_ScummVMGFXDetails=465;
      NR_ScummVMMusicMute=466;
      NR_ScummVMObjectLabels=467;
      NR_ScummVMReverseStereo=468;
      NR_ScummVMSFXMute=469;
      NR_ScummVMWalkspeed=470;
      NR_ScummVMExtraPath=471;
      NR_ScummVMPlatform=472;
      NR_ScummVMParameters=473;
      NR_ScummVMExtraOptions=474;
      NR_ScummVMExtraVariant=475;
      NR_ScummVMHasSpecialOptions=488;
      NR_ScummVMGfxMode=476;
      NR_ScummVMScaler=477;
      NR_ScummVMScaleFactor=478;
      NR_ScummVMStretchMode=479;
      NR_ScummVMShader=480;
      NR_ScummVMFiltering=481;
      NR_ScummVMVSync=482;
      NR_ScummVMRenderer=483;
      NR_ScummVMAntialiasing=484;
      NR_ScummVMOplDriver=485;
      NR_LFN=486;
      NR_DOSUTF8FileNames=489;
      NR_WSS=487;

      NR_CommandBeforeExecution=490;
      NR_CommandAfterExecution=491;
      NR_CommandBeforeExecutionWait=492;
      NR_CommandBeforeExecutionMinimized=493;
      NR_CommandAfterExecutionMinimized=494;
      NR_CommandBeforeExecutionParallel=495;
      NR_CommandAfterExecutionParallel=496;
      NR_RunAsAdmin=497;

      NR_AddtionalChecksumFile1=500;
      NR_AddtionalChecksumFile1Checksum=501;
      NR_AddtionalChecksumFile2=502;
      NR_AddtionalChecksumFile2Checksum=503;
      NR_AddtionalChecksumFile3=504;
      NR_AddtionalChecksumFile3Checksum=505;
      NR_AddtionalChecksumFile4=506;
      NR_AddtionalChecksumFile4Checksum=507;
      NR_AddtionalChecksumFile5=508;
      NR_AddtionalChecksumFile5Checksum=509;
      NR_Win32=510;
      NR_Win32Version=511;
      NR_Win32Depth=512;
      NR_Win32Desktop=513;
      NR_Win32Shims=514;
      NR_GlideVoodooModel=515;
      NR_GlideVoodooMSAA=516;
      NR_GlideVoodooAnisotropy=517;
      NR_GlideVoodooDither=518;
      NR_GlideVoodooScaleShader=519;
      NR_GlideVoodooReadback=520;
      NR_PowerVR=521;
      NR_PowerVRModel=522;
      NR_PowerVRFilter=523;
      NR_CompositeEra=524;
      NR_Monochrome=525;
      NR_MonitorEffects=526;
      NR_RecordShader=527;
      NR_FPU=528;
      NR_AutoFPS=529;
      NR_DPMI=530;
      NR_BIOSPost=531;
      NR_AnsiSys=532;
      NR_GUSDrive=533;
      NR_MixerReverbMix=534;
      NR_MixerChorusMix=535;
      NR_Pit2GateAtStart=536;
      NR_GameFixes=537;
      NR_GameFixesOff=538;
      NR_JoystickDeadzone=539;
      NR_SerialUART=540;
      NR_SerialModemTelnet=541;
      NR_VeriteRisc=542;
      NR_VeriteMhz=543;
      NR_VeriteRom=544;
      NR_ToadForceMemory=545;
      NR_ToadForceRenderer=546;
      NR_ToadForceGamma=547;
      NR_ToadForceIdentity=548;
      NR_CrtCurvature=549;
      NR_CrtGlow=550;
      NR_Win32DLLs=551;
      NR_Win32DLLsReplace=552;
      NR_Win32Fonts=553;
      NR_Win32FontsDir=554;
      NR_Rewind=555;
      NR_RewindMemory=556;
      NR_WindowViewport=557;
      NR_WindowViewportFixedWidth=558;
      NR_WindowViewportFixedHeight=559;
      NR_WindowViewportPercent=560;
      NR_WindowViewportRelativeWidth=561;
      NR_WindowViewportRelativeHeight=562;
      NR_PrinterDevice=563;
      NR_PrinterFontPath=564;
      NR_CDSpeed=565;
      NR_Win32Indeo3Dither=566;
      NR_CyclesProtected=567;
      NR_Upscaler=568;
      NR_RewindInterval=569;


const ScummVMSettings : Array[0..45] of Integer =(
  NR_ScummVMGame, NR_ScummVMPath, NR_ScummVMZip, NR_ScummVMFilter, NR_ScummVMRenderMode, NR_ScummVMAutosave,
  NR_ScummVMLanguage, NR_ScummVMMusicVolume, NR_ScummVMSpeechVolume, NR_ScummVMSFXVolume, NR_ScummVMMIDIGain,
  NR_ScummVMSampleRate, NR_ScummVMMusicDriver, NR_ScummVMNativeMT32, NR_ScummVMEnableGS, NR_ScummVMMultiMIDI,
  NR_ScummVMTalkSpeed, NR_ScummVMSpeechMute, NR_ScummVMSubtitles, NR_ScummVMSavePath, NR_ScummVMConfirmExit,
  NR_ScummVMCDROM, NR_ScummVMJoystickNum, NR_ScummVMAltIntro, NR_ScummVMGFXDetails, NR_ScummVMMusicMute,
  NR_ScummVMObjectLabels, NR_ScummVMReverseStereo, NR_ScummVMSFXMute, NR_ScummVMWalkspeed, NR_ScummVMExtraPath,
  NR_ScummVMPlatform, NR_ScummVMParameters, NR_ScummVMExtraOptions, NR_ScummVMExtraVariant, NR_ScummVMHasSpecialOptions,
  NR_ScummVMGfxMode, NR_ScummVMScaler, NR_ScummVMScaleFactor, NR_ScummVMStretchMode, NR_ScummVMShader,
  NR_ScummVMFiltering, NR_ScummVMVSync, NR_ScummVMRenderer, NR_ScummVMAntialiasing, NR_ScummVMOplDriver
);

Type TGameDBH=class;

     TGameH=class(TBasePrgSetup)
  protected
    FDosBoxKind : TDOSBoxKind;
    FGameDB : TGameDBH;
    Procedure InitData;
    Function GetExtraPrgFile(I : Integer) : String;
    Procedure SetExtraPrgFile(I : Integer; S : String);
    Function GetExtraPrgFileParameter(I : Integer) : String;
    Procedure SetExtraPrgFileParameter(I : Integer; S : String);
    function GetMount(I: Integer): String;
    procedure SetMount(I: Integer; const Value: String);
    Function GetLicense : String;
    function GetWWWNameString(I: Integer): String;
    function GetPlainWWWNameString(I: Integer): String;
    function GetWWWString(I: Integer): String;
    procedure SetWWWNameString(I: Integer; const Value: String);
    procedure SetWWWString(I: Integer; const Value: String);
  public
    CacheName, CacheNameUpper : String;
    CacheGenre, CacheGenreUpper : String;
    CacheDeveloper, CacheDeveloperUpper : String;
    CachePublisher, CachePublisherUpper : String;
    CacheYear, CacheYearUpper : String;
    CacheLanguage, CacheLanguageUpper : String;
    CacheUserInfo : String;

    procedure SetDosBoxKind(const PreviousCustomDOSBoxDir, NewCustomDOSBoxDir: String); virtual;
    procedure SetString(const Index: Integer; const Value: String); reintroduce;

    Constructor Create(const ASetupFile : String); overload;
    Constructor CreateDelayed(const ASetupFile : String; const ATimeStampCheck : Boolean);
    Constructor Create(const ABasePrgSetup : TBasePrgSetup); overload;
    Destructor Destroy; override;
    Procedure UpdateFile; override;
    Procedure CreateConfFile; virtual;

    Procedure LoadCache;
    Procedure ReloadINI; override;
    Procedure RenameINI(const NewFile : String); override;
    Procedure AssignFrom(const ABasePrgSetup : TBasePrgSetup); reintroduce;
    Procedure AssignFromButKeepScummVMSettings(const AGame : TGameH);
    function MIDIDeviceIs(const Device: String): Boolean;
    function isGlideEnabled: Boolean;
    function ResolveGameTitle: String;

    property GameDB : TGameDBH read FGameDB write FGameDB;

    property Name : String index NR_Name read GetString write SetString;
    property GameTitle : String index NR_GameTitle read GetString write SetString;

    property Icon : String index NR_Icon read GetString write SetString;
    property GameExe : String index NR_GameExe read GetString write SetString;
    property GameExeMD5 : String index NR_GameExeMD5 read GetString write SetString;
    property SetupExe : String index NR_SetupExe read GetString write SetString;
    property SetupExeMD5 : String index NR_SetupExeMD5 read GetString write SetString;
    property GameParameters : String index NR_GameParameters read GetString write SetString;
    property SetupParameters : String index NR_SetupParameters read GetString write SetString;
    property LoadFix : Boolean index NR_LoadFix read GetBoolean write SetBoolean;
    property LoadFixMemory : Integer index NR_LoadFixMemory read GetInteger write SetInteger;
    property CaptureFolder : String index NR_CaptureFolder read GetString write SetString;
    property ExtraDirs : String index NR_ExtraDirs read GetString write SetString;
    property ExtraFiles : String index NR_ExtraFiles read GetString write SetString;
    property LastModification : String index NR_LastModification read GetString write SetString;
    property SelectedScreenshotImage : String index NR_SelectedScreenshotImage read GetString write SetString;
    property IgnoreWindowsFileWarnings : Boolean index NR_IgnoreWindowsFileWarnings read GetBoolean write SetBoolean;
    property NoDOSBoxFailedDialog : Boolean index NR_NoDOSBoxFailedDialog read GetBoolean write SetBoolean;
    { Cached path for main-form screenshot pane; empty = run pick algo. }
    property SelectedTitleImage : String index NR_SelectedTitleImage read GetString write SetString;
    property SelectedCoverImage : String index NR_SelectedCoverImage read GetString write SetString;

    property ExtraPrgFile[I : Integer] : String read GetExtraPrgFile write SetExtraPrgFile;
    property ExtraPrgFileParameter[I : Integer] : String read GetExtraPrgFileParameter write SetExtraPrgFileParameter;

    property Genre : String index NR_Genre read GetString write SetString;
    property Developer : String index NR_Developer read GetString write SetString;
    property Publisher : String index NR_Publisher read GetString write SetString;
    property Year : String index NR_Year read GetString write SetString;
    property DataDir : String index NR_DataDir read GetString write SetString;
    property Favorite : Boolean index NR_Favorite read GetBoolean write SetBoolean;
    property Notes : String index NR_Notes read GetString write SetString;
    property WWWNamePlain[I : Integer] : String read GetPlainWWWNameString;
    property WWWName[I : Integer] : String read GetWWWNameString write SetWWWNameString;
    property WWW[I : Integer] : String read GetWWWString write SetWWWString;
    property Language : String index NR_Language read GetString write SetString;
    property UserInfo : String index NR_UserInfo read GetString write SetString;
    property License : String read GetLicense;

    property CloseDosBoxAfterGameExit : Boolean index NR_CloseDosBoxAfterGameExit read GetBoolean write SetBoolean;
    property ShowConsoleWindow : Integer index NR_ShowConsoleWindow read GetInteger write SetInteger;
    property StartFullscreen : Boolean index NR_StartFullscreen read GetBoolean write SetBoolean;
    property AutoLockMouse : Boolean index NR_AutoLockMouse read GetBoolean write SetBoolean;
    property Force2ButtonMouseMode : Boolean index NR_Force2ButtonMouseMode read GetBoolean write SetBoolean;
    property SwapMouseButtons : Boolean index NR_SwapMouseButtons read GetBoolean write SetBoolean;
    property UseDoublebuffering : Boolean index NR_UseDoublebuffering read GetBoolean write SetBoolean;
    property AspectCorrection : Boolean index NR_AspectCorrection read GetBoolean write SetBoolean;
    property UseScanCodesOld : Boolean index NR_UseScanCodesOld read GetBoolean write SetBoolean;
    property UseScanCodes : Boolean index NR_UseScanCodes read GetBoolean write SetBoolean;
    property MouseSensitivity : Integer index NR_MouseSensitivity read GetInteger write SetInteger;
    property DisableMouseAxis : String index NR_DisableMouseAxis read GetString write SetString;
    property MouseDriverModel : String index NR_MouseDriverModel read GetString write SetString;
    property MouseMoveThreshold : String index NR_MouseMoveThreshold read GetString write SetString;
    property MouseDriverOptions : String index NR_MouseDriverOptions read GetString write SetString;
    property Ps2MouseEnabled : Boolean index NR_Ps2MouseEnabled read GetBoolean write SetBoolean;
    property Ps2MouseModel : String index NR_Ps2MouseModel read GetString write SetString;
    property VMwareMouse : Boolean index NR_VMwareMouse read GetBoolean write SetBoolean;
    property VirtualBoxMouse : Boolean index NR_VirtualBoxMouse read GetBoolean write SetBoolean;
    property BiosPs2 : Boolean index NR_BiosPs2 read GetBoolean write SetBoolean;
    property CtmouseEnabled : Boolean index NR_CtmouseEnabled read GetBoolean write SetBoolean;
    property Ps2ReportRate : String index NR_Ps2ReportRate read GetString write SetString;
    property HardDiskSpeed : String index NR_HardDiskSpeed read GetString write SetString;
    property FloppyDiskSpeed : String index NR_FloppyDiskSpeed read GetString write SetString;
    property CDSpeed : String index NR_CDSpeed read GetString write SetString;
    property HardDiskNoise : String index NR_HardDiskNoise read GetString write SetString;
    property FloppyDiskNoise : String index NR_FloppyDiskNoise read GetString write SetString;
    property Render : String index NR_Render read GetString write SetString;
    property WindowResolution : String index NR_WindowResolution read GetString write SetString;
    property FullscreenResolution : String index NR_FullscreenResolution read GetString write SetString;
    property Scale : String index NR_Scale read GetString write SetString;
    property TextModeLines : Integer index NR_TextModeLines read GetInteger write SetInteger;
    property Priority : String index NR_Priority read GetString write SetString;
    property CustomDOSBoxDir : String index NR_CustomDOSBoxDir read GetString write SetString;
    property CustomKeyMappingFile : String index NR_CustomKeyMappingFile read GetString write SetString;
    property CustomDOSBoxLanguage : String index NR_CustomDOSBoxLanguage read GetString write SetString;

    property DosBoxKind : TDOSBoxKind read FDosBoxKind;

    property Memory : Integer index NR_Memory read Getinteger write SetInteger;
    property XMS : Boolean index NR_XMS read GetBoolean write SetBoolean;
    property EMS : Boolean index NR_EMS read GetBoolean write SetBoolean;
    property UMB : Boolean index NR_UMB read GetBoolean write SetBoolean;
    property Core : String index NR_Core read GetString write SetString;
    property Cycles : String index NR_Cycles read GetString write SetString;
    property CyclesProtected : String index NR_CyclesProtected read GetString write SetString;
    property CyclesUp : Integer index NR_CyclesUp read GetInteger write SetInteger;
    property CyclesDown : Integer index NR_CyclesDown read GetInteger write SetInteger;
    property CPUType : String index NR_CPUType read GetString write SetString;
    property EnableSSE2 : Boolean index NR_EnableSSE2 read GetBoolean write SetBoolean;
    property FPU : String index NR_FPU read GetString write SetString;
    property AutoFPS : String index NR_AutoFPS read GetString write SetString;
    property DPMI : Boolean index NR_DPMI read GetBoolean write SetBoolean;
    property BIOSPost : String index NR_BIOSPost read GetString write SetString;
    property AnsiSys : Boolean index NR_AnsiSys read GetBoolean write SetBoolean;
    property FrameSkip : Integer index NR_FrameSkip read GetInteger write SetInteger;
    property VideoCard : String index NR_VideoCard read GetString write SetString;
    property KeyboardLayout : String index NR_KeyboardLayout read GetString write SetString;
    property Codepage : String index NR_Codepage read GetString write SetString;
    property LocalePeriod : String index NR_LocalePeriod read GetString write SetString;
    property Serial1 : String index NR_Serial1 read GetString write SetString;
    property Serial2 : String index NR_Serial2 read GetString write SetString;
    property Serial3 : String index NR_Serial3 read GetString write SetString;
    property Serial4 : String index NR_Serial4 read GetString write SetString;
    property IPX : Boolean index NR_IPX read GetBoolean write SetBoolean;
    property IPXType : String index NR_IPXType read GetString write SetString;
    property IPXAddress : String index NR_IPXAddress read GetString write SetString;
    property IPXPort : String index NR_IPXPort read GetString write SetString;
    property Use4DOS : Boolean index NR_Use4DOS read GetBoolean write SetBoolean;
    property UseDOS32A : Boolean index NR_UseDOS32A read GetBoolean write SetBoolean;
    property ReportedDOSVersion : String index NR_ReportedDOSVersion read GetString write SetString;
    property LFN : String index NR_LFN read GetString write SetString;
    property DOSUTF8FileNames : Boolean index NR_DOSUTF8FileNames read GetBoolean write SetBoolean;
    property NumLockStatus : String index NR_NumLockStatus read GetString write SetString;
    property CapsLockStatus : String index NR_CapsLockStatus read GetString write SetString;
    property ScrollLockStatus : String index NR_ScrollLockStatus read GetString write SetString;
    property VGAChipset : String index NR_VGAChipset read GetString write SetString;
    property VideoRam : Integer index NR_VideoRam read GetInteger write SetInteger;
    property GlideEnabled : Boolean index NR_GlideEnabled read GetBoolean write SetBoolean;
    property GlideEmulation : String index NR_GlideEmulation read GetString write SetString;
    property GlidePort : String index NR_GlidePort read GetString write SetString;
    property GlideLFB : String index NR_GlideLFB read GetString write SetString;
    property GlideVoodooMem : String index NR_GlideVoodooMem read GetString write SetString;
    property GlideVoodooCard : String index NR_GlideVoodooCard read GetString write SetString;
    property GlideVoodooThreads : String index NR_GlideVoodooThreads read GetString write SetString;
    property GlideBilinear : String index NR_GlideBilinear read GetString write SetString;
    property GlideVoodooScale : String index NR_GlideVoodooScale read GetString write SetString;
    property GlideVoodooGamma : String index NR_GlideVoodooGamma read GetString write SetString;
    property GlidePurePerf : String index NR_GlidePurePerf read GetString write SetString;
    property GlideVoodooModel : String index NR_GlideVoodooModel read GetString write SetString;
    property GlideVoodooMSAA : String index NR_GlideVoodooMSAA read GetString write SetString;
    property GlideVoodooAnisotropy : String index NR_GlideVoodooAnisotropy read GetString write SetString;
    property GlideVoodooDither : String index NR_GlideVoodooDither read GetString write SetString;
    property GlideVoodooScaleShader : String index NR_GlideVoodooScaleShader read GetString write SetString;
    property GlideVoodooReadback : String index NR_GlideVoodooReadback read GetString write SetString;
    property PowerVREnabled : Boolean index NR_PowerVR read GetBoolean write SetBoolean;
    property PowerVRModel : String index NR_PowerVRModel read GetString write SetString;
    property PowerVRFilter : String index NR_PowerVRFilter read GetString write SetString;
    property PixelShader : String index NR_PixelShader read GetString write SetString;
    property ShaderPreset : String index NR_ShaderPreset read GetString write SetString;
    { Staging: [sdl] vsync; DOSBox-X: [vsync] vsyncmode. Empty = omit from conf. }
    property VSync : String index NR_VSync read GetString write SetString;
    property PresentationMode : String index NR_PresentationMode read GetString write SetString;
    property DosRefreshRate : String index NR_DosRefreshRate read GetString write SetString;
    property Deinterlacing : String index NR_Deinterlacing read GetString write SetString;
    property Dedithering : String index NR_Dedithering read GetString write SetString;
    property CrtColorProfile : String index NR_CrtColorProfile read GetString write SetString;
    property ColorSpace : String index NR_ColorSpace read GetString write SetString;
    property ImageAdjustments : Boolean index NR_ImageAdjustments read GetBoolean write SetBoolean;
    property ImageBrightness : Integer index NR_ImageBrightness read GetInteger write SetInteger;
    property ImageContrast : Integer index NR_ImageContrast read GetInteger write SetInteger;
    property ImageSaturation : Integer index NR_ImageSaturation read GetInteger write SetInteger;
    property ImageColorTemperature : String index NR_ImageColorTemperature read GetString write SetString;
    property IntegerScaling : String index NR_IntegerScaling read GetString write SetString;
    property VideoComposite : String index NR_VideoComposite read GetString write SetString;
    property CompositeEra : String index NR_CompositeEra read GetString write SetString;
    property Monochrome : String index NR_Monochrome read GetString write SetString;
    property MonitorEffects : String index NR_MonitorEffects read GetString write SetString;
    property RecordShader : Boolean index NR_RecordShader read GetBoolean write SetBoolean;
    { Staging/X FluidSynth SoundFont path. Empty = unset / omit from conf. }
    property FluidSoundFont : String index NR_FluidSoundFont read GetString write SetString;
    { Staging/X FluidSynth gain percent as string "1".."800". Empty = unset / omit. }
    property MIDIDeviceGainValue : String index NR_MIDIDeviceGainValue read GetString write SetString;
    { Pure only: empty = omit dosbox_pure_volume_* (except midi). Snapped Pure step string e.g. "1.0". }
    property PureVolumeBoost : String index NR_PureVolumeBoost read GetString write SetString;
    { Legacy profile flags; prefer OnScreenInactive. Kept for reading old confs. }
    property MuteWhenInactive : Boolean index NR_MuteWhenInactive read GetBoolean write SetBoolean;
    property PauseWhenInactive : Boolean index NR_PauseWhenInactive read GetBoolean write SetBoolean;
    { Staging inactive-window mode: Ord(TScreenInactiveMode) 0=do nothing, 1=mute, 2=pause. }
    property OnScreenInactive : Integer index NR_OnScreenInactive read GetInteger write SetInteger;

    property EnablePrinterEmulation : Boolean index NR_EnablePrinterEmulation read GetBoolean write SetBoolean;
    property PrinterResolution : Integer index NR_PrinterResolution read GetInteger write SetInteger;
    property PaperWidth : Integer index NR_PaperWidth read GetInteger write SetInteger;
    property PaperHeight : Integer index NR_PaperHeight read GetInteger write SetInteger;
    property PrinterOutputFormat : String index NR_PrinterOutputFormat read GetString write SetString;
    property PrinterMultiPage : Boolean index NR_PrinterMultiPage read GetBoolean write SetBoolean;

    property NrOfMounts : Integer index NR_NrOfMounts read GetInteger write SetInteger;
    property Mount0 : String index NR_Mount0 read GetString write SetString;
    property Mount1 : String index NR_Mount1 read GetString write SetString;
    property Mount2 : String index NR_Mount2 read GetString write SetString;
    property Mount3 : String index NR_Mount3 read GetString write SetString;
    property Mount4 : String index NR_Mount4 read GetString write SetString;
    property Mount5 : String index NR_Mount5 read GetString write SetString;
    property Mount6 : String index NR_Mount6 read GetString write SetString;
    property Mount7 : String index NR_Mount7 read GetString write SetString;
    property Mount8 : String index NR_Mount8 read GetString write SetString;
    property Mount9 : String index NR_Mount9 read GetString write SetString;
    property AutoMountCDs : Boolean index NR_AutoMountCDs read GetBoolean write SetBoolean;
    property SecureMode : Boolean index NR_SecureMode read GetBoolean write SetBoolean;
    property Mount[I : Integer] : String read GetMount write SetMount;

    property MixerNosound : Boolean index NR_MixerNosound read GetBoolean write SetBoolean;
    property MixerRate : Integer index NR_MixerRate read GetInteger write SetInteger;
    property MixerBlocksize : Integer index NR_MixerBlocksize read GetInteger write SetInteger;
    property MixerPrebuffer : integer index NR_MixerPrebuffer read GetInteger write SetInteger;
    property MixerVolumeMasterLeft : Integer index NR_MixerVolumeMasterLeft read GetInteger write SetInteger;
    property MixerVolumeMasterRight : Integer index NR_MixerVolumeMasterRight read GetInteger write SetInteger;
    property MixerVolumeDisneyLeft : Integer index NR_MixerVolumeDisneyLeft read GetInteger write SetInteger;
    property MixerVolumeDisneyRight : Integer index NR_MixerVolumeDisneyRight read GetInteger write SetInteger;
    property MixerVolumeSpeakerLeft : Integer index NR_MixerVolumeSpeakerLeft read GetInteger write SetInteger;
    property MixerVolumeSpeakerRight : Integer index NR_MixerVolumeSpeakerRight read GetInteger write SetInteger;
    property MixerVolumeGUSLeft : Integer index NR_MixerVolumeGUSLeft read GetInteger write SetInteger;
    property MixerVolumeGUSRight : Integer index NR_MixerVolumeGUSRight read GetInteger write SetInteger;
    property MixerVolumeSBLeft : Integer index NR_MixerVolumeSBLeft read GetInteger write SetInteger;
    property MixerVolumeSBRight : Integer index NR_MixerVolumeSBRight read GetInteger write SetInteger;
    property MixerVolumeFMLeft : Integer index NR_MixerVolumeFMLeft read GetInteger write SetInteger;
    property MixerVolumeFMRight : Integer index NR_MixerVolumeFMRight read GetInteger write SetInteger;
    property MixerVolumeCDLeft : Integer index NR_MixerVolumeCDLeft read GetInteger write SetInteger;
    property MixerVolumeCDRight : Integer index NR_MixerVolumeCDRight read GetInteger write SetInteger;
    property SBType : String index NR_SBType read GetString write SetString;
    property SBBase : String index NR_SBBase read GetString write SetString;
    property SBIRQ : Integer index NR_SBIRQ read GetInteger write SetInteger;
    property SBDMA : Integer index NR_SBDMA read GetInteger write SetInteger;
    property SBHDMA : Integer index NR_SBHDMA read GetInteger write SetInteger;
    property SBMixer : Boolean index NR_SBMixer read GetBoolean write SetBoolean;
    property SBOplMode : String index NR_SBOplMode read GetString write SetString;
    property SBOplRate : Integer index NR_SBOplRate read GetInteger write SetInteger;
    property SBOplEmu : String index NR_SBOplEmu read GetString write SetString;
    property SBCMS : Boolean index NR_SBCMS read GetBoolean write SetBoolean;
    property SBAdlibGoldSurround : Boolean index NR_SBAdlibGoldSurround read GetBoolean write SetBoolean;
    property SBGoldplay : Boolean index NR_SBGoldplay read GetBoolean write SetBoolean;
    property SBFilter : String index NR_SBFilter read GetString write SetString;
    property SBFilterAlwaysOn : Boolean index NR_SBFilterAlwaysOn read GetBoolean write SetBoolean;
    property SBWarmup : Integer index NR_SBWarmup read GetInteger write SetInteger;
    property AWE32MemorySize : String index NR_AWE32MemorySize read GetString write SetString;
    property AWE32RomFile : String index NR_AWE32RomFile read GetString write SetString;
    property GUS : Boolean index NR_GUS read GetBoolean write SetBoolean;
    property GUSRate : Integer index NR_GUSRate read GetInteger write SetInteger;
    property GUSBase : String index NR_GUSBase read GetString write SetString;
    property GUSIRQ : Integer index NR_GUSIRQ read GetInteger write SetInteger;
    property GUSDMA : Integer index NR_GUSDMA read GetInteger write SetInteger;
    property GUSUltraDir : String index NR_GUSUltraDir read GetString write SetString;
    property GUSDrive : String index NR_GUSDrive read GetString write SetString;
    property GUSFilter : String index NR_GUSFilter read GetString write SetString;
    property GUSMemSize : String index NR_GUSMemSize read GetString write SetString;
    property GUSType : String index NR_GUSType read GetString write SetString;
    property GUSMasterVolume : String index NR_GUSMasterVolume read GetString write SetString;
    property GUSMixer : Boolean index NR_GUSMixer read GetBoolean write SetBoolean;
    property MIDIType : String index NR_MIDIType read GetString write SetString;
    property MIDIDevice : String index NR_MIDIDevice read GetString write SetString;
    property MIDIConfig : String index NR_MIDIConfig read GetString write SetString;
    property MIDIMT32Mode : String index NR_MIDIMT32Mode read GetString write SetString;
    property MIDIMT32Time : String index NR_MIDIMT32Time read GetString write SetString;
    property MIDIMT32Level : String index NR_MIDIMT32Level read GetString write SetString;
    property MIDIMT32RomDir : String index NR_MIDIMT32RomDir read GetString write SetString;
    property MIDIMT32Model : String index NR_MIDIMT32Model read GetString write SetString;
    property SoundCanvasRomDir : String index NR_SoundCanvasRomDir read GetString write SetString;
    property SoundCanvasModel : String index NR_SoundCanvasModel read GetString write SetString;
    property SoundCanvasFilter : Boolean index NR_SoundCanvasFilter read GetBoolean write SetBoolean;
    property SpeakerPC : Boolean index NR_SpeakerPC read GetBoolean write SetBoolean;
    property SpeakerRate : Integer index NR_SpeakerRate read GetInteger write SetInteger;
    property SpeakerTandy : String index NR_SpeakerTandy read GetString write SetString;
    property SpeakerTandyRate : Integer index NR_SpeakerTandyRate read GetInteger write SetInteger;
    property SpeakerDisney : Boolean index NR_SpeakerDisney read GetBoolean write SetBoolean;
    property SpeakerPCMode : String index NR_SpeakerPCMode read GetString write SetString;
    property SpeakerLptDac : String index NR_SpeakerLptDac read GetString write SetString;
    property MixerSwapStereo : Boolean index NR_MixerSwapStereo read GetBoolean write SetBoolean;
    property MixerSampleAccurate : Boolean index NR_MixerSampleAccurate read GetBoolean write SetBoolean;
    property MixerDCBiasCorrection : Boolean index NR_MixerDCBiasCorrection read GetBoolean write SetBoolean;
    property MixerCompressor : Boolean index NR_MixerCompressor read GetBoolean write SetBoolean;
    property MixerCrossfeed : String index NR_MixerCrossfeed read GetString write SetString;
    property MixerReverb : String index NR_MixerReverb read GetString write SetString;
    property MixerChorus : String index NR_MixerChorus read GetString write SetString;
    property MixerReverbMix : String index NR_MixerReverbMix read GetString write SetString;
    property MixerChorusMix : String index NR_MixerChorusMix read GetString write SetString;
    property Pit2GateAtStart : Boolean index NR_Pit2GateAtStart read GetBoolean write SetBoolean;
    property SpeakerPCFilter : String index NR_SpeakerPCFilter read GetString write SetString;
    property SpeakerLptDacFilter : String index NR_SpeakerLptDacFilter read GetString write SetString;
    property PS1Audio : Boolean index NR_PS1Audio read GetBoolean write SetBoolean;
    property PS1AudioRate : String index NR_PS1AudioRate read GetString write SetString;
    property WSS : Boolean index NR_WSS read GetBoolean write SetBoolean;
    property FluidChorus : String index NR_FluidChorus read GetString write SetString;
    property FluidReverb : String index NR_FluidReverb read GetString write SetString;
    property FluidFilter : String index NR_FluidFilter read GetString write SetString;
    property FluidDriver : String index NR_FluidDriver read GetString write SetString;
    property MIDIBase : String index NR_MIDIBase read GetString write SetString;
    property MIDIIRQ : String index NR_MIDIIRQ read GetString write SetString;
    property MIDISampleRate : String index NR_MIDISampleRate read GetString write SetString;
    property ReelMagic : String index NR_ReelMagic read GetString write SetString;
    property ReelMagicKey : String index NR_ReelMagicKey read GetString write SetString;
    property ReelMagicFCode : String index NR_ReelMagicFCode read GetString write SetString;
    property JoystickType : String index NR_JoystickType read GetString write SetString;
    property JoystickTimed : Boolean index NR_JoystickTimed read GetBoolean write SetBoolean;
    property JoystickAutoFire : Boolean index NR_JoystickAutoFire read GetBoolean write SetBoolean;
    property JoystickSwap34 : Boolean index NR_JoystickSwap34 read GetBoolean write SetBoolean;
    property JoystickButtonwrap : Boolean index NR_JoystickButtonwrap read GetBoolean write SetBoolean;

    property NE2000 : Boolean index NR_NE2000 read GetBoolean write SetBoolean;
    property NE2000Base : String index NR_NE2000Base read GetString write SetString;
    property NE2000IRQ : Integer index NR_NE2000IRQ read GetInteger write SetInteger;
    property NE2000MACAddress : String index NR_NE2000MACAddress read GetString write SetString;
    property NE2000RealInterface : String index NR_NE2000RealInterface read GetString write SetString;

    property Innova : Boolean index NR_Innova read GetBoolean write SetBoolean;
    property InnovaRate : Integer index NR_InnovaRate read GetInteger write SetInteger;
    property InnovaBase : String index NR_InnovaBase read GetString write SetString;
    property InnovaQuality : Integer index NR_InnovaQuality read GetInteger write SetInteger;
    property InnovaEntertainer : Boolean index NR_InnovaEntertainer read GetBoolean write SetBoolean;

    property Autoexec : String index NR_Autoexec read GetString write SetString;
    property AutoexecOverridegamestart : Boolean index NR_AutoexecOverridegamestart read GetBoolean write SetBoolean;
    property AutoexecOverrideMount : Boolean index NR_AutoexecOverrideMount read GetBoolean write SetBoolean;
    property AutoexecBootImage : String index NR_AutoexecBootImage read GetString write SetString;
    property AutoexecFinalization : String index NR_AutoexecFinalization read GetString write SetString;

    property CustomSettings : String index NR_CustomSettings read GetString write SetString;
    property Environment : String index NR_Environment read GetString write SetString;

    property LastOpenTab : Integer index NR_LastOpenTab read GetInteger write SetInteger;
    property LastOpenTabModern : Integer index NR_LastOpenTabModern read GetInteger write SetInteger;

    property ProfileMode : String index NR_ProfileMode read GetString write SetString;

    property ScummVMGame : String index NR_ScummVMGame read GetString write SetString;
    property ScummVMPath : String index NR_ScummVMPath read GetString write SetString;
    property ScummVMZip : String index NR_ScummVMZip read GetString write SetString;
    property ScummVMFilter : String index NR_ScummVMFilter read GetString write SetString;
    property ScummVMRenderMode : String index NR_ScummVMRenderMode read GetString write SetString;
    property ScummVMAutosave : Integer index NR_ScummVMAutosave read GetInteger write SetInteger;
    property ScummVMLanguage : String index NR_ScummVMLanguage read GetString write SetString;
    property ScummVMMusicVolume : Integer index NR_ScummVMMusicVolume read GetInteger write SetInteger;
    property ScummVMSpeechVolume : Integer index NR_ScummVMSpeechVolume read GetInteger write SetInteger;
    property ScummVMSFXVolume : Integer index NR_ScummVMSFXVolume read GetInteger write SetInteger;
    property ScummVMMIDIGain : Integer index NR_ScummVMMIDIGain read GetInteger write SetInteger;
    property ScummVMSampleRate : Integer index NR_ScummVMSampleRate read GetInteger write SetInteger;
    property ScummVMMusicDriver : String index NR_ScummVMMusicDriver read GetString write SetString;
    property ScummVMNativeMT32 : Boolean index NR_ScummVMNativeMT32 read GetBoolean write SetBoolean;
    property ScummVMEnableGS : Boolean index NR_ScummVMEnableGS read GetBoolean write SetBoolean;
    property ScummVMMultiMIDI : Boolean index NR_ScummVMMultiMIDI read GetBoolean write SetBoolean;
    property ScummVMTalkSpeed : Integer index NR_ScummVMTalkSpeed read GetInteger write SetInteger;
    property ScummVMSpeechMute : Boolean index NR_ScummVMSpeechMute read GetBoolean write SetBoolean;
    property ScummVMSubtitles : Boolean index NR_ScummVMSubtitles read GetBoolean write SetBoolean;
    property ScummVMSavePath : String index NR_ScummVMSavePath read GetString write SetString;
    property ScummVMConfirmExit : Boolean index NR_ScummVMConfirmExit read GetBoolean write SetBoolean;
    property ScummVMCDROM : Integer index NR_ScummVMCDROM read GetInteger write SetInteger;
    property ScummVMJoystickNum : Integer index NR_ScummVMJoystickNum read GetInteger write SetInteger;
    property ScummVMAltIntro : Boolean index NR_ScummVMAltIntro read GetBoolean write SetBoolean;
    property ScummVMGFXDetails : Integer index NR_ScummVMGFXDetails read GetInteger write SetInteger;
    property ScummVMMusicMute : Boolean index NR_ScummVMMusicMute read GetBoolean write SetBoolean;
    property ScummVMObjectLabels : Boolean index NR_ScummVMObjectLabels read GetBoolean write SetBoolean;
    property ScummVMReverseStereo : Boolean index NR_ScummVMReverseStereo read GetBoolean write SetBoolean;
    property ScummVMSFXMute : Boolean index NR_ScummVMSFXMute read GetBoolean write SetBoolean;
    property ScummVMWalkspeed : Integer index NR_ScummVMWalkspeed read GetInteger write SetInteger;
    property ScummVMExtraPath : String index NR_ScummVMExtraPath read GetString write SetString;
    property ScummVMPlatform : String index NR_ScummVMPlatform read GetString write SetString;
    property ScummVMParameters : String index NR_ScummVMParameters read GetString write SetString;
    property ScummVMExtraOptions : String index NR_ScummVMExtraOptions read GetString write SetString; { legacy alias }
    property ScummGameOptions : String index NR_ScummVMExtraOptions read GetString write SetString;
    property ScummVMExtraVariant : String index NR_ScummVMExtraVariant read GetString write SetString;
    property ScummVMHasSpecialOptions : String index NR_ScummVMHasSpecialOptions read GetString write SetString;
    property ScummVMGfxMode : String index NR_ScummVMGfxMode read GetString write SetString;
    property ScummVMScaler : String index NR_ScummVMScaler read GetString write SetString;
    property ScummVMScaleFactor : String index NR_ScummVMScaleFactor read GetString write SetString;
    property ScummVMStretchMode : String index NR_ScummVMStretchMode read GetString write SetString;
    property ScummVMShader : String index NR_ScummVMShader read GetString write SetString;
    property ScummVMFiltering : Boolean index NR_ScummVMFiltering read GetBoolean write SetBoolean;
    property ScummVMVSync : String index NR_ScummVMVSync read GetString write SetString;
    property ScummVMRenderer : String index NR_ScummVMRenderer read GetString write SetString;
    property ScummVMAntialiasing : String index NR_ScummVMAntialiasing read GetString write SetString;
    property ScummVMOplDriver : String index NR_ScummVMOplDriver read GetString write SetString;

    property CommandBeforeExecution : String index NR_CommandBeforeExecution read GetString write SetString;
    property CommandAfterExecution : String index NR_CommandAfterExecution read GetString write SetString;
    property CommandBeforeExecutionWait : Boolean index NR_CommandBeforeExecutionWait read GetBoolean write SetBoolean;
    property CommandBeforeExecutionMinimized : Boolean index NR_CommandBeforeExecutionMinimized read GetBoolean write SetBoolean;
    property CommandAfterExecutionMinimized : Boolean index NR_CommandAfterExecutionMinimized read GetBoolean write SetBoolean;
    property CommandBeforeExecutionParallel : Boolean index NR_CommandBeforeExecutionParallel read GetBoolean write SetBoolean;
    property CommandAfterExecutionParallel : Boolean index NR_CommandAfterExecutionParallel read GetBoolean write SetBoolean;
    property RunAsAdmin : Boolean index NR_RunAsAdmin read GetBoolean write SetBoolean;

    property AddtionalChecksumFile1 : String index NR_AddtionalChecksumFile1 read GetString write SetString;
    property AddtionalChecksumFile1Checksum : String index NR_AddtionalChecksumFile1Checksum read GetString write SetString;
    property AddtionalChecksumFile2 : String index NR_AddtionalChecksumFile2 read GetString write SetString;
    property AddtionalChecksumFile2Checksum : String index NR_AddtionalChecksumFile2Checksum read GetString write SetString;
    property AddtionalChecksumFile3 : String index NR_AddtionalChecksumFile3 read GetString write SetString;
    property AddtionalChecksumFile3Checksum : String index NR_AddtionalChecksumFile3Checksum read GetString write SetString;
    property AddtionalChecksumFile4 : String index NR_AddtionalChecksumFile4 read GetString write SetString;
    property AddtionalChecksumFile4Checksum : String index NR_AddtionalChecksumFile4Checksum read GetString write SetString;
    property AddtionalChecksumFile5 : String index NR_AddtionalChecksumFile5 read GetString write SetString;
    property AddtionalChecksumFile5Checksum : String index NR_AddtionalChecksumFile5Checksum read GetString write SetString;
    property Win32 : Boolean index NR_Win32 read GetBoolean write SetBoolean;
    property Win32Version : String index NR_Win32Version read GetString write SetString;
    property Win32Depth : String index NR_Win32Depth read GetString write SetString;
    property Win32Desktop : String index NR_Win32Desktop read GetString write SetString;
    property Win32Shims : String index NR_Win32Shims read GetString write SetString;
    property Win32DLLs : String index NR_Win32DLLs read GetString write SetString;
    property Win32DLLsReplace : String index NR_Win32DLLsReplace read GetString write SetString;
    property Win32Fonts : String index NR_Win32Fonts read GetString write SetString;
    property Win32FontsDir : String index NR_Win32FontsDir read GetString write SetString;
    property GameFixes : String index NR_GameFixes read GetString write SetString;
    property GameFixesOff : String index NR_GameFixesOff read GetString write SetString;
    property JoystickDeadzone : String index NR_JoystickDeadzone read GetString write SetString;
    property SerialUART : String index NR_SerialUART read GetString write SetString;
    property SerialModemTelnet : Boolean index NR_SerialModemTelnet read GetBoolean write SetBoolean;
    property VeriteRisc : String index NR_VeriteRisc read GetString write SetString;
    property VeriteMhz : String index NR_VeriteMhz read GetString write SetString;
    property VeriteRom : String index NR_VeriteRom read GetString write SetString;
    property ToadForceMemory : String index NR_ToadForceMemory read GetString write SetString;
    property ToadForceRenderer : String index NR_ToadForceRenderer read GetString write SetString;
    property ToadForceGamma : String index NR_ToadForceGamma read GetString write SetString;
    property ToadForceIdentity : String index NR_ToadForceIdentity read GetString write SetString;
    property CrtCurvature : String index NR_CrtCurvature read GetString write SetString;
    property CrtGlow : String index NR_CrtGlow read GetString write SetString;
    property Rewind : Boolean index NR_Rewind read GetBoolean write SetBoolean;
    property RewindMemory : String index NR_RewindMemory read GetString write SetString;
    property RewindInterval : String index NR_RewindInterval read GetString write SetString;
    property WindowViewport : String index NR_WindowViewport read GetString write SetString;
    property WindowViewportFixedWidth : String index NR_WindowViewportFixedWidth read GetString write SetString;
    property WindowViewportFixedHeight : String index NR_WindowViewportFixedHeight read GetString write SetString;
    property WindowViewportPercent : String index NR_WindowViewportPercent read GetString write SetString;
    property WindowViewportRelativeWidth : String index NR_WindowViewportRelativeWidth read GetString write SetString;
    property WindowViewportRelativeHeight : String index NR_WindowViewportRelativeHeight read GetString write SetString;
    property PrinterDevice : String index NR_PrinterDevice read GetString write SetString;
    property PrinterFontPath : String index NR_PrinterFontPath read GetString write SetString;
    property Win32Indeo3Dither : String index NR_Win32Indeo3Dither read GetString write SetString;
    property Upscaler : String index NR_Upscaler read GetString write SetString;
end;

     TGameDBH=class
  protected
    FDir : String;
    FTimeStampCheck : Boolean;
    FDBType : TGameDBType;
    FGameList : Classes.TList;
    FOnChanged : TNotifyEvent;
    FConfOpt : TConfOptH;
    FCreateConfFilesOnSave : Boolean;
    BinLoadCache : TMemoryStream;
    BinLoadCacheOffset : Integer;
    BinLoadCacheIndex : Array['A'..'Z'] of TStringList;
    BinLoadCacheIndexLastIndex : Array['A'..'Z'] of Integer;
    BinLoadCacheIndexRest : TStringList;
    BinLoadCacheIndexRestLastIndex : Integer;
    Procedure GameChanged(Sender : TObject);
    Function MakePROFFileName(const AName, ADir : String; const CheckExistingFiles : Boolean) : String;
    function GetGame(I: Integer): TGameH;
    function GetCount: Integer;
    Procedure DeleteOldFiles;
    Function GetProfilesListFromDrive : TStringList;
    Procedure StoreBinCache;
    Procedure InitLoadBinCache;
    Procedure DoneLoadBinCache;
    Procedure BurnLoadBinCache;
    Function GetLoadBinCacheOffset(const FileName : String; const DOSFileDate : Integer) : Boolean;
    Function CheckGameBinaryVersionID(const CacheVersionID : Integer) : Boolean;
  public
    Constructor Create(const ADir : String; const ADBType : TGameDBType; const ATimeStampCheck : Boolean = True);
    Destructor Destroy; override;
    Procedure Clear;
    Function Add(const AGame : TGameH; const AName : String) : Integer; overload;
    Function Add(const AGame : TGameH) : Integer; overload;
    Function IndexOf(const AGame : TGameH) : Integer; overload;
    Function IndexOf(const AGame : String) : Integer; overload;
    Function GetGenreList(WithDefaultProfile : Boolean =True; const HideWindowsProfiles : Boolean = False) : TStringList;
    Function GetDeveloperList(WithDefaultProfile : Boolean =True; const HideWindowsProfiles : Boolean = False) : TStringList;
    Function GetPublisherList(WithDefaultProfile : Boolean =True; const HideWindowsProfiles : Boolean = False) : TStringList;
    Function GetYearList(WithDefaultProfile : Boolean =True; const HideWindowsProfiles : Boolean = False) : TStringList;
    Function GetLanguageList(WithDefaultProfile : Boolean =True; const HideWindowsProfiles : Boolean = False) : TStringList;
    Function GetLicenseList(WithDefaultProfile : Boolean =True; const HideWindowsProfiles : Boolean = False) : TStringList;
    Function GetWWWList(WithDefaultProfile : Boolean =True; const HideWindowsProfiles : Boolean = False) : TStringList;
    Function GetWWWNameList(WithDefaultProfile : Boolean =True; const HideWindowsProfiles : Boolean = False) : TStringList;
    Function GetKeyValueList(const Key : String; WithDefaultProfile : Boolean =True) : TStringList;
    Function GetUserKeys : TStringList;
    Function GetSortedGamesList : Classes.TList;
    Procedure StoreAllValues;
    Procedure LoadCache;
    Procedure RefreshDosBoxKindsForInstall(const InstallNames: TDictionary<String,TDOSBoxSetting>);
    Procedure RefreshDosBoxKinds;
    Function ProfFileName(const AName : String; const CheckExistingFiles : Boolean) : String;
    property Count : Integer read GetCount;
    property Game[I : Integer] : TGameH read GetGame; default;
    property ConfOpt : TConfOptH read FConfOpt;
    property OnChanged : TNotifyEvent read FOnChanged write FOnChanged;
    property CreateConfFilesOnSave : Boolean read FCreateConfFilesOnSave write FCreateConfFilesOnSave;
    property DBType : TGameDBType read FDBType;
end;

Var DefaultValueReaderGame : TGameH = nil;

{ DOSBox install resolve (PrgSetup-coupled) }

function ResolveDOSBoxInstallIndex(const InstallNameOrDefault: String): Integer;
{ empty or "default" → 0; matches DOSBoxSettings[i].Name (i≥1) → i; else -1. }
function ResolveDOSBoxDir(const CustomDOSBoxDir: String): String;
{ default / named install → that install's dir (MakeAbsPath); bare path → MakeAbsPath of value.
  Returns '' only if a resolved install has no path configured. Dir need not exist on disk. }
function DefaultMapperFileForProfile(const CustomDOSBoxDir: String): String;
{ Mapper path from the profile's DOSBox install; bare path → install 0. }
function MapperBrowseInitialDir(const CustomDOSBoxDir, CurrentMapperField: String): String;
{ Folder for the mapper file dialog: current field if set, else folder of DefaultMapperFileForProfile. }
function ResolveDOSBoxKindIconPath(Kind: TDOSBoxKind): String;
{ Absolute path to kind ICO (program dir then PrgDataDir); '' if missing. }
function ResolveDOSBoxKindPreviewPath(Kind: TDOSBoxKind): String;
{ Absolute path to kind PNG (program dir then PrgDataDir); '' if missing. }

implementation

uses Windows, Math, CommonHelpers, CommonTools,
     LanguageSetupUnit, LoggingUnit,
     GameDBToolsHelpers, SysUtils;


{ TConfOptH }

constructor TConfOptH.Create;
begin
  { Empty path: mem-ini only, no ConfOpt.dat load (defaults via AddStringRec). }
  inherited Create('');

  AddStringRec(0,'resolution','value',DefaultValuesResolutionFullscreen);
  AddStringRec(1,'resolutionWindow','value',DefaultValuesResolutionWindow);
  AddStringRec(2,'joysticks','value',DefaultValuesJoysticks);
  AddStringRec(3,'scale','value',DefaultValuesScale);
  AddStringRec(4,'render','value',DefaultValueRender);
  AddStringRec(5,'cycles','value',DefaultValueCycles);
  AddStringRec(6,'video','value',DefaultValuesVideo);
  AddStringRec(7,'memory','value',DefaultValuesMemory);
  AddStringRec(8,'frameskip','value',DefaultValuesFrameSkip);
  AddStringRec(9,'core','value',DefaultValuesCore);
  AddStringRec(10,'sblaster','value',DefaultValuesSBlaster);
  AddStringRec(11,'oplmode','value',DefaultValuesOPLModes);
  AddStringRec(12,'keyboardlayout','value',DefaultValuesKeyboardLayout);
  AddStringRec(13,'codepage','value',DefaultValuesCodepage);
  AddStringRec(14,'ReportedDOSVersion','value',DefaultValuesReportedDOSVersion);
  AddStringRec(15,'MIDIDevice','value',DefaultValuesMIDIDevice);
  AddStringRec(16,'Blocksize','value',DefaultValuesBlocksize);
  AddStringRec(17,'CyclesDown','value',DefaultValuesCyclesDown);
  AddStringRec(18,'CyclesUp','value',DefaultValuesCyclesUp);
  AddStringRec(19,'DMA','value',DefaultValuesDMA);
  AddStringRec(20,'DMA1','value',DefaultValuesDMA1);
  AddStringRec(21,'GUSBase','value',DefaultValuesGUSBase);
  AddStringRec(22,'GUSRate','value',DefaultValuesGUSRate);
  AddStringRec(23,'HDMA','value',DefaultValuesHDMA);
  AddStringRec(24,'IRQ','value',DefaultValuesIRQ);
  AddStringRec(25,'IRQ1','value',DefaultValuesIRQ1);
  AddStringRec(26,'MPU401','value',DefaultValuesMPU401);
  AddStringRec(27,'OPLRate','value',DefaultValuesOPLRate);
  AddStringRec(28,'PCRate','value',DefaultValuesPCRate);
  AddStringRec(29,'Rate','value',DefaultValuesRate);
  AddStringRec(30,'SBBase','value',DefaultValuesSBBase);
  AddStringRec(31,'MouseSensitivity','value',DefaultValuesMouseSensitivity);
  AddStringRec(32,'TandyRate','value',DefaultValuesTandyRate);
  AddStringRec(33,'ScummVMFilter','value',DefaultValuesScummVMFilter);
  AddStringRec(34,'ScummVMMusicDriver','value',DefaultValuesScummVMMusicDriver);
  AddStringRec(35,'VGAChipsets','value',DefaultValuesVGAChipsets);
  AddStringRec(36,'VGAVideoRAM','value',DefaultValuesVGAVideoRAM);
  AddStringRec(37,'ScummVMRenderMode','value',DefaultValuesScummVMRenderMode);
  AddStringRec(38,'ScummVMPlatform','value',DefaultValuesScummVMPlatform);
  AddStringRec(39,'ScummVMLanguages','value',DefaultValuesScummVMLanguages);
  AddStringRec(40,'CPUType','value',DefaultValuesCPUType);
  AddStringRec(41,'SBOplEmu','value',DefaultValuesOplEmu);
  AddStringRec(42,'GlideEmulation','value',DefaultValuesGlideEmulation);
  AddStringRec(43,'GlideEmulationPort','value',DefaultValuesGlideEmulationPort);
  AddStringRec(44,'GlideEmulationLFB','value',DefaultValuesGlideEmulationLFB);
  AddStringRec(67,'GlideEmulationLFBX','value',DefaultValuesGlideEmulationLFBX);
  AddStringRec(68,'GlideVoodooMem','value',DefaultValuesGlideVoodooMem);
  AddStringRec(69,'GlideVoodooMemPure','value',DefaultValuesGlideVoodooMemPure);
  AddStringRec(70,'GlideVoodooCardX','value',DefaultValuesGlideVoodooCardX);
  AddStringRec(71,'GlideVoodooPerfPure','value',DefaultValuesGlideVoodooPerfPure);
  AddStringRec(72,'GlideVoodooThreads','value',DefaultValuesGlideVoodooThreads);
  AddStringRec(73,'GlideVoodooBilinear','value',DefaultValuesGlideVoodooBilinear);
  AddStringRec(74,'GlideVoodooScale','value',DefaultValuesGlideVoodooScale);
  AddStringRec(75,'GlideVoodooGamma','value',DefaultValuesGlideVoodooGamma);
  AddStringRec(45,'InnovaEmulationSampleRate','value',DefaultValuesInnovaEmulationSampleRate);
  AddStringRec(46,'InnovaEmulationBaseAddress','value',DefaultValuesInnovaEmulationBaseAddress);
  AddStringRec(47,'InnovaEmulationQuality','value',DefaultValuesInnovaEmulationQuality);
  AddStringRec(48,'NE2000EmulationBaseAddress','value',DefaultValuesNE2000EmulationBaseAddress);
  AddStringRec(49,'NE2000EmulationInterrupt','value',DefaultValuesNE2000EmulationInterrupt);
  AddStringRec(50,'MT32ReverbMode','value',DefaultValuesMT32ReverbMode);
  AddStringRec(51,'MT32ReverbTime','value',DefaultValuesMT32ReverbTime);
  AddStringRec(52,'MT32ReverbLevel','value',DefaultValuesMT32ReverbLevel);
  AddStringRec(53,'renderStaging','value',DefaultValueRenderStaging);
  AddStringRec(54,'renderX','value',DefaultValueRenderX);
  AddStringRec(55,'vsyncStaging','value',DefaultValueVSyncStaging);
  AddStringRec(56,'vsyncStagingOld','value',DefaultValueVSyncStagingOld);
  AddStringRec(57,'vsyncX','value',DefaultValueVSyncX);
  AddStringRec(58,'MIDIDeviceStaging','value',DefaultValuesMIDIDeviceStaging);
  AddStringRec(59,'MIDIDeviceStagingOld','value',DefaultValuesMIDIDeviceStagingOld);
  AddStringRec(60,'MIDIDeviceX','value',DefaultValuesMIDIDeviceX);
  AddStringRec(61,'MT32ModelStaging','value',DefaultValuesMT32ModelStaging);
  AddStringRec(62,'MT32ModelX','value',DefaultValuesMT32ModelX);
  AddStringRec(86,'SoundCanvasModelStaging','value',DefaultValuesSoundCanvasModelStaging);
  AddStringRec(87,'DeinterlacingStaging','value',DefaultValuesDeinterlacingStaging);
  AddStringRec(88,'DeditheringStaging','value',DefaultValuesDeditheringStaging);
  AddStringRec(89,'CrtColorProfileStaging','value',DefaultValuesCrtColorProfileStaging);
  AddStringRec(90,'ColorSpaceStaging','value',DefaultValuesColorSpaceStaging);
  AddStringRec(91,'IntegerScalingStaging','value',DefaultValuesIntegerScalingStaging);
  AddStringRec(92,'ColorTemperatureStaging','value',DefaultValuesColorTemperatureStaging);
  AddStringRec(93,'MouseDriverModelStaging','value',DefaultValuesMouseDriverModelStaging);
  AddStringRec(94,'MouseMoveThresholdStaging','value',DefaultValuesMouseMoveThresholdStaging);
  AddStringRec(97,'Ps2MouseModelStaging','value',DefaultValuesPs2MouseModelStaging);
  AddStringRec(98,'Ps2MouseModelX','value',DefaultValuesPs2MouseModelX);
  AddStringRec(99,'Ps2ReportRateStaging','value',DefaultValuesPs2ReportRateStaging);
  AddStringRec(100,'Ps2ReportRateX','value',DefaultValuesPs2ReportRateX);
  AddStringRec(95,'DiskSpeedStaging','value',DefaultValuesDiskSpeedStaging);
  AddStringRec(96,'DiskNoiseStaging','value',DefaultValuesDiskNoiseStaging);
  AddStringRec(101,'sblasterStaging','value',DefaultValuesSBlasterStaging);
  AddStringRec(102,'sblasterX','value',DefaultValuesSBlasterX);
  AddStringRec(103,'oplmodeStaging','value',DefaultValuesOPLModesStaging);
  AddStringRec(104,'oplmodeX','value',DefaultValuesOPLModesX);
  AddStringRec(105,'SBOplEmuX','value',DefaultValuesOplEmuX);
  AddStringRec(106,'SBOplEmuPure','value',DefaultValuesOplEmuPure);
  AddStringRec(107,'PCSpeakerStaging','value',DefaultValuesPCSpeakerStaging);
  AddStringRec(108,'LptDacStaging','value',DefaultValuesLptDacStaging);
  AddStringRec(109,'SBFilterStaging','value',DefaultValuesSBFilterStaging);
  AddStringRec(110,'GUSFilterStaging','value',DefaultValuesGUSFilterStaging);
  AddStringRec(111,'GUSMemSizeX','value',DefaultValuesGUSMemSizeX);
  AddStringRec(136,'AWE32MemSize','value',DefaultValuesAWE32MemSize);
  AddStringRec(112,'GUSTypeX','value',DefaultValuesGUSTypeX);
  AddStringRec(113,'GUSMasterVolumeX','value',DefaultValuesGUSMasterVolumeX);
  AddStringRec(114,'CrossfeedStaging','value',DefaultValuesCrossfeedStaging);
  AddStringRec(115,'ReverbStaging','value',DefaultValuesReverbStaging);
  AddStringRec(116,'ChorusStaging','value',DefaultValuesChorusStaging);
  AddStringRec(117,'PCSpeakerFilterStaging','value',DefaultValuesPCSpeakerFilterStaging);
  AddStringRec(118,'LptDacFilterStaging','value',DefaultValuesLptDacFilterStaging);
  AddStringRec(119,'PS1AudioX','value',DefaultValuesPS1AudioX);
  AddStringRec(120,'FluidChorusStaging','value',DefaultValuesFluidChorusStaging);
  AddStringRec(121,'FluidReverbStaging','value',DefaultValuesFluidReverbStaging);
  AddStringRec(122,'FluidFilterStaging','value',DefaultValuesFluidFilterStaging);
  AddStringRec(123,'FluidChorusX','value',DefaultValuesFluidChorusX);
  AddStringRec(124,'FluidReverbX','value',DefaultValuesFluidReverbX);
  AddStringRec(125,'FluidDriverX','value',DefaultValuesFluidDriverX);
  AddStringRec(126,'MIDIBaseX','value',DefaultValuesMIDIBaseX);
  AddStringRec(127,'MIDIIRQX','value',DefaultValuesMIDIIRQX);
  AddStringRec(128,'MIDISampleRateX','value',DefaultValuesMIDISampleRateX);
  AddStringRec(129,'ReelMagic','value',DefaultValuesReelMagic);
  AddStringRec(130,'ReelMagicKey','value',DefaultValuesReelMagicKey);
  AddStringRec(131,'ReelMagicFCode','value',DefaultValuesReelMagicFCode);
  AddStringRec(132,'CPUTypeStaging','value',DefaultValuesCPUTypeStaging);
  AddStringRec(133,'CPUTypeX','value',DefaultValuesCPUTypeX);
  AddStringRec(134,'CPUTypePure','value',DefaultValuesCPUTypePure);
  AddStringRec(135,'LFNX','value',DefaultValuesLFNX);
  AddStringRec(63,'vsyncPure','value',DefaultValueVSyncPure);
  AddStringRec(64,'scalePure','value',DefaultValueScalePure);
  AddStringRec(65,'shaderPure','value',DefaultValueShaderPure);
  AddStringRec(66,'MIDIDevicePure','value',DefaultValuesMIDIDevicePure);
  AddStringRec(76,'presentationModeStaging','value',DefaultValuePresentationModeStaging);
  AddStringRec(77,'dosRateStaging','value',DefaultValueDosRateStaging);
  AddStringRec(78,'ScummVMGfxMode','value',DefaultValuesScummVMGfxMode);
  AddStringRec(79,'ScummVMScaler','value',DefaultValuesScummVMScaler);
  AddStringRec(80,'ScummVMScaleFactor','value',DefaultValuesScummVMScaleFactor);
  AddStringRec(81,'ScummVMStretchMode','value',DefaultValuesScummVMStretchMode);
  AddStringRec(82,'ScummVMShader','value',DefaultValuesScummVMShader);
  AddStringRec(83,'ScummVMRenderer','value',DefaultValuesScummVMRenderer);
  AddStringRec(84,'ScummVMAntialiasing','value',DefaultValuesScummVMAntialiasing);
  AddStringRec(85,'ScummVMOplDriver','value',DefaultValuesScummVMOplDriver);
  AddStringRec(137,'scaleRust','value',DefaultValueScaleRust);
  AddStringRec(138,'shaderRust','value',DefaultValueShaderRust);
  AddStringRec(139,'videoRust','value',DefaultValuesVideoRust);
  AddStringRec(140,'memoryRust','value',DefaultValuesMemoryRust);
  AddStringRec(141,'coreRust','value',DefaultValuesCoreRust);
  AddStringRec(142,'CPUTypeRust','value',DefaultValuesCPUTypeRust);
  AddStringRec(143,'sblasterRust','value',DefaultValuesSBlasterRust);
  AddStringRec(144,'SBBaseRust','value',DefaultValuesSBBaseRust);
  AddStringRec(145,'IRQRust','value',DefaultValuesIRQRust);
  AddStringRec(146,'DMARust','value',DefaultValuesDMARust);
  AddStringRec(147,'HDMARust','value',DefaultValuesHDMARust);
  AddStringRec(148,'oplmodeRust','value',DefaultValuesOPLModesRust);
  AddStringRec(149,'AWE32MemSizeRust','value',DefaultValuesAWE32MemSizeRust);
  AddStringRec(150,'GUSBaseRust','value',DefaultValuesGUSBaseRust);
  AddStringRec(151,'GUSIRQRust','value',DefaultValuesGUSIRQRust);
  AddStringRec(152,'GUSDMARust','value',DefaultValuesGUSDMARust);
  AddStringRec(153,'MIDIDeviceRust','value',DefaultValuesMIDIDeviceRust);
  AddStringRec(154,'SoundCanvasModelRust','value',DefaultValuesSoundCanvasModelRust);
  AddStringRec(155,'LptDacRust','value',DefaultValuesLptDacRust);
  AddStringRec(156,'SBFilterRust','value',DefaultValuesSBFilterRust);
  AddStringRec(157,'BlocksizeRust','value',DefaultValuesBlocksizeRust);
  AddStringRec(158,'ReverbRust','value',DefaultValuesReverbRust);
  AddStringRec(159,'ChorusRust','value',DefaultValuesChorusRust);
  AddStringRec(160,'joysticksRust','value',DefaultValuesJoysticksRust);
  AddStringRec(161,'NE2000BaseRust','value',DefaultValuesNE2000BaseRust);
  AddStringRec(162,'NE2000IRQRust','value',DefaultValuesNE2000IRQRust);
  AddStringRec(163,'GlideVoodooCardRust','value',DefaultValuesGlideVoodooCardRust);
  AddStringRec(164,'GlideVoodooScaleRust','value',DefaultValuesGlideVoodooScaleRust);
  AddStringRec(165,'GlideVoodooGammaRust','value',DefaultValuesGlideVoodooGammaRust);
  AddStringRec(167,'Prebuffer','value',DefaultValuesPrebuffer);
  AddStringRec(166,'PrebufferRust','value',DefaultValuesPrebufferRust);
  AddStringRec(168,'PrinterOutputFormat','value',DefaultValuesPrinterOutputFormat);
  AddStringRec(169,'PrinterOutputFormatRust','value',DefaultValuesPrinterOutputFormatRust);
  AddStringRec(170,'presentationModeRust','value',DefaultValuePresentationModeRust);
  AddStringRec(171,'dosRateRust','value',DefaultValueDosRateRust);
  AddStringRec(172,'CrossfeedRust','value',DefaultValuesCrossfeedRust);
  AddStringRec(173,'resolutionWindowRust','value',DefaultValuesResolutionWindowRust);
  AddStringRec(174,'Win32VersionRust','value',DefaultValuesWin32VersionRust);
  AddStringRec(175,'Win32DepthRust','value',DefaultValuesWin32DepthRust);
  AddStringRec(176,'Win32DesktopRust','value',DefaultValuesWin32DesktopRust);
  AddStringRec(177,'Win32ShimsRust','value',DefaultValuesWin32ShimsRust);
  AddStringRec(178,'GlideVoodooModelRust','value',DefaultValuesGlideVoodooModelRust);
  AddStringRec(179,'GlideVoodooMSAARust','value',DefaultValuesGlideVoodooMSAARust);
  AddStringRec(180,'GlideVoodooAnisotropyRust','value',DefaultValuesGlideVoodooAnisotropyRust);
  AddStringRec(181,'GlideVoodooDitherRust','value',DefaultValuesGlideVoodooDitherRust);
  AddStringRec(182,'GlideVoodooScaleShaderRust','value',DefaultValuesGlideVoodooScaleShaderRust);
  AddStringRec(183,'GlideVoodooReadbackRust','value',DefaultValuesGlideVoodooReadbackRust);
  AddStringRec(184,'PowerVRModelRust','value',DefaultValuesPowerVRModelRust);
  AddStringRec(185,'PowerVRFilterRust','value',DefaultValuesPowerVRFilterRust);
  AddStringRec(186,'CompositeEraRust','value',DefaultValuesCompositeEraRust);
  AddStringRec(187,'MonochromeRust','value',DefaultValuesMonochromeRust);
  AddStringRec(188,'MonitorEffectsRust','value',DefaultValuesMonitorEffectsRust);
  AddStringRec(189,'FPURust','value',DefaultValuesFPURust);
  AddStringRec(190,'BIOSPostRust','value',DefaultValuesBIOSPostRust);
  AddStringRec(191,'GameFixesRust','value',DefaultValuesGameFixesRust);
  AddStringRec(192,'SerialUARTRust','value',DefaultValuesSerialUARTRust);
  AddStringRec(193,'Win32FontsRust','value',DefaultValuesWin32FontsRust);
  AddStringRec(194,'VeriteRiscRust','value',DefaultValuesVeriteRiscRust);
  AddStringRec(195,'ToadForceMemRust','value',DefaultValuesToadForceMemRust);
  AddStringRec(196,'ToadForceRendererRust','value',DefaultValuesToadForceRendererRust);
  AddStringRec(197,'ToadForceIdentityRust','value',DefaultValuesToadForceIdentityRust);
  AddStringRec(198,'WindowViewportStaging','value',DefaultValuesWindowViewportStaging);
  AddStringRec(199,'CPUTypeGeardox','value',DefaultValuesCPUTypeGeardox);
  AddStringRec(200,'cyclesGeardox','value',DefaultValueCyclesGeardox);
  AddStringRec(201,'videoGeardox','value',DefaultValuesVideoGeardox);
  AddStringRec(202,'memoryGeardox','value',DefaultValuesMemoryGeardox);
  AddStringRec(203,'sblasterGeardox','value',DefaultValuesSBlasterGeardox);
  AddStringRec(204,'IRQGeardox','value',DefaultValuesIRQGeardox);
  AddStringRec(205,'DMAGeardox','value',DefaultValuesDMAGeardox);
  AddStringRec(206,'MPU401Geardox','value',DefaultValuesMPU401Geardox);
  AddStringRec(207,'MIDIDeviceGeardox','value',DefaultValuesMIDIDeviceGeardox);
  AddStringRec(208,'MT32ModelGeardox','value',DefaultValuesMT32ModelGeardox);
  AddStringRec(209,'joysticksGeardox','value',DefaultValuesJoysticksGeardox);
  AddStringRec(210,'NE2000BaseGeardox','value',DefaultValuesNE2000BaseGeardox);
  AddStringRec(211,'NE2000IRQGeardox','value',DefaultValuesNE2000IRQGeardox);
  AddStringRec(212,'keyboardlayoutGeardox','value',DefaultValuesKeyboardLayoutGeardox);
  AddStringRec(213,'ReportedDOSVersionGeardox','value',DefaultValuesReportedDOSVersionGeardox);
  AddStringRec(214,'DiskSpeedGeardox','value',DefaultValuesDiskSpeedGeardox);
  AddStringRec(215,'FPUGeardox','value',DefaultValuesFPUGeardox);
  AddStringRec(216,'MouseDriverModelGeardox','value',DefaultValuesMouseDriverModelGeardox);
  AddStringRec(217,'CDSpeedRust','value',DefaultValuesCDSpeedRust);
  AddStringRec(218,'CDSpeedGeardox','value',DefaultValuesCDSpeedGeardox);
  AddStringRec(219,'CompositeGeardox','value',DefaultValuesCompositeGeardox);
  AddStringRec(220,'Win32Indeo3DitherRust','value',DefaultValuesWin32Indeo3DitherRust);
  AddStringRec(221,'CyclesModeStaging','value',DefaultValuesCyclesModeStaging);
  AddStringRec(222,'scaleGeardox','value',DefaultValueScaleGeardox);
  AddStringRec(223,'resolutionwindowGeardox','value',DefaultValuesResolutionWindowGeardox);
  AddStringRec(224,'upscalerRust','value',DefaultValueUpscalerRust);

  CacheAllStrings;
end;

destructor TConfOptH.Destroy;
begin
  StoreAllValues;
  inherited Destroy;
end;

{ TGameH }

Constructor TGameH.Create(const ASetupFile : String);
begin
  inherited Create(ASetupFile);
  FGameDB:=nil;
  InitData;
  LoadCache;
  // trigger computation for default value via the SetString hook
  SetDosBoxKind(GetString(NR_CustomDOSBoxDir), GetString(NR_CustomDOSBoxDir));
end;

Constructor TGameH.CreateDelayed(const ASetupFile : String; const ATimeStampCheck : Boolean);
begin
  If ATimeStampCheck then inherited Create(ASetupFile) else inherited CreateNoTimeStampCheck(ASetupFile);
  FGameDB:=nil;
end;

constructor TGameH.Create(const ABasePrgSetup: TBasePrgSetup);
begin
  inherited Create(ABasePrgSetup);
  FGameDB:=nil;
  InitData;
  LoadCache;
  // trigger computation for default value via the SetString hook
  SetDosBoxKind(GetString(NR_CustomDOSBoxDir), GetString(NR_CustomDOSBoxDir));
end;

destructor TGameH.Destroy;
begin
  {not needed: StoreAllValues;}
  inherited Destroy;
end;

procedure TGameH.InitData;
Var S : String;
    I : Integer;
begin
  S:=ExtractFileName(SetupFile);
  while (S<>'') and (S[length(S)]<>'.') do Delete(S,length(S),1);
  If (S<>'') and (S[length(S)]='.') then Delete(S,length(S),1);

  FastAddRecStart;

  AddStringRec(NR_Name,'ExtraInfo','Name',S);
  AddStringRec(NR_GameTitle,'ExtraInfo','GameTitle','');

  AddStringRec(NR_Icon,'ExtraInfo','Icon','');
  AddStringRec(NR_GameExe,'Extra','Exe','');
  AddStringRec(NR_GameExeMD5,'Extra','ExeMD5','');
  AddStringRec(NR_SetupExe,'Extra','Setup','');
  AddStringRec(NR_SetupExeMD5,'Extra','SetupMD5','');
  AddStringRec(NR_GameParameters,'Extra','GameParameters','');
  AddStringRec(NR_SetupParameters,'Extra','SetupParameters','');
  AddBooleanRec(NR_LoadFix,'Extra','Loadhigh',False);
  AddIntegerRec(NR_LoadFixMemory,'Extra','LoadFixVal',64);
  AddStringRec(NR_CaptureFolder,'dosbox','captures','');
  AddStringRec(NR_ExtraDirs,'Extra','ExtraDirs','');
  AddStringRec(NR_ExtraFiles,'Extra','ExtraFiles','');
  AddStringRec(NR_LastModification,'Extra','LastModification','');
  AddStringRec(NR_SelectedScreenshotImage,'Extra','SelectedScreenshotImage','');
  AddBooleanRec(NR_IgnoreWindowsFileWarnings,'Extras','IgnoreWindowsFileWarnings',False);
  AddBooleanRec(NR_NoDOSBoxFailedDialog,'Extras','NoDOSBoxFailedDialog',False);
  AddStringRec(NR_SelectedTitleImage,'Extra','SelectedTitleImage','');
  AddStringRec(NR_SelectedCoverImage,'Extra','SelectedCoverImage','');

  For I:=0 to 49 do begin
    AddStringRec(NR_ExtraPrgFile+I,'Extra','ExtraExe'+IntToStr(I),'');
  end;
  For I:=0 to 49 do begin
    AddStringRec(NR_ExtraPrgFileParameter+I,'Extra','ExtraParameter'+IntToStr(I),'');
  end;

  AddStringRec(NR_Genre,'ExtraInfo','Genre','');
  AddStringRec(NR_Developer,'ExtraInfo','Developer','');
  AddStringRec(NR_Publisher,'ExtraInfo','Publisher','');
  AddStringRec(NR_Year,'ExtraInfo','Year','');
  AddStringRec(NR_DataDir,'Extra','DataDir','');
  AddBooleanRec(NR_Favorite,'ExtraInfo','Favorite',False);
  AddStringRec(NR_Notes,'ExtraInfo','Notes','');
  AddStringRec(NR_Language,'ExtraInfo','Language','');
  AddStringRec(NR_UserInfo,'ExtraInfo','UserInfo','');
  AddStringRec(NR_WWW1Name,'ExtraInfo','WWWName','');
  AddStringRec(NR_WWW1,'ExtraInfo','WWW','');
  AddStringRec(NR_WWW2Name,'ExtraInfo','WWW2Name','');
  AddStringRec(NR_WWW2,'ExtraInfo','WWW2','');
  AddStringRec(NR_WWW3Name,'ExtraInfo','WWW3Name','');
  AddStringRec(NR_WWW3,'ExtraInfo','WWW3','');
  AddStringRec(NR_WWW4Name,'ExtraInfo','WWW4Name','');
  AddStringRec(NR_WWW4,'ExtraInfo','WWW4','');
  AddStringRec(NR_WWW5Name,'ExtraInfo','WWW5Name','');
  AddStringRec(NR_WWW5,'ExtraInfo','WWW5','');
  AddStringRec(NR_WWW6Name,'ExtraInfo','WWW6Name','');
  AddStringRec(NR_WWW6,'ExtraInfo','WWW6','');
  AddStringRec(NR_WWW7Name,'ExtraInfo','WWW7Name','');
  AddStringRec(NR_WWW7,'ExtraInfo','WWW7','');
  AddStringRec(NR_WWW8Name,'ExtraInfo','WWW8Name','');
  AddStringRec(NR_WWW8,'ExtraInfo','WWW8','');
  AddStringRec(NR_WWW9Name,'ExtraInfo','WWW9Name','');
  AddStringRec(NR_WWW9,'ExtraInfo','WWW9','');

  AddBooleanRec(NR_CloseDosBoxAfterGameExit,'Extra','CloseOnExit',True);
  AddIntegerRec(NR_ShowConsoleWindow,'sdl','ConsoleWindow',1);
  AddBooleanRec(NR_StartFullscreen,'sdl','fullscreen',True);
  AddBooleanRec(NR_AutoLockMouse,'sdl','autolock',True);
  AddBooleanRec(NR_Force2ButtonMouseMode,'dos','Force2ButtonMouseMode',False);
  AddBooleanRec(NR_SwapMouseButtons,'dos','SwapMouseButtons',False);
  AddBooleanRec(NR_UseDoublebuffering,'sdl','fulldouble',False);
  AddBooleanRec(NR_AspectCorrection,'render','aspect',False);
  AddBooleanRec(NR_UseScanCodesOld,'sdl','usecancodes',True);
  AddBooleanRec(NR_UseScanCodes,'sdl','usescancodes',True);
  AddIntegerRec(NR_MouseSensitivity,'sdl','sensitivity',100);
  AddStringRec(NR_DisableMouseAxis,'Extra','DisableMouseAxis','');
  AddStringRec(NR_MouseDriverModel,'mouse','builtin_dos_mouse_driver_model','');
  AddStringRec(NR_MouseMoveThreshold,'mouse','builtin_dos_mouse_driver_move_threshold','');
  AddStringRec(NR_MouseDriverOptions,'mouse','builtin_dos_mouse_driver_options','');
  AddBooleanRec(NR_Ps2MouseEnabled,'mouse','ps2_mouse_enabled',False);
  AddStringRec(NR_Ps2MouseModel,'mouse','ps2_mouse_model','');
  AddBooleanRec(NR_VMwareMouse,'mouse','vmware_mouse',False);
  AddBooleanRec(NR_VirtualBoxMouse,'mouse','virtualbox_mouse',False);
  AddBooleanRec(NR_BiosPs2,'dos','biosps2',True);
  AddBooleanRec(NR_CtmouseEnabled,'mouse','ctmouse_enabled',True);
  AddStringRec(NR_Ps2ReportRate,'mouse','ps2_report_rate','');
  AddStringRec(NR_HardDiskSpeed,'dosbox','hard_disk_speed','');
  AddStringRec(NR_FloppyDiskSpeed,'dosbox','floppy_disk_speed','');
  AddStringRec(NR_CDSpeed,'dosbox','cd_speed','');
  AddStringRec(NR_HardDiskNoise,'disknoise','hard_disk_noise','');
  AddStringRec(NR_FloppyDiskNoise,'disknoise','floppy_disk_noise','');
  AddStringRec(NR_Render,'sdl','output','surface');
  AddStringRec(NR_WindowResolution,'sdl','windowresolution','original');
  AddStringRec(NR_FullscreenResolution,'sdl','fullresolution','original');
  AddStringRec(NR_Scale,'render','scaler','normal2x');
  AddIntegerRec(NR_TextModeLines,'render','TextModeLines',25);
  AddStringRec(NR_Priority,'sdl','priority','higher,normal');
  AddStringRec(NR_CustomDOSBoxDir,'dosbox','DOSBoxDirectory','default');
  AddStringRec(NR_CustomKeyMappingFile,'sdl','mapperfile','default');
  AddStringRec(NR_CustomDOSBoxLanguage,'sdl','DOSBoxlanguage','default');

  AddIntegerRec(NR_Memory,'dosbox','memsize',16);
  AddBooleanRec(NR_XMS,'dos','xms',True);
  AddBooleanRec(NR_EMS,'dos','ems',True);
  AddBooleanRec(NR_UMB,'dos','umb',True);
  AddStringRec(NR_Core,'cpu','core','auto');
  AddStringRec(NR_Cycles,'cpu','cycles','auto');
  AddStringRec(NR_CyclesProtected,'cpu','cyclesprotected','');
  AddIntegerRec(NR_CyclesUp,'cpu','cyclesup',10);
  AddIntegerRec(NR_CyclesDown,'cpu','cyclesdown',20);
  AddStringRec(NR_CPUType,'cpu','type','auto');
  AddBooleanRec(NR_EnableSSE2,'cpu','enable sse2',false);
  AddStringRec(NR_FPU,'cpu','fpu','');
  AddStringRec(NR_AutoFPS,'cpu','auto_fps','');
  AddBooleanRec(NR_DPMI,'dos','dpmi',False);
  AddStringRec(NR_BIOSPost,'cpu','post','');
  AddBooleanRec(NR_AnsiSys,'dos','ansi_sys',True);
  AddIntegerRec(NR_FrameSkip,'render','frameskip',0);
  AddStringRec(NR_VideoCard,'dosbox','machine','svga_s3');
  AddStringRec(NR_KeyboardLayout,'dos','keyboardlayout','default');
  AddStringRec(NR_Codepage,'dos','codepage','default');
  AddStringRec(NR_LocalePeriod,'dos','locale_period','');
  AddStringRec(NR_Serial1,'serial','serial1','dummy');
  AddStringRec(NR_Serial2,'serial','serial2','dummy');
  AddStringRec(NR_Serial3,'serial','serial3','disabled');
  AddStringRec(NR_Serial4,'serial','serial4','disabled');
  AddBooleanRec(NR_IPX,'ipx','ipx',false);
  AddStringRec(NR_IPXType,'ipx','type','none');
  AddStringRec(NR_IPXAddress,'ipx','address','');
  AddStringRec(NR_IPXPort,'ipx','port','213');
  AddBooleanRec(NR_Use4DOS,'dos','4DOS',False);
  AddBooleanRec(NR_UseDOS32A,'dos','DOS32A',False);
  AddStringRec(NR_ReportedDOSVersion,'dos','ReportedDOSVersion','default');
  AddStringRec(NR_LFN,'dos','LFN','auto');
  AddBooleanRec(NR_DOSUTF8FileNames,'dos','utf8 file names',false);
  AddStringRec(NR_NumLockStatus,'dos','NumLockStatus','');
  AddStringRec(NR_CapsLockStatus,'dos','CapsLockStatus','');
  AddStringRec(NR_ScrollLockStatus,'dos','ScrollLockStatus','');
  AddStringRec(NR_VGAChipset,'vga','svgachipset','3s');
  AddIntegerRec(NR_VideoRam,'vga','videoram',2048);
  AddBooleanRec(NR_GlideEnabled,'glide','active',false);
  AddStringRec(NR_GlideEmulation,'glide','emulation','false');
  AddStringRec(NR_GlidePort,'glide','port','600');
  AddStringRec(NR_GlideLFB,'glide','LFB','full');
  AddStringRec(NR_GlideVoodooMem,'voodoo','memsize','12');
  AddStringRec(NR_GlideVoodooCard,'voodoo','card','auto');
  AddStringRec(NR_GlideVoodooThreads,'voodoo','threads','auto');
  AddStringRec(NR_GlideBilinear,'voodoo','bilinear','true');
  AddStringRec(NR_GlideVoodooScale,'voodoo','scale','1');
  AddStringRec(NR_GlideVoodooGamma,'voodoo','gamma','-2');
  AddStringRec(NR_GlidePurePerf,'voodoo','pure_perf','auto');
  AddStringRec(NR_GlideVoodooModel,'voodoo','model','');
  AddStringRec(NR_GlideVoodooMSAA,'voodoo','msaa','');
  AddStringRec(NR_GlideVoodooAnisotropy,'voodoo','anisotropy','');
  AddStringRec(NR_GlideVoodooDither,'voodoo','dither','');
  AddStringRec(NR_GlideVoodooScaleShader,'voodoo','scale_shader','');
  AddStringRec(NR_GlideVoodooReadback,'voodoo','readback','');
  AddBooleanRec(NR_PowerVR,'powervr','active',False);
  AddStringRec(NR_PowerVRModel,'powervr','model','');
  AddStringRec(NR_PowerVRFilter,'powervr','filter','');
  AddStringRec(NR_PixelShader,'vga','PixelShader','none');
  AddStringRec(NR_ShaderPreset,'vga','ShaderPreset','');
  AddStringRec(NR_VSync,'render','vsync','');
  AddStringRec(NR_PresentationMode,'sdl','presentation_mode','');
  AddStringRec(NR_DosRefreshRate,'dosbox','DosRefreshRate','');
  AddStringRec(NR_Deinterlacing,'render','deinterlacing','');
  AddStringRec(NR_Dedithering,'render','dedithering','');
  AddStringRec(NR_CrtColorProfile,'render','crt_color_profile','');
  AddStringRec(NR_ColorSpace,'render','color_space','');
  AddBooleanRec(NR_ImageAdjustments,'render','image_adjustments',False);
  AddIntegerRec(NR_ImageBrightness,'render','brightness',45);
  AddIntegerRec(NR_ImageContrast,'render','contrast',65);
  AddIntegerRec(NR_ImageSaturation,'render','saturation',0);
  AddStringRec(NR_ImageColorTemperature,'render','color_temperature','auto');
  AddStringRec(NR_IntegerScaling,'render','integer_scaling','');
  AddStringRec(NR_VideoComposite,'video','composite','default');
  AddStringRec(NR_CompositeEra,'video','composite_era','');
  AddStringRec(NR_Monochrome,'video','monochrome','');
  AddStringRec(NR_MonitorEffects,'video','monitor_effects','');
  AddBooleanRec(NR_RecordShader,'video','record_shader',False);
  AddStringRec(NR_FluidSoundFont,'midi','FluidSoundFont','');
  AddStringRec(NR_MIDIDeviceGainValue,'midi','MIDIDeviceGainValue','');
  AddStringRec(NR_PureVolumeBoost,'mixer','PureVolumeBoost','');
  AddBooleanRec(NR_MuteWhenInactive,'sdl','MuteWhenInactive',False);
  AddBooleanRec(NR_PauseWhenInactive,'sdl','PauseWhenInactive',False);
  AddIntegerRec(NR_OnScreenInactive,'sdl','OnScreenInactive',Ord(simDoNothing));

  AddBooleanRec(NR_EnablePrinterEmulation,'printer','printer',False);
  AddIntegerRec(NR_PrinterResolution,'printer','dpi',360);
  AddIntegerRec(NR_PaperWidth,'printer','width',85);
  AddIntegerRec(NR_PaperHeight,'printer','height',110);
  AddStringRec(NR_PrinterOutputFormat,'printer','printoutput','ps');
  AddBooleanRec(NR_PrinterMultiPage,'printer','multipage',False);

  AddIntegerRec(NR_NrOfMounts,'Extra','NrOfMounts',0);
  AddStringRec(NR_Mount0,'Extra','0','');
  AddStringRec(NR_Mount1,'Extra','1','');
  AddStringRec(NR_Mount2,'Extra','2','');
  AddStringRec(NR_Mount3,'Extra','3','');
  AddStringRec(NR_Mount4,'Extra','4','');
  AddStringRec(NR_Mount5,'Extra','5','');
  AddStringRec(NR_Mount6,'Extra','6','');
  AddStringRec(NR_Mount7,'Extra','7','');
  AddStringRec(NR_Mount8,'Extra','8','');
  AddStringRec(NR_Mount9,'Extra','9','');
  AddBooleanRec(NR_AutoMountCDs,'Extra','AutoMountCDs',False);
  AddBooleanRec(NR_SecureMode,'Extra','SecureMode',True);

  AddBooleanRec(NR_MixerNosound,'mixer','nosound',false);
  AddIntegerRec(NR_MixerRate,'mixer','rate',44100);
  AddIntegerRec(NR_MixerBlocksize,'mixer','blocksize',1024);
  AddIntegerRec(NR_MixerPrebuffer,'mixer','prebuffer',10);
  AddIntegerRec(NR_MixerVolumeMasterLeft,'mixer','VolumeMasterLeft',100);
  AddIntegerRec(NR_MixerVolumeMasterRight,'mixer','VolumeMasterRight',100);
  AddIntegerRec(NR_MixerVolumeDisneyLeft,'mixer','VolumeDisneyLeft',100);
  AddIntegerRec(NR_MixerVolumeDisneyRight,'mixer','VolumeDisneyRight',100);
  AddIntegerRec(NR_MixerVolumeSpeakerLeft,'mixer','VolumeSpeakerLeft',100);
  AddIntegerRec(NR_MixerVolumeSpeakerRight,'mixer','VolumeSpeakerRight',100);
  AddIntegerRec(NR_MixerVolumeGUSLeft,'mixer','VolumeGUSLeft',100);
  AddIntegerRec(NR_MixerVolumeGUSRight,'mixer','VolumeGUSRight',100);
  AddIntegerRec(NR_MixerVolumeSBLeft,'mixer','VolumeSBLeft',100);
  AddIntegerRec(NR_MixerVolumeSBRight,'mixer','VolumeSBRight',100);
  AddIntegerRec(NR_MixerVolumeFMLeft,'mixer','VolumeFMLeft',100);
  AddIntegerRec(NR_MixerVolumeFMRight,'mixer','VolumeFMRight',100);
  AddIntegerRec(NR_MixerVolumeCDLeft,'mixer','VolumeCDLeft',100);
  AddIntegerRec(NR_MixerVolumeCDRight,'mixer','VolumeCDRight',100);
  AddStringRec(NR_SBType,'sblaster','sbtype','sb16');
  AddStringRec(NR_SBBase,'sblaster','sbbase','220');
  AddIntegerRec(NR_SBIRQ,'sblaster','irq',7);
  AddIntegerRec(NR_SBDMA,'sblaster','dma',1);
  AddIntegerRec(NR_SBHDMA,'sblaster','hdma',5);
  AddBooleanRec(NR_SBMixer,'sblaster','mixer',true);
  AddStringRec(NR_SBOplMode,'sblaster','oplmode','auto');
  AddIntegerRec(NR_SBOplRate,'sblaster','oplrate',44100);
  AddStringRec(NR_SBOplEmu,'sblaster','oplemu','default');
  AddBooleanRec(NR_SBCMS,'sblaster','cms',false);
  AddBooleanRec(NR_SBAdlibGoldSurround,'sblaster','adlibgoldsurround',False);
  AddBooleanRec(NR_SBGoldplay,'sblaster','goldplay',false);
  AddStringRec(NR_SBFilter,'sblaster','sb_filter','');
  AddBooleanRec(NR_SBFilterAlwaysOn,'sblaster','sb_filter_always_on',false);
  AddIntegerRec(NR_SBWarmup,'sblaster','sbwarmup',100);
  AddStringRec(NR_AWE32MemorySize,'emu8k','memsize','512');
  AddStringRec(NR_AWE32RomFile,'emu8k','rompath','');
  AddBooleanRec(NR_GUS,'gus','gus',false);
  AddIntegerRec(NR_GUSRate,'gus','gusrate',44100);
  AddStringRec(NR_GUSBase,'gus','gusbase','240');
  AddIntegerRec(NR_GUSIRQ,'gus','irq1',5);
  AddIntegerRec(NR_GUSDMA,'gus','dma1',1);
  AddStringRec(NR_GUSUltraDir,'gus','ultradir','C:\ULTRASND');
  AddStringRec(NR_GUSDrive,'gus','gusdrive','');
  AddStringRec(NR_GUSFilter,'gus','gus_filter','');
  AddStringRec(NR_GUSMemSize,'gus','gusmemsize','');
  AddStringRec(NR_GUSType,'gus','gustype','');
  AddStringRec(NR_GUSMasterVolume,'gus','gus master volume','');
  AddBooleanRec(NR_GUSMixer,'gus','gusmixer',true);
  AddStringRec(NR_MIDIType,'midi','mpu401','intelligent');
  AddStringRec(NR_MIDIDevice,'midi','device','default');
  AddStringRec(NR_MIDIConfig,'midi','config','');
  AddStringRec(NR_MIDIMT32Mode,'midi','MT32Mode','auto');
  AddStringRec(NR_MIDIMT32Time,'midi','MT32Time','5');
  AddStringRec(NR_MIDIMT32Level,'midi','MT32Level','3');
  AddStringRec(NR_MIDIMT32RomDir,'midi','MT32RomDir','');
  AddStringRec(NR_MIDIMT32Model,'midi','MT32Model','auto');
  AddStringRec(NR_SoundCanvasRomDir,'midi','SoundCanvasRomDir','');
  AddStringRec(NR_SoundCanvasModel,'midi','SoundCanvasModel','auto');
  AddBooleanRec(NR_SoundCanvasFilter,'midi','SoundCanvasFilter',True);
  AddBooleanRec(NR_SpeakerPC,'speaker','pcspeaker',true);
  AddIntegerRec(NR_SpeakerRate,'speaker','pcrate',44100);
  AddStringRec(NR_SpeakerTandy,'speaker','tandy','auto');
  AddIntegerRec(NR_SpeakerTandyRate,'speaker','tandyrate',44100);
  AddBooleanRec(NR_SpeakerDisney,'speaker','disney',true);
  AddStringRec(NR_SpeakerPCMode,'speaker','pcspeakermode','');
  AddStringRec(NR_SpeakerLptDac,'speaker','lpt_dac','');
  AddBooleanRec(NR_MixerSwapStereo,'mixer','swapstereo',false);
  AddBooleanRec(NR_MixerSampleAccurate,'mixer','sample accurate',false);
  AddBooleanRec(NR_MixerDCBiasCorrection,'mixer','dc bias correction',false);
  AddBooleanRec(NR_MixerCompressor,'mixer','compressor',false);
  AddStringRec(NR_MixerCrossfeed,'mixer','crossfeed','');
  AddStringRec(NR_MixerReverb,'mixer','reverb','');
  AddStringRec(NR_MixerChorus,'mixer','chorus','');
  AddStringRec(NR_MixerReverbMix,'mixer','reverb_mix','');
  AddStringRec(NR_MixerChorusMix,'mixer','chorus_mix','');
  AddBooleanRec(NR_Pit2GateAtStart,'sound','pit2_gate_at_start',False);
  AddStringRec(NR_SpeakerPCFilter,'speaker','pcspeaker_filter','');
  AddStringRec(NR_SpeakerLptDacFilter,'speaker','lpt_dac_filter','');
  AddBooleanRec(NR_PS1Audio,'speaker','ps1audio',false);
  AddStringRec(NR_PS1AudioRate,'speaker','ps1audiorate','');
  AddBooleanRec(NR_WSS,'wss','wss',false);
  AddStringRec(NR_FluidChorus,'midi','FluidChorus','');
  AddStringRec(NR_FluidReverb,'midi','FluidReverb','');
  AddStringRec(NR_FluidFilter,'midi','FluidFilter','');
  AddStringRec(NR_FluidDriver,'midi','FluidDriver','');
  AddStringRec(NR_MIDIBase,'midi','mpubase','330');
  AddStringRec(NR_MIDIIRQ,'midi','mpuirq','9');
  AddStringRec(NR_MIDISampleRate,'midi','samplerate','48000');
  AddStringRec(NR_ReelMagic,'reelmagic','reelmagic','');
  AddStringRec(NR_ReelMagicKey,'reelmagic','reelmagic_key','');
  AddStringRec(NR_ReelMagicFCode,'reelmagic','reelmagic_fcode','');
  AddStringRec(NR_JoystickType,'joystick','joysticktype','none');
  AddBooleanRec(NR_JoystickTimed,'joystick','timed',True);
  AddBooleanRec(NR_JoystickAutoFire,'joystick','autofire',False);
  AddBooleanRec(NR_JoystickSwap34,'joystick','swap34',False);
  AddBooleanRec(NR_JoystickButtonwrap,'joystick','buttonwrap',False);

  AddBooleanRec(NR_NE2000,'ne2000','ne2000',false);
  AddStringRec(NR_NE2000Base,'ne2000','ne2000base','300');
  AddIntegerRec(NR_NE2000IRQ,'ne2000','ne2000irq',3);
  AddStringRec(NR_NE2000MACAddress,'ne2000','macaddress','AC:DE:48:88:99:AA');
  AddStringRec(NR_NE2000RealInterface,'ne2000','realinterface','');

  AddBooleanRec(NR_Innova,'Innova','Innova',false);
  AddIntegerRec(NR_InnovaRate,'Innova','rate',22050);
  AddStringRec(NR_InnovaBase,'Innova','base','280');
  AddIntegerRec(NR_InnovaQuality,'Innova','quality',0);
  AddBooleanRec(NR_InnovaEntertainer,'Innova','Entertainer',false);

  AddStringRec(NR_Autoexec,'Extra','autoexec','');
  AddBooleanRec(NR_AutoexecOverridegamestart,'Extra','Overridegamestart',False);
  AddBooleanRec(NR_AutoexecOverrideMount,'Extra','OverrideMount',False);
  AddStringRec(NR_AutoexecBootImage,'Extra','BootImage','');
  AddStringRec(NR_AutoexecFinalization,'Extra','Finalization','');

  AddStringRec(NR_CustomSettings,'Extra','CustomSettings','');
  AddStringRec(NR_Environment,'Extra','Environment','PATH[61]Z:\');

  AddIntegerRec(NR_LastOpenTab,'Extra','Tab',0);
  AddIntegerRec(NR_LastOpenTabModern,'Extra','Tab2',-1);

  AddStringRec(NR_ProfileMode,'Extra','ProfileMode','DOSBox');

  AddStringRec(NR_ScummVMGame,'ScummVM','GameName','');
  AddStringRec(NR_ScummVMPath,'ScummVM','GamePath','');
  AddStringRec(NR_ScummVMZip,'ScummVM','GameZipFile','');
  AddStringRec(NR_ScummVMFilter,'ScummVM','Filter','2x');
  AddStringRec(NR_ScummVMRenderMode,'ScummVM','RenderMode','');
  AddIntegerRec(NR_ScummVMAutosave,'ScummVM','AutosavePeriod',300);
  AddStringRec(NR_ScummVMLanguage,'ScummVM','Language','');
  AddIntegerRec(NR_ScummVMMusicVolume,'ScummVM','MusicVolume',192);
  AddIntegerRec(NR_ScummVMSpeechVolume,'ScummVM','SpeechVolume',192);
  AddIntegerRec(NR_ScummVMSFXVolume,'ScummVM','SFXVolume',192);
  AddIntegerRec(NR_ScummVMMIDIGain,'ScummVM','MIDIGain',100);
  AddIntegerRec(NR_ScummVMSampleRate,'ScummVM','SampleRate',22050);
  AddStringRec(NR_ScummVMMusicDriver,'ScummVM','MusicDriver','auto');
  AddBooleanRec(NR_ScummVMNativeMT32,'ScummVM','NativeMT32',False);
  AddBooleanRec(NR_ScummVMEnableGS,'ScummVM','EnableGS',False);
  AddBooleanRec(NR_ScummVMMultiMIDI,'ScummVM','MultiMIDI',False);
  AddIntegerRec(NR_ScummVMTalkSpeed,'ScummVM','TalkSpeed',60);
  AddBooleanRec(NR_ScummVMSpeechMute,'ScummVM','SpeechMute',False);
  AddBooleanRec(NR_ScummVMSubtitles,'ScummVM','Subtitles',True);
  AddStringRec(NR_ScummVMSavePath,'ScummVM','Savepath','');
  AddBooleanRec(NR_ScummVMConfirmExit,'ScummVM','ConfirmExit',False);
  AddIntegerRec(NR_ScummVMCDROM,'ScummVM','CDROM',0);
  AddIntegerRec(NR_ScummVMJoystickNum,'ScummVM','JoystickNum',0);
  AddBooleanRec(NR_ScummVMAltIntro,'ScummVM','AltIntro',False);
  AddIntegerRec(NR_ScummVMGFXDetails,'ScummVM','GFXDetails',3);
  AddBooleanRec(NR_ScummVMMusicMute,'ScummVM','MusicMute',False);
  AddBooleanRec(NR_ScummVMObjectLabels,'ScummVM','ObjectLabels',False);
  AddBooleanRec(NR_ScummVMReverseStereo,'ScummVM','ReverseStereo',False);
  AddBooleanRec(NR_ScummVMSFXMute,'ScummVM','SFXMute',False);
  AddIntegerRec(NR_ScummVMWalkspeed,'ScummVM','Walkspeed',2);
  AddStringRec(NR_ScummVMExtraPath,'ScummVM','ExtraPath','');
  AddStringRec(NR_ScummVMPlatform,'ScummVM','Platform','');
  AddStringRec(NR_ScummVMParameters,'ScummVM','AdditionalParameters','');
  AddStringRec(NR_ScummVMExtraOptions,'ScummVM','ScummGameOptions','');
  AddStringRec(NR_ScummVMExtraVariant,'ScummVM','ExtraVariant','');
  AddStringRec(NR_ScummVMHasSpecialOptions,'ScummVM','HasSpecialOptions','');
  AddStringRec(NR_ScummVMGfxMode,'ScummVM','GfxMode','');
  AddStringRec(NR_ScummVMScaler,'ScummVM','Scaler','');
  AddStringRec(NR_ScummVMScaleFactor,'ScummVM','ScaleFactor','');
  AddStringRec(NR_ScummVMStretchMode,'ScummVM','StretchMode','');
  AddStringRec(NR_ScummVMShader,'ScummVM','Shader','');
  AddBooleanRec(NR_ScummVMFiltering,'ScummVM','Filtering',False);
  AddStringRec(NR_ScummVMVSync,'ScummVM','VSync','');
  AddStringRec(NR_ScummVMRenderer,'ScummVM','Renderer','');
  AddStringRec(NR_ScummVMAntialiasing,'ScummVM','Antialiasing','');
  AddStringRec(NR_ScummVMOplDriver,'ScummVM','OplDriver','');

  AddStringRec(NR_CommandBeforeExecution,'ExtraCommands','BeforeExecution','');
  AddStringRec(NR_CommandAfterExecution,'ExtraCommands','AfterExecution','');
  AddBooleanRec(NR_CommandBeforeExecutionWait,'ExtraCommands','BeforeExecution.Wait',True);
  AddBooleanRec(NR_CommandBeforeExecutionMinimized,'ExtraCommands','BeforeExecution.Minimized',False);
  AddBooleanRec(NR_CommandAfterExecutionMinimized,'ExtraCommands','AfterExecution.Minimized',False);
  AddBooleanRec(NR_CommandBeforeExecutionParallel,'ExtraCommands','BeforeExecution.Parallel',False);
  AddBooleanRec(NR_CommandAfterExecutionParallel,'ExtraCommands','AfterExecution.Parallel',False);
  AddBooleanRec(NR_RunAsAdmin,'Extra','RunAsAdmin',False);

  AddStringRec(NR_AddtionalChecksumFile1,'ExtraGameIdentify','File1.Filename','');
  AddStringRec(NR_AddtionalChecksumFile1Checksum,'ExtraGameIdentify','File1.Checksum','');
  AddStringRec(NR_AddtionalChecksumFile2,'ExtraGameIdentify','File2.Filename','');
  AddStringRec(NR_AddtionalChecksumFile2Checksum,'ExtraGameIdentify','File2.Checksum','');
  AddStringRec(NR_AddtionalChecksumFile3,'ExtraGameIdentify','File3.Filename','');
  AddStringRec(NR_AddtionalChecksumFile3Checksum,'ExtraGameIdentify','File3.Checksum','');
  AddStringRec(NR_AddtionalChecksumFile4,'ExtraGameIdentify','File4.Filename','');
  AddStringRec(NR_AddtionalChecksumFile4Checksum,'ExtraGameIdentify','File4.Checksum','');
  AddStringRec(NR_AddtionalChecksumFile5,'ExtraGameIdentify','File5.Filename','');
  AddStringRec(NR_AddtionalChecksumFile5Checksum,'ExtraGameIdentify','File5.Checksum','');
  AddBooleanRec(NR_Win32,'win32','win32',False);
  AddStringRec(NR_Win32Version,'win32','win32_version','');
  AddStringRec(NR_Win32Depth,'win32','win32_depth','');
  AddStringRec(NR_Win32Desktop,'win32','win32_desktop','');
  AddStringRec(NR_Win32Shims,'win32','win32_shims','');
  AddStringRec(NR_Win32DLLs,'win32','win32_dlls','');
  AddStringRec(NR_Win32DLLsReplace,'win32','win32_dlls_replace','');
  AddStringRec(NR_Win32Fonts,'win32','win32_fonts','');
  AddStringRec(NR_Win32FontsDir,'win32','win32_fonts_dir','');
  AddStringRec(NR_GameFixes,'emulator','game_fixes','');
  AddStringRec(NR_GameFixesOff,'emulator','game_fixes_off','');
  AddStringRec(NR_JoystickDeadzone,'joystick','deadzone','');
  AddStringRec(NR_SerialUART,'serial','uart','');
  AddBooleanRec(NR_SerialModemTelnet,'serial','modemtelnet',False);
  AddStringRec(NR_VeriteRisc,'verite','risc','');
  AddStringRec(NR_VeriteMhz,'verite','mhz','');
  AddStringRec(NR_VeriteRom,'verite','rom','');
  AddStringRec(NR_ToadForceMemory,'toadforce','memory','');
  AddStringRec(NR_ToadForceRenderer,'toadforce','renderer','');
  AddStringRec(NR_ToadForceGamma,'toadforce','gamma','');
  AddStringRec(NR_ToadForceIdentity,'toadforce','identity','');
  AddStringRec(NR_CrtCurvature,'video','crt_curvature','');
  AddStringRec(NR_CrtGlow,'video','crt_glow','');
  AddBooleanRec(NR_Rewind,'emulator','rewind',False);
  AddStringRec(NR_RewindMemory,'emulator','rewind_memory','');
  AddStringRec(NR_RewindInterval,'emulator','rewind_interval','');
  AddStringRec(NR_WindowViewport,'render','windowviewport','');
  AddStringRec(NR_WindowViewportFixedWidth,'render','windowviewportfixedwidth','');
  AddStringRec(NR_WindowViewportFixedHeight,'render','windowviewportfixedheight','');
  AddStringRec(NR_WindowViewportPercent,'render','windowviewportpercent','');
  AddStringRec(NR_WindowViewportRelativeWidth,'render','windowviewportrelativewidth','');
  AddStringRec(NR_WindowViewportRelativeHeight,'render','windowviewportrelativeheight','');
  AddStringRec(NR_PrinterDevice,'printer','device','');
  AddStringRec(NR_PrinterFontPath,'printer','fontpath','');
  AddStringRec(NR_Win32Indeo3Dither,'emulator','win32_indeo3_dither','');
  AddStringRec(NR_Upscaler,'emulator','upscaler','');

  FastAddRecDone;
end;

Function TGameH.GetExtraPrgFile(I : Integer) : String;
begin
  result:='';
  If (I<0) or (I>49) then exit;
  result:=GetString(NR_ExtraPrgFile+I);
end;

Function TGameH.GetExtraPrgFileParameter(I : Integer) : String;
begin
  result:='';
  If (I<0) or (I>49) then exit;
  result:=GetString(NR_ExtraPrgFileParameter+I);
end;

function TGameH.GetLicense: String;
Var I : Integer;
    St : TStringList;
begin
  result:='';
  St:=StringToStringList(UserInfo);
  try
    For I:=0 to St.Count-1 do If ExtUpperCase(Copy(Trim(St[I]),1,8))='LICENSE=' then begin result:=Copy(Trim(St[I]),9,MaxInt); break; end;
  finally
    St.Free;
  end;
end;

Procedure TGameH.SetExtraPrgFile(I : Integer; S : String);
begin
  If (I<0) or (I>49) then exit;
  SetString(NR_ExtraPrgFile+I,S);
end;

Procedure TGameH.SetExtraPrgFileParameter(I : Integer; S : String);
begin
  If (I<0) or (I>49) then exit;
  SetString(NR_ExtraPrgFileParameter+I,S);
end;

function TGameH.GetMount(I: Integer): String;
begin
  If (I<0) or (I>9) then result:='' else result:=GetString(NR_Mount0+I);

 {Gives a compiler warning for (for me) unknown reason:
 Case I of
    0 : result:=Mount0;
    1 : result:=Mount1;
    2 : result:=Mount2;
    3 : result:=Mount3;
    4 : result:=Mount4;
    5 : result:=Mount5;
    6 : result:=Mount6;
    7 : result:=Mount7;
    8 : result:=Mount8;
    9 : result:=Mount9;
    else result:='';
  end;}
end;

procedure TGameH.SetMount(I: Integer; const Value: String);
begin
  Case I of
    0 : Mount0:=Value;
    1 : Mount1:=Value;
    2 : Mount2:=Value;
    3 : Mount3:=Value;
    4 : Mount4:=Value;
    5 : Mount5:=Value;
    6 : Mount6:=Value;
    7 : Mount7:=Value;
    8 : Mount8:=Value;
    9 : Mount9:=Value;
  end;
end;

Function TGameH.GetWWWNameString(I : Integer) : String;
Var S : String;
begin
  If (I<1) or (I>9) then begin result:=''; exit; end;
  result:=GetString(NR_WWW1Name+(I-1)*2);
  If Trim(result)='' then begin
    result:=GetString(NR_WWW1+(I-1)*2);
    S:=Trim(ExtUpperCase(result));
    if Copy(S,1,7)='HTTP:/'+'/' then result:=Copy(Trim(result),8,MaxInt);
    if Copy(S,1,8)='HTTPS:/'+'/' then result:=Copy(Trim(result),9,MaxInt);
  end;
end;

Function TGameH.GetPlainWWWNameString(I : Integer) : String;
begin
  If (I<1) or (I>9) then begin result:=''; exit; end;
  result:=GetString(NR_WWW1Name+(I-1)*2);
end;

Procedure TGameH.SetWWWNameString(I : Integer; const Value : String);
begin
  If (I<1) or (I>9) then exit;
  SetString(NR_WWW1Name+(I-1)*2,Value);
end;

Function TGameH.GetWWWString(I : Integer) : String;
begin
  If (I<1) or (I>9) then begin result:=''; exit; end;
  result:=GetString(NR_WWW1+(I-1)*2);
end;

Procedure TGameH.SetWWWString(I : Integer; const Value : String);
begin
  If (I<1) or (I>9) then exit;
  SetString(NR_WWW1+(I-1)*2,Value);
end;

procedure TGameH.LoadCache;
begin
  CacheName:=Name;
  CacheNameUpper:=ExtUpperCase(CacheName);
  CacheGenre:=Genre;
  CacheGenreUpper:=ExtUpperCase(CacheGenre);
  CacheDeveloper:=Developer;
  CacheDeveloperUpper:=ExtUpperCase(CacheDeveloper);
  CachePublisher:=Publisher;
  CachePublisherUpper:=ExtUpperCase(CachePublisher);
  CacheYear:=Year;
  CacheYearUpper:=ExtUpperCase(CacheYear);
  CacheLanguage:=Language;
  CacheLanguageUpper:=ExtUpperCase(CacheLanguage);
  CacheUserInfo:=UserInfo;
end;

Procedure TGameH.ReloadINI;
Var PreviousCustomDOSBoxDir: String;
begin
  PreviousCustomDOSBoxDir:=GetString(NR_CustomDOSBoxDir);
  inherited ReloadINI;
  LoadCache;
  SetDosBoxKind(PreviousCustomDOSBoxDir,GetString(NR_CustomDOSBoxDir));
end;

Procedure TGameH.RenameINI(const NewFile : String);
Var OldName,NewName : String;
begin
  OldName:=ChangeFileExt(SetupFile,'.conf');
  inherited RenameINI(NewFile);
  NewName:=ChangeFileExt(SetupFile,'.conf');
  If Assigned(FGameDB) and FGameDB.CreateConfFilesOnSave then begin
    If FileExists(OldName) then MoveFile(PChar(OldName),PChar(NewName)) else CreateConfFile;
  end;
end;

Procedure TGameH.CreateConfFile;
Var St : TStringList;
begin
  St:=TStringList.Create;
  try
    St.Add('# Configuration file for "'+CacheName+'"');
    St.Add('# Created by DFendX');
    St.SaveToFile(ChangeFileExt(SetupFile,'.conf'));
  finally
    St.Free;
  end;
end;

procedure TGameH.UpdateFile;
begin
  inherited UpdateFile;
  LastModification:=IntToStr(Round(Int(Now)))+'-'+IntToStr(Round(Frac(Now)*86400));
  If Assigned(FGameDB) and FGameDB.CreateConfFilesOnSave then CreateConfFile;
end;

Procedure TGameH.AssignFrom(const ABasePrgSetup : TBasePrgSetup);
Var PreviousCustomDOSBoxDir: String;
begin
  PreviousCustomDOSBoxDir:=GetString(NR_CustomDOSBoxDir);
  inherited AssignFrom(ABasePrgSetup);
  { AssignFromPartially fills rec caches only — recompute kind without SetString
    (SetString(CustomDOSBoxDir) would clear PixelShader/ShaderPreset). }
  SetDosBoxKind(PreviousCustomDOSBoxDir,GetString(NR_CustomDOSBoxDir));
end;

Procedure TGameH.AssignFromButKeepScummVMSettings(const AGame : TGameH);
Var PreviousCustomDOSBoxDir: String;
begin
  PreviousCustomDOSBoxDir:=GetString(NR_CustomDOSBoxDir);
  AssignFromPartially(AGame,ScummVMSettings);
  SetDosBoxKind(PreviousCustomDOSBoxDir,GetString(NR_CustomDOSBoxDir));
end;

procedure TGameH.SetString(const Index: Integer; const Value: String);
var
  Old: String;
begin
  if Index = NR_CustomDOSBoxDir then begin
    Old := GetString(Index);
    SetDosBoxKind(Old, Value);
    inherited SetString(Index, Value);
    { Shader / preset ids are scoped to one DOSBox install; changing the
      install invalidates them. Same value (incl. constructor re-set) keeps. }
    if not SameText(Trim(Old), Trim(Value)) then begin
      inherited SetString(NR_PixelShader, '');
      inherited SetString(NR_ShaderPreset, '');
    end;
  end else
    inherited SetString(Index, Value);
end;

procedure TGameH.SetDosBoxKind(const PreviousCustomDOSBoxDir, NewCustomDOSBoxDir: String);
begin
  if Trim(NewCustomDOSBoxDir) = '' then
    FDosBoxKind := dbkNone
  else
    FDosBoxKind := dbkUnknown;
end;

function TGameH.MIDIDeviceIs(const Device: String): Boolean;
Var D: String;
begin
  D:=Trim(MIDIDevice);
  if SameText(D,'fluidsynth') then
    D:='soundfont';
  Result:=SameText(D,Trim(Device));
end;

function TGameH.isGlideEnabled: Boolean;
Var S: String;
begin
  If not GlideEnabled then begin Result:=False; exit; end;
  S:=Trim(ExtUpperCase(GlideEmulation));
  Result:=(S='TRUE') or (S='1') or (S='ON') or (S='EMU');
end;

function TGameH.ResolveGameTitle: String;
begin
  result:=Trim(GameTitle);
  if result='' then result:=Name;
end;

{ TGameDBH }

constructor TGameDBH.Create(const ADir : String; const ADBType : TGameDBType; const ATimeStampCheck : Boolean);
begin
  inherited Create;
  FCreateConfFilesOnSave:=False;
  FGameList:=Classes.TList.Create;
  FConfOpt:=TConfOptH.Create;
  If ATimeStampCheck then FConfOpt.CacheAllStrings;
  FDir:=IncludeTrailingPathDelimiter(ADir);
  FDBType:=ADBType;
  FTimeStampCheck:=ATimeStampCheck;
end;

destructor TGameDBH.Destroy;
begin
  If PrgSetup.BinaryCache then begin
    If FGameList.Count>20 then StoreBinCache else SysUtils.DeleteFile(FDir+CacheFile);
  end;
  Clear;
  FGameList.Free;
  FConfOpt.Free;
  inherited Destroy;
end;

procedure TGameDBH.Clear;
Var I : Integer;
begin
  For I:=0 to FGameList.Count-1 do TGameH(FGameList[I]).Free;
  FGameList.Clear;
end;

Function TGameDBH.GetProfilesListFromDrive : TStringList;
Var Rec : TSearchRec;
    I : Integer;
begin
  result:=TStringList.Create;

  I:=FindFirst(FDir+'*.prof',faAnyFile,Rec);
  try
    while I=0 do begin
      If (Rec.Attr and faDirectory)=0 then result.AddObject(Rec.Name,TObject(DateTimeToFileDate(Rec.TimeStamp)));
      I:=FindNext(Rec);
    end;
  finally
    SysUtils.FindClose(Rec);
  end;
end;

procedure TGameDBH.DeleteOldFiles;
Var Rec : TSearchRec;
    I : Integer;
begin
  If not PrgSetup.CreateConfFilesForProfiles or (OperationMode=omPortable) then begin
    I:=FindFirst(FDir+'*.conf',faAnyFile,Rec);
    try
      while I=0 do begin
        ExtDeleteFile(FDir+Rec.Name,ftProfile);
        I:=FindNext(Rec);
      end;
    finally
      SysUtils.FindClose(Rec);
    end;
  end;

  I:=FindFirst(FDir+'Tempprof.*',faAnyFile,Rec);
  try
    while I=0 do begin
      ExtDeleteFile(FDir+Rec.Name,ftProfile);
      I:=FindNext(Rec);
    end;
  finally
    SysUtils.FindClose(Rec);
  end;
end;

function TGameDBH.MakePROFFileName(const AName, ADir: String; const CheckExistingFiles : Boolean): String;
const AllowedChars='ABCDEFGHIJKLMNOPQRSTUVWXYZ?????????abcdefghijklmnopqrstuvwxyz????????????01234567890-_=.,;!() ';
Var I : Integer;
begin
  result:='';
  For I:=1 to length(AName) do if Pos(AName[I],AllowedChars)>0 then result:=result+AName[I];
  if result='' then result:='Game';

  if FileExists(ADir+result+'.prof') and CheckExistingFiles then begin
    I:=0;
    repeat inc(I) until not FileExists(ADir+result+IntToStr(I)+'.prof');
    result:=ADir+result+IntToStr(I)+'.prof';
  end else begin
    result:=ADir+result+'.prof';
  end;
end;

Function TGameDBH.ProfFileName(const AName : String; const CheckExistingFiles : Boolean) : String;
Var S : String;
begin
  S:=Trim(ExtUpperCase(AName));
  If (Copy(S,length(S)-4,5)='.PROF') or (Copy(S,length(S)-4,5)='.CONF') then begin
    S:=Trim(AName); S:=Trim(Copy(S,1,length(S)-5));
  end else begin
    S:=AName;
  end;
  result:=MakePROFFileName(Trim(S),FDir,CheckExistingFiles);
end;

Function TGameDBH.Add(const AGame : TGameH; const AName : String) : Integer;
begin
  AGame.Name:=AName;
  AGame.OnChanged:=GameChanged;
  result:=FGameList.Add(AGame);
  AGame.GameDB:=self;
end;

Function TGameDBH.Add(const AGame : TGameH) : Integer;
begin
  result:=Add(AGame, AGame.Name);
end;

function TGameDBH.IndexOf(const AGame: TGameH): Integer;
Var I : Integer;
begin
  result:=-1;
  For I:=0 to FGameList.Count-1 do If TGameH(FGameList[I])=AGame then begin result:=I; exit; end;
end;

function TGameDBH.IndexOf(const AGame: String): Integer;
Var I : Integer;
begin
  result:=-1;
  For I:=0 to FGameList.Count-1 do If TGameH(FGameList[I]).Name=AGame then begin result:=I; exit; end;
end;

function TGameDBH.GetCount: Integer;
begin
  result:=FGameList.Count;
end;

function TGameDBH.GetGame(I: Integer): TGameH;
begin
  If (I<0) or (I>=FGameList.Count) then result:=nil else result:=TGameH(FGameList[I]);
end;

function TGameDBH.GetSortedGamesList: Classes.TList;
Var St : TStringList;
    I : Integer;
begin
  St:=TStringList.Create;
  try
    For I:=0 to FGameList.Count-1 do St.AddObject(TGameH(FGameList[I]).Name,TGameH(FGameList[I]));
    St.Sort;

    result:=Classes.TList.Create;
    For I:=0 to St.Count-1 do result.Add(St.Objects[I]);
  finally
    St.Free;
  end;
end;

Function GetList(const St : TStringList) : TStringList;
Var StUpper : TStringList;
    I,J : Integer;
    S,T : String;
begin
  result:=TStringList.Create;
  StUpper:=TStringList.Create;
  try
    For I:=0 to St.Count-1 do begin
      S:=Trim(St[I]);
      If S='' then S:=LanguageSetup.NotSet;
      while S<>'' do begin
        J:=Pos(';',S);
        If J>0 then begin
          T:=Trim(Copy(S,1,J-1));
          S:=Trim(Copy(S,J+1,MaxInt));
        end else begin
          T:=S; S:='';
        end;
        If StUpper.IndexOf(ExtUpperCase(T))<0 then begin
          result.Add(T);
          StUpper.Add(ExtUpperCase(T));
        end;
      end;
    end;
  finally
    StUpper.Free;
  end;
  result.Sort;
end;

function TGameDBH.GetGenreList(WithDefaultProfile : Boolean; const HideWindowsProfiles : Boolean): TStringList;
Var I : Integer;
    St : TStringList;
begin
  St:=TStringList.Create;
  try
    For I:=0 to FGameList.Count-1 do If WithDefaultProfile or (TGameH(FGameList[I]).Name<>DosBoxDOSProfile) then begin
      If HideWindowsProfiles and IsWindowsExeMode(TGameH(FGameList[I]).ProfileMode) then continue;
      St.Add(TGameH(FGameList[I]).CacheGenre);
    end;
    result:=GetList(St);
  finally
    St.Free;
  end;
end;

function TGameDBH.GetDeveloperList(WithDefaultProfile : Boolean; const HideWindowsProfiles : Boolean): TStringList;
Var I : Integer;
    St : TStringList;
begin
  St:=TStringList.Create;
  try
    For I:=0 to FGameList.Count-1 do If WithDefaultProfile or (TGameH(FGameList[I]).Name<>DosBoxDOSProfile) then begin
      If HideWindowsProfiles and IsWindowsExeMode(TGameH(FGameList[I]).ProfileMode) then continue;
      St.Add(TGameH(FGameList[I]).CacheDeveloper);
    end;
    result:=GetList(St);
  finally
    St.Free;
  end;
end;

function TGameDBH.GetPublisherList(WithDefaultProfile : Boolean; const HideWindowsProfiles : Boolean): TStringList;
Var I : Integer;
    St : TStringList;
begin
  St:=TStringList.Create;
  try
    For I:=0 to FGameList.Count-1 do If WithDefaultProfile or (TGameH(FGameList[I]).Name<>DosBoxDOSProfile) then begin
      If HideWindowsProfiles and IsWindowsExeMode(TGameH(FGameList[I]).ProfileMode) then continue;
      St.Add(TGameH(FGameList[I]).CachePublisher);
    end;
    result:=GetList(St);
  finally
    St.Free;
  end;
end;

function TGameDBH.GetYearList(WithDefaultProfile : Boolean; const HideWindowsProfiles : Boolean): TStringList;
Var I : Integer;
    St : TStringList;
begin
  St:=TStringList.Create;
  try
    For I:=0 to FGameList.Count-1 do If WithDefaultProfile or (TGameH(FGameList[I]).Name<>DosBoxDOSProfile) then begin
      If HideWindowsProfiles and IsWindowsExeMode(TGameH(FGameList[I]).ProfileMode) then continue;
      St.Add(TGameH(FGameList[I]).CacheYear);
    end;
    result:=GetList(St);
  finally
    St.Free;
  end;
end;

function TGameDBH.GetLanguageList(WithDefaultProfile : Boolean; const HideWindowsProfiles : Boolean): TStringList;
Var I : Integer;
    St : TStringList;
begin
  St:=TStringList.Create;
  try
    For I:=0 to FGameList.Count-1 do If WithDefaultProfile or (TGameH(FGameList[I]).Name<>DosBoxDOSProfile) then begin
      If HideWindowsProfiles and IsWindowsExeMode(TGameH(FGameList[I]).ProfileMode) then continue;
      St.Add(TGameH(FGameList[I]).CacheLanguage);
    end;
    result:=GetList(St);
  finally
    St.Free;
  end;
end;

Function TGameDBH.GetLicenseList(WithDefaultProfile : Boolean =True; const HideWindowsProfiles : Boolean = False) : TStringList;
Var I : Integer;
    St : TStringList;
begin
  St:=TStringList.Create;
  try
    For I:=0 to FGameList.Count-1 do If WithDefaultProfile or (TGameH(FGameList[I]).Name<>DosBoxDOSProfile) then begin
      If HideWindowsProfiles and IsWindowsExeMode(TGameH(FGameList[I]).ProfileMode) then continue;
      St.Add(TGameH(FGameList[I]).License);
    end;
    result:=GetList(St);
  finally
    St.Free;
  end;
end;

Function TGameDBH.GetWWWList(WithDefaultProfile : Boolean =True; const HideWindowsProfiles : Boolean = False) : TStringList;
Var I,J : Integer;
    St : TStringList;
    S : String;
begin
  St:=TStringList.Create;
  try
    For I:=0 to FGameList.Count-1 do If WithDefaultProfile or (TGameH(FGameList[I]).Name<>DosBoxDOSProfile) then begin
      If HideWindowsProfiles and IsWindowsExeMode(TGameH(FGameList[I]).ProfileMode) then continue;
      For J:=1 to 9 do begin
        S:=TGameH(FGameList[I]).WWW[J];
        If (J=1) or (Trim(S)<>'') then St.Add(S);
      end;
    end;
    result:=GetList(St);
  finally
    St.Free;
  end;
end;

Function TGameDBH.GetWWWNameList(WithDefaultProfile : Boolean =True; const HideWindowsProfiles : Boolean = False) : TStringList;
Var I,J : Integer;
    St : TStringList;
    S : String;
begin
  St:=TStringList.Create;
  try
    For I:=0 to FGameList.Count-1 do If WithDefaultProfile or (TGameH(FGameList[I]).Name<>DosBoxDOSProfile) then begin
      If HideWindowsProfiles and IsWindowsExeMode(TGameH(FGameList[I]).ProfileMode) then continue;
      For J:=1 to 9 do begin
        S:=TGameH(FGameList[I]).WWWNamePlain[J];
        If Trim(S)<>'' then St.Add(S);
      end;
    end;
    result:=GetList(St);
  finally
    St.Free;
  end;
end;

Function TGameDBH.GetKeyValueList(const Key : String; WithDefaultProfile : Boolean =True) : TStringList;
Var StUpper,St,St2 : TStringList;
    I,J,K : Integer;
    S,T,KeyUpper,Val : String;
begin
  result:=TStringList.Create;
  StUpper:=TStringList.Create;
  St:=TStringList.Create;
  KeyUpper:=ExtUpperCase(Key);
  try
    For I:=0 to FGameList.Count-1 do If WithDefaultProfile or (TGameH(FGameList[I]).Name<>DosBoxDOSProfile) then begin

      St2:=StringToStringList(TGameH(FGameList[I]).CacheUserInfo);
      try
        Val:='';
        For K:=0 to St2.Count-1 do begin
          S:=St2[K]; J:=Pos('=',S); If J=0 then T:='' else begin T:=Trim(Copy(S,J+1,MaxInt)); S:=Trim(Copy(S,1,J-1)); end;
          If Trim(ExtUpperCase(S))=KeyUpper then begin Val:=Trim(T); break; end;
        end;
        If Val='' then Val:=LanguageSetup.NotSet;
        S:=Val;
        while S<>'' do begin
          J:=Pos(';',S);
          If J>0 then begin
            T:=Trim(Copy(S,1,J-1));
            S:=Trim(Copy(S,J+1,MaxInt));
          end else begin
            T:=S; S:='';
          end;
          If StUpper.IndexOf(ExtUpperCase(T))<0 then begin
            result.Add(T);
            StUpper.Add(ExtUpperCase(T));
          end;
        end;
      finally
        St2.Free;
      end;
    end;
  finally
    St.Free;
    StUpper.Free;
  end;
  result.Sort;
end;

Function TGameDBH.GetUserKeys : TStringList;
Var StUpper,St : TStringList;
    I,J,K : Integer;
    S : String;
begin
  result:=TStringList.Create;
  StUpper:=TStringList.Create;
  try
    For I:=0 to FGameList.Count-1 do begin
      St:=StringToStringList(TGameH(FGameList[I]).CacheUserInfo);
      try
        For K:=0 to St.Count-1 do begin
          S:=St[K]; J:=Pos('=',S); If J=0 then continue;
          S:=Trim(Copy(S,1,J-1));
          If StUpper.IndexOf(ExtUpperCase(S))>=0 then continue;
          result.Add(S);
          StUpper.Add(ExtUpperCase(S));
        end;
      finally
        St.Free;
      end;
    end;
  finally
    StUpper.Free;
  end;
  result.Sort;
end;

procedure TGameDBH.GameChanged(Sender: TObject);
begin
  If Assigned(FOnChanged) then FOnChanged(self);
end;

procedure TGameDBH.StoreAllValues;
Var I : Integer;
begin
  For I:=0 to FGameList.Count-1 do TGameH(FGameList[I]).StoreAllValues;
end;

procedure TGameDBH.LoadCache;
Var I : Integer;
begin
  For I:=0 to FGameList.Count-1 do TGameH(FGameList[I]).LoadCache;
end;

procedure TGameDBH.RefreshDosBoxKindsForInstall(const InstallNames: TDictionary<String,TDOSBoxSetting>);
Var I : Integer;
    G : TGameH;
    S : String;
    Install : TDOSBoxSetting;
begin
  if (InstallNames=nil) or (InstallNames.Count=0) then Exit;
  For I:=0 to FGameList.Count-1 do begin
    G:=TGameH(FGameList[I]);
    S:=Trim(G.CustomDOSBoxDir);
    if S='' then Continue;
    if not InstallNames.TryGetValue(ExtUpperCase(S),Install) then Continue;
    G.FDosBoxKind:=Install.DosBoxKind;
  end;
end;

procedure TGameDBH.RefreshDosBoxKinds;
Var I : Integer;
    G : TGameH;
begin
  For I:=0 to FGameList.Count-1 do begin
    G:=TGameH(FGameList[I]);
    G.SetDosBoxKind(G.CustomDOSBoxDir,G.CustomDOSBoxDir);
  end;
end;

Procedure TGameDBH.StoreBinCache;
Var St,StFinal : TMemoryStream;
    Index : Array['A'..'Z'] of TStringList;
    IndexRest : TStringList;
    I,J : Integer;
    W : Word;
    G : TGameH;
    C : Char;
    S : String;
    A : AnsiString;
begin
  LogInfo('StoreBinCache: writing '+IntToStr(FGameList.Count)+' entries to '+FDir+CacheFile);
  St:=TMemoryStream.Create;
  IndexRest:=TStringList.Create;
  For C:='A' to 'Z' do Index[C]:=TStringList.Create;
  try
    {Store game data to temporary stream}
    For I:=0 to FGameList.Count-1 do begin
      G:=TGameH(FGameList[I]);
      S:=ExtractFileName(G.SetupFile);
      S:=ExtUpperCase(S);
      If S<>'' then C:=S[1] else C:=' ';
      J:=St.Position;
      If (C>='A') and (C<='Z') then
      Index[C].AddObject(S,TObject(J)) else IndexRest.AddObject(S,TObject(J));
      J:=GetDOSFileDate(G.SetupFile);
      St.WriteBuffer(J,SizeOf(Integer));
      G.SaveToStream(St);
    end;

    {Store to output file}
    StFinal:=TMemoryStream.Create;
    try
      {Write ID}
      StFinal.WriteBuffer(CacheVersionString[1],length(CacheVersionString)*SizeOf(Char));
      StFinal.WriteBuffer(CacheInfoString[1],length(CacheInfoString)*SizeOf(Char));
      If FGameList.Count>0 then I:=TGameH(FGameList[0]).GetBinaryVersionID else I:=0;
      StFinal.WriteBuffer(I,SizeOf(Integer));

      {Write index — on-disk: Word length + that many Ansi bytes (historical format)}
      For C:='A' to 'Z' do begin
        I:=Index[C].Count; StFinal.WriteBuffer(I,SizeOf(Integer));
        For I:=0 to Index[C].Count-1 do begin
          A:=AnsiString(ChangeFileExt(Index[C][I],''));
          W:=length(A); StFinal.WriteBuffer(W,SizeOf(Word));
          If W>0 then StFinal.WriteBuffer(A[1],W);
          J:=Integer(Index[C].Objects[I]); StFinal.WriteBuffer(J,SizeOf(Integer));
        end;
      end;
      I:=IndexRest.Count; StFinal.WriteBuffer(I,SizeOf(Integer));
      For I:=0 to IndexRest.Count-1 do begin
        A:=AnsiString(ChangeFileExt(IndexRest[I],''));
        W:=length(A); StFinal.WriteBuffer(W,SizeOf(Word));
        If W>0 then StFinal.WriteBuffer(A[1],W);
        J:=Integer(IndexRest.Objects[I]); StFinal.WriteBuffer(J,SizeOf(Integer));
      end;

      {Write data}
      StFinal.CopyFrom(St,0);

      StFinal.SaveToFile(FDir+CacheFile);
      LogInfo('StoreBinCache: saved '+FDir+CacheFile);
    finally
      StFinal.Free;
    end;
  finally
    IndexRest.Free;
    For C:='A' to 'Z' do Index[C].Free;
    St.Free;
  end;
end;

Procedure TGameDBH.InitLoadBinCache;
Var C : Char;
    S : String;
    A : AnsiString;
    I,J,K : Integer;
    W : Word;
begin
  BinLoadCache:=TMemoryStream.Create;
  For C:='A' to 'Z' do BinLoadCacheIndex[C]:=TStringList.Create;
  BinLoadCacheIndexRest:=TStringList.Create;
  BinLoadCacheOffset:=0;

  If not FileExists(FDir+CacheFile) then exit;
  try BinLoadCache.LoadFromFile(FDir+CacheFile); except exit; end;

  try
    SetLength(S,length(CacheVersionString));
    BinLoadCache.ReadBuffer(S[1],length(S)*SizeOf(Char));
    If S<>CacheVersionString then begin
      BurnLoadBinCache;
      exit;
    end;

    BinLoadCache.Position:=BinLoadCache.Position+length(CacheInfoString)*SizeOf(Char);

    BinLoadCache.ReadBuffer(I,SizeOf(Integer));
    If not CheckGameBinaryVersionID(I) then begin
      BurnLoadBinCache;
      exit;
    end;

  except
    exit;
  end;

  try
    For C:='A' to 'Z' do begin
      BinLoadCache.ReadBuffer(I,SizeOf(Integer));
      For J:=0 to I-1 do begin
        BinLoadCache.ReadBuffer(W,SizeOf(Word));
        SetLength(A,W); If W>0 then BinLoadCache.ReadBuffer(A[1],W);
        BinLoadCache.ReadBuffer(K,SizeOf(Integer));
        BinLoadCacheIndex[C].AddObject(String(A),TObject(K));
      end;
    end;
    BinLoadCache.ReadBuffer(I,SizeOf(Integer));
    For J:=0 to I-1 do begin
      BinLoadCache.ReadBuffer(W,SizeOf(Word));
      SetLength(A,W); If W>0 then BinLoadCache.ReadBuffer(A[1],W);
      BinLoadCache.ReadBuffer(K,SizeOf(Integer));
      BinLoadCacheIndexRest.AddObject(String(A),TObject(K));
    end;
  except
    BurnLoadBinCache;
  end;

  BinLoadCacheOffset:=BinLoadCache.Position;
end;

Function TGameDBH.CheckGameBinaryVersionID(const CacheVersionID : Integer) : Boolean;
Var G : TGameH;
begin
  G:=TGameH.Create(PrgSetup);
  try
    result:=(G.GetBinaryVersionID=CacheVersionID);
  finally
    G.Free;
  end;
end;

Procedure TGameDBH.DoneLoadBinCache;
Var C : Char;
begin
  BinLoadCache.Free;
  For C:='A' to 'Z' do BinLoadCacheIndex[C].Free;
  BinLoadCacheIndexRest.Free;
end;

Procedure TGameDBH.BurnLoadBinCache;
Var C : Char;
begin
  If FileExists(FDir+CacheFile) then SysUtils.DeleteFile(FDir+CacheFile);
  For C:='A' to 'Z' do BinLoadCacheIndex[C].Clear;
  BinLoadCacheIndexRest.Clear;
end;

Function TGameDBH.GetLoadBinCacheOffset(const FileName : String; const DOSFileDate : Integer) : Boolean;
Var S : String;
    C : Char;
    I,J : Integer;
begin
  result:=False;

  try
    S:=ExtUpperCase(ChangeFileExt(ExtractFileName(FileName),''));
    If S<>'' then C:=S[1] else C:=' ';

    If (C>='A') and (C<='Z') then begin
      I:=-1;
      If (BinLoadCacheIndexLastIndex[C]>0) and (BinLoadCacheIndexLastIndex[C]<BinLoadCacheIndex[C].Count-1) then begin
        If BinLoadCacheIndex[C][BinLoadCacheIndexLastIndex[C]+1]=S then I:=BinLoadCacheIndexLastIndex[C]+1;
      end;
      If I<0 then I:=BinLoadCacheIndex[C].IndexOf(S);
      If I<0 then exit;
      BinLoadCacheIndexLastIndex[C]:=I;
      J:=Integer(BinLoadCacheIndex[C].Objects[I]);
    end else begin
      I:=-1;
      If (BinLoadCacheIndexRestLastIndex>0) and (BinLoadCacheIndexRestLastIndex<BinLoadCacheIndexRest.Count-1) then begin
        If BinLoadCacheIndexRest[BinLoadCacheIndexRestLastIndex+1]=S then I:=BinLoadCacheIndexRestLastIndex+1;
      end;
      If I<0 then I:=BinLoadCacheIndexRest.IndexOf(S);
      If I<0 then exit;
      BinLoadCacheIndexRestLastIndex:=I;
      J:=Integer(BinLoadCacheIndexRest.Objects[I]);
    end;

    BinLoadCache.Position:=BinLoadCacheOffset+J;

    BinLoadCache.ReadBuffer(I,SizeOf(Integer));
    if I<>DOSFileDate then exit;
  except
    on E: Exception do begin
      LogInfo('GetLoadBinCacheOffset: failed file="'+FileName+'" '+E.ClassName+': '+E.Message);
      exit;
    end;
  end;

  result:=True;
end;

{ DOSBox install resolve }

function ResolveDOSBoxInstallIndex(const InstallNameOrDefault: String): Integer;
var
  S: String;
  I: Integer;
begin
  Result := -1;
  S := Trim(ExtUpperCase(InstallNameOrDefault));
  if (S = '') or (S = 'DEFAULT') then
  begin
    if PrgSetup.DOSBoxSettingsCount > 0 then
      Result := 0;
    Exit;
  end;
  for I := 1 to PrgSetup.DOSBoxSettingsCount - 1 do
    if Trim(ExtUpperCase(PrgSetup.DOSBoxSettings[I].Name)) = S then
    begin
      Result := I;
      Exit;
    end;
end;

function ResolveDOSBoxDir(const CustomDOSBoxDir: String): String;
var
  Idx: Integer;
  Dir, Raw: String;
begin
  Result := '';
  Raw := Trim(CustomDOSBoxDir);
  Idx := ResolveDOSBoxInstallIndex(Raw);
  if Idx >= 0 then
  begin
    if Idx >= PrgSetup.DOSBoxSettingsCount then
      Exit;
    Dir := Trim(PrgSetup.DOSBoxSettings[Idx].DosBoxDir);
    if Dir = '' then
      Exit;
    Result := IncludeTrailingPathDelimiter(MakeAbsPath(Dir, PrgSetup.BaseDir));
    Exit;
  end;
  if Raw = '' then
    Exit;
  Result := IncludeTrailingPathDelimiter(MakeAbsPath(Raw, PrgSetup.BaseDir));
end;

function DefaultMapperFileForProfile(const CustomDOSBoxDir: String): String;
var
  Idx: Integer;
begin
  Result := '';
  Idx := ResolveDOSBoxInstallIndex(CustomDOSBoxDir);
  if Idx < 0 then
    Idx := 0;
  if (Idx < 0) or (Idx >= PrgSetup.DOSBoxSettingsCount) then
    Exit;
  Result := Trim(PrgSetup.DOSBoxSettings[Idx].DosBoxMapperFile);
end;

function MapperBrowseInitialDir(const CustomDOSBoxDir, CurrentMapperField: String): String;
var
  S, Mapper: String;
begin
  Result := '';
  S := Trim(CurrentMapperField);
  if (S <> '') and (ExtUpperCase(S) <> 'DEFAULT') then
  begin
    Result := ExtractFilePath(MakeAbsPath(S, PrgSetup.BaseDir));
    if Result <> '' then
      Exit;
  end;
  Mapper := DefaultMapperFileForProfile(CustomDOSBoxDir);
  if Mapper <> '' then
    Result := ExtractFilePath(MakeAbsPath(Mapper, PrgSetup.BaseDir));
end;

function ResolveDOSBoxKindIconPath(Kind: TDOSBoxKind): String;
var
  FileName: String;
begin
  FileName := DOSBoxKindToIconFileName(Kind);
  Result := ProgramInstallDir + IconSetsFolder + '\DOSBoxKind\' + FileName;
  if not FileExists(Result) then
    Result := PrgDataDir + IconSetsFolder + '\DOSBoxKind\' + FileName;
  if not FileExists(Result) then
    Result := '';
end;

function ResolveDOSBoxKindPreviewPath(Kind: TDOSBoxKind): String;
var
  FileName: String;
begin
  FileName := DOSBoxKindToPreviewFileName(Kind);
  Result := ProgramInstallDir + IconSetsFolder + '\DOSBoxKind\' + FileName;
  if not FileExists(Result) then
    Result := PrgDataDir + IconSetsFolder + '\DOSBoxKind\' + FileName;
  if not FileExists(Result) then
    Result := '';
end;

initialization
  DefaultValueReaderGame:=TGameH.Create('');
finalization
  If Assigned(DefaultValueReaderGame) then DefaultValueReaderGame.Free;
end.
