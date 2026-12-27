unit RustDosConfUnit;
interface

uses Classes, GameDBUnit;

Procedure GenerateRustDosConf(const Game: TGame; const Dest: TStrings; const DOSBoxNr: Integer; const BuildForArchivePackage: Boolean);
Function RustDosCrossfeedAutoexecLine(const Crossfeed: String): String;
Function RustDosSwapStereoAutoexecLine(const Game: TGame): String;

implementation

uses SysUtils, PrgSetupUnit, PrgConsts, CommonHelpers, CommonTools, DosBoxHelpers, MIDITools;

Function RustDosWin32LocaleFromKeyboardLayout(const Layout: String): String;
Var L: String;
begin
  Result:='';
  L:=Trim(ExtLowerCase(Layout));
  If (L='') or (L='default') or (L='none') then exit;
  If (L='us') or (L='ux') or (L='dv') or (L='lh') or (L='rh') then Result:='en-US'
  else If (L='uk') or (L='uk168') then Result:='en-GB'
  else If (L='de') or (L='gr') or (L='de453') or (L='sd') then Result:='de-DE'
  else If (L='fr') or (L='fr120') or (L='sf') or (L='be') or (L='cf501') then Result:='fr-FR'
  else If (L='es') or (L='sp') or (L='la') then Result:='es-ES'
  else If (L='it') or (L='it142') then Result:='it-IT'
  else If L='nl' then Result:='nl-NL'
  else If (L='pt') or (L='po') then Result:='pt-PT'
  else If (L='br') or (L='br274') then Result:='pt-BR'
  else If L='dk' then Result:='da-DK'
  else If L='no' then Result:='nb-NO'
  else If (L='sv') or (L='se') then Result:='sv-SE'
  else If (L='fi') or (L='su') then Result:='fi-FI'
  else If (L='pl') or (L='pl214') then Result:='pl-PL'
  else If (L='cz') or (L='cz243') then Result:='cs-CZ'
  else If L='sk' then Result:='sk-SK'
  else If (L='hu') or (L='hu208') then Result:='hu-HU'
  else If L='hr' then Result:='hr-HR'
  else If L='si' then Result:='sl-SI'
  else If (L='ro') or (L='ro446') then Result:='ro-RO'
  else If (L='sr') or (L='sr450') then Result:='sr-Latn-YU'
  else If (L='ru') or (L='ru443') then Result:='ru-RU'
  else If (L='ua') or (L='ua465') then Result:='uk-UA'
  else If L='by' then Result:='be-BY'
  else If (L='bg') or (L='bg241') then Result:='bg-BG'
  else If (L='gk') or (L='gk220') or (L='gk459') then Result:='el-GR'
  else If (L='tr') or (L='tr440') then Result:='tr-TR'
  else If L='ee' then Result:='et-EE'
  else If (L='lt') or (L='lt210') or (L='lt211') or (L='lt221') or (L='lt456') then Result:='lt-LT'
  else If (L='lv') or (L='lv455') then Result:='lv-LV';
end;

Procedure GenerateEmulatorSection(const Game: TGame; const Dest: TStrings; const DOSBoxNr: Integer; const BuildForArchivePackage: Boolean);
Var S, T, CapturePath: String;
    Sens: Double;
    I: Integer;
    BuiltIn3dfx, IsToadForce: Boolean;
begin
  Dest.Add('[emulator]');
  Dest.Add('version_check=never');
  Dest.Add('mouse_menu_hold=false');
  S:=Trim(Game.VideoCard);
  If S<>'' then Dest.Add('machine='+S);
  S:=Trim(Game.VideoComposite);
  If (S<>'') and not SameText(S,'default') then Dest.Add('composite='+S);
  S:=Trim(Game.CompositeEra);
  If S<>'' then Dest.Add('composite_era='+S);
  S:=Trim(Game.Monochrome);
  If S<>'' then Dest.Add('monochrome='+S);
  S:=Trim(Game.MonitorEffects);
  If S<>'' then Dest.Add('monitor_effects='+S);
  S:=Trim(Game.CrtCurvature);
  If S<>'' then Dest.Add('crt_curvature='+S);
  S:=Trim(Game.CrtGlow);
  If S<>'' then Dest.Add('crt_glow='+S);
  If Game.RecordShader then Dest.Add('record_shader=true');
  S:=Trim(Game.Core);
  If S<>'' then Dest.Add('core='+S);
  S:=Trim(Game.CPUType);
  If (S<>'') and not SameText(S,'auto') then Dest.Add('cpu='+S);
  S:=Trim(Game.FPU);
  If (S<>'') and not SameText(S,'default') then Dest.Add('fpu='+ExtLowerCase(S));
  S:=Trim(Game.BIOSPost);
  If S<>'' then Dest.Add('post='+ExtLowerCase(S));
  S:=Trim(Game.Cycles);
  If Copy(ExtLowerCase(S),1,4)='max ' then S:='max';
  If S<>'' then Dest.Add('cycles='+S);
  If SameText(S,'auto') then begin
    S:=Trim(Game.AutoFPS);
    If S<>'' then Dest.Add('auto_fps='+ExtLowerCase(S));
  end;
  Dest.Add('memsize='+IntToStr(Game.Memory));
  Dest.Add('ems='+BoolToStr(Game.EMS));
  Dest.Add('umb='+BoolToStr(Game.UMB));
  Dest.Add('dpmi='+BoolToStr(Game.DPMI));
  If Game.LoadFix then Dest.Add('dos_high=false');
  S:=Trim(Game.ReportedDOSVersion);
  If (S<>'') and not SameText(S,'default') and not SameText(S,'auto') then
    Dest.Add('dos_version='+S);
  Dest.Add('ansi_sys='+BoolToStr(Game.AnsiSys));

  T:=Trim(Game.KeyboardLayout);
  If (T='') or SameText(T,'default') then begin
    If (DOSBoxNr>=0) and (DOSBoxNr<PrgSetup.DOSBoxSettingsCount) then
      T:=Trim(PrgSetup.DOSBoxSettings[DOSBoxNr].KeyboardLayout);
  end;
  If Pos('(',T)>0 then begin
    S:=Copy(T,Pos('(',T)+1,MaxInt);
    If Pos(')',S)>0 then begin
      S:=Trim(Copy(S,1,Pos(')',S)-1));
      If S<>'' then T:=S;
    end;
  end;
  If (T<>'') and not SameText(T,'default') and not SameText(T,'none') then
    Dest.Add('keyboard_layout='+ExtLowerCase(T));

  If Game.Win32 then begin
    Dest.Add('builtin_windows=true');
    S:=Trim(Game.Win32Version);
    If S<>'' then Dest.Add('windows_version='+ExtLowerCase(S));
    S:=Trim(Game.Win32Depth);
    If S<>'' then Dest.Add('windows_color_depth='+ExtLowerCase(S));
    S:=Trim(Game.Win32Desktop);
    If S<>'' then Dest.Add('windows_resolution='+ExtLowerCase(S));
    S:=Trim(Game.Win32Shims);
    If S<>'' then Dest.Add('windows_shims='+ExtLowerCase(S));
    S:=Trim(Game.Win32DLLs);
    If S<>'' then begin
      S:=MakeAbsPath(S,PrgSetup.BaseDir);
      If BuildForArchivePackage then S:=MakeRelPath(S,PrgDataDir);
      Dest.Add('windows_dll_folder='+S);
      S:=Trim(Game.Win32DLLsReplace);
      If S<>'' then Dest.Add('windows_replaced_dlls='+S);
    end;
    S:=Trim(Game.Win32Fonts);
    If SameText(S,'custom') then begin
      S:=Trim(Game.Win32FontsDir);
      If S<>'' then begin
        S:=MakeAbsPath(S,PrgSetup.BaseDir);
        If BuildForArchivePackage then S:=MakeRelPath(S,PrgDataDir);
        Dest.Add('windows_fonts='+S);
      end;
    end else If S<>'' then
      Dest.Add('windows_fonts='+ExtLowerCase(S));
    S:=RustDosWin32LocaleFromKeyboardLayout(T);
    If S<>'' then Dest.Add('windows_locale='+S);
    S:=Trim(Game.Win32Indeo3Dither);
    If S<>'' then Dest.Add('windows_indeo3_dither='+ExtLowerCase(S));
  end else
    Dest.Add('builtin_windows=false');

  Dest.Add('fullscreen='+BoolToStr(Game.StartFullscreen));
  S:=Trim(Game.WindowResolution);
  If TryStrToInt(S,I) and (I>=1) and (I<=16) then
    Dest.Add('scale='+IntToStr(I));
  If Game.AspectCorrection then
    Dest.Add('aspect=4:3')
  else
    Dest.Add('aspect=none');
  S:=Trim(Game.Scale);
  If (S<>'') and not SameText(S,'none') then Dest.Add('filter='+ExtLowerCase(S));
  S:=Trim(Game.Upscaler);
  If (S<>'') and not SameText(S,'none') then Dest.Add('upscaler='+ExtLowerCase(S));
  S:=Trim(Game.PixelShader);
  If (S<>'') and not SameText(S,'none') then Dest.Add('shader='+ExtLowerCase(S));
  S:=Trim(Game.PresentationMode);
  If SameText(S,'vrr') then
    Dest.Add('vrr=true')
  else if SameText(S,'default') then
    Dest.Add('vrr=false');
  S:=Trim(Game.DosRefreshRate);
  If SameText(S,'auto') or SameText(S,'off') or (TryStrToInt(S,I) and (I>=10) and (I<=240)) then
    Dest.Add('fps_cap='+ExtLowerCase(S));

  Dest.Add('mouse_autocapture='+BoolToStr(Game.AutoLockMouse));
  Sens:=Game.MouseSensitivity/100.0;
  If Sens<0.1 then Sens:=0.1 else If Sens>10.0 then Sens:=10.0;
  Dest.Add('mouse_sensitivity='+StringReplace(FloatToStrF(Sens,ffGeneral,4,2),FormatSettings.DecimalSeparator,'.',[rfReplaceAll]));

  T:=Trim(Game.VideoCard);
  BuiltIn3dfx:=SameText(T,'svga_voodoo3') or SameText(T,'svga_banshee');
  IsToadForce:=SameText(T,'svga_toadforce');

  If Game.isGlideEnabled and not BuiltIn3dfx then begin
    Dest.Add('voodoo=true');
    S:=Trim(Game.GlideVoodooModel);
    If (S<>'') and (S<>'-1') then Dest.Add('voodoo_model='+ExtLowerCase(S));
    S:=Trim(Game.GlideVoodooMem);
    If (S<>'') and (S<>'-1') then Dest.Add('voodoo_memory='+S);
    S:=Trim(Game.GlideVoodooGamma);
    If (S<>'') and (S<>'-1') then Dest.Add('voodoo_gamma='+ExtLowerCase(S));
  end else
    Dest.Add('voodoo=false');

  If IsToadForce then begin
    S:=Trim(Game.ToadForceRenderer);
    If S<>'' then Dest.Add('renderer='+ExtLowerCase(S));
  end else If Game.isGlideEnabled or BuiltIn3dfx then begin
    S:=Trim(Game.GlideVoodooCard);
    If (S<>'') and (S<>'-1') and not SameText(S,'false') then Dest.Add('renderer='+ExtLowerCase(S));
  end;

  If Game.isGlideEnabled or BuiltIn3dfx then begin
    S:=Trim(ExtLowerCase(Game.GlideBilinear));
    If (S='false') or (S='0') or (S='off') then
      Dest.Add('voodoo_texture_sampling=unfiltered')
    else if (S='true') or (S='1') or (S='on') then
      Dest.Add('voodoo_texture_sampling=default');
    S:=Trim(Game.GlideVoodooScale);
    If (S<>'') and (S<>'-1') then Dest.Add('voodoo_scale='+S);
    S:=Trim(Game.GlideVoodooMSAA);
    If (S<>'') and (S<>'-1') then Dest.Add('voodoo_msaa='+ExtLowerCase(S));
    S:=Trim(Game.GlideVoodooAnisotropy);
    If (S<>'') and (S<>'-1') then Dest.Add('voodoo_anisotropy='+ExtLowerCase(S));
    S:=Trim(Game.GlideVoodooDither);
    If (S<>'') and (S<>'-1') then Dest.Add('voodoo_dither='+ExtLowerCase(S));
    S:=Trim(Game.GlideVoodooScaleShader);
    If (S<>'') and (S<>'-1') then Dest.Add('voodoo_scale_shader='+ExtLowerCase(S));
    S:=Trim(Game.GlideVoodooReadback);
    If (S<>'') and (S<>'-1') then Dest.Add('voodoo_readback='+ExtLowerCase(S));
  end;

  If Game.PowerVREnabled then begin
    S:=Trim(Game.PowerVRModel);
    If S<>'' then Dest.Add('powervr='+ExtLowerCase(S));
    S:=Trim(Game.PowerVRFilter);
    If S<>'' then Dest.Add('powervr_filter='+ExtLowerCase(S));
  end else
    Dest.Add('powervr=off');

  S:=Trim(Game.VeriteRisc);
  If S<>'' then Dest.Add('verite_risc='+ExtLowerCase(S));
  S:=Trim(Game.VeriteMhz);
  If S<>'' then Dest.Add('verite_mhz='+S);
  S:=Trim(Game.VeriteRom);
  If S<>'' then Dest.Add('verite_rom='+MakeAbsPath(S,PrgSetup.BaseDir));

  S:=Trim(Game.ToadForceMemory);
  If S<>'' then Dest.Add('toadforce_memory='+S);
  S:=Trim(Game.ToadForceGamma);
  If S<>'' then Dest.Add('toadforce_gamma='+ExtLowerCase(S));
  S:=Trim(Game.ToadForceIdentity);
  If S<>'' then Dest.Add('toadforce_identity='+ExtLowerCase(S));

  S:=Trim(Game.HardDiskSpeed);
  If S<>'' then Dest.Add('hard_disk_speed='+ExtLowerCase(S));
  S:=Trim(Game.FloppyDiskSpeed);
  If S<>'' then Dest.Add('floppy_disk_speed='+ExtLowerCase(S));
  S:=Trim(Game.CDSpeed);
  If S<>'' then Dest.Add('cd_speed='+ExtLowerCase(S));

  S:=Trim(Game.GameFixes);
  If SameText(S,'None') then
    Dest.Add('game_fixes=false')
  else If SameText(S,'All') then
    Dest.Add('game_fixes=true')
  else If SameText(S,'Select On') then begin
    T:=Trim(Game.GameFixesOff);
    If T<>'' then Dest.Add('game_fixes='+T)
    else Dest.Add('game_fixes=none');
  end else If SameText(S,'Select Off') then begin
    Dest.Add('game_fixes=true');
    T:=Trim(Game.GameFixesOff);
    If T<>'' then Dest.Add('game_fixes_off='+T);
  end;

  Dest.Add('rewind='+BoolToStr(Game.Rewind));
  If Game.Rewind and (Trim(Game.RewindMemory)<>'') then
    Dest.Add('rewind_memory='+Trim(Game.RewindMemory));
  If Game.Rewind and (Trim(Game.RewindInterval)<>'') then
    Dest.Add('rewind_interval='+Trim(Game.RewindInterval));

  CapturePath:=UnmapDrive(MakeAbsPath(Game.CaptureFolder,PrgSetup.BaseDir),ptScreenshot);
  If BuildForArchivePackage then CapturePath:=MakeRelPath(CapturePath,PrgDataDir);
  If Trim(CapturePath)<>'' then Dest.Add('capture_dir='+CapturePath);
end;

Procedure GenerateSoundSection(const Game: TGame; const Dest: TStrings);
Var S, MidiDev, MidiPort: String;
begin
  Dest.Add('');
  Dest.Add('[sound]');
  S:=Trim(Game.SBType);
  If S<>'' then Dest.Add('sbtype='+S);
  S:=Trim(Game.SBBase);
  If S<>'' then Dest.Add('sbbase='+S);
  Dest.Add('irq='+IntToStr(Game.SBIRQ));
  Dest.Add('dma='+IntToStr(Game.SBDMA));
  Dest.Add('hdma='+IntToStr(Game.SBHDMA));
  S:=Trim(Game.SBOplMode);
  If SameText(S,'opl3gold') then begin
    Dest.Add('adlibgold=true');
    Dest.Add('adlibgoldsurround='+BoolToStr(Game.SBAdlibGoldSurround));
  end else If S<>'' then
    Dest.Add('opl='+S);
  Dest.Add('cms='+BoolToStr(Game.SBCMS));
  If SameText(Trim(Game.SBType),'awe32') then begin
    S:=Trim(Game.AWE32MemorySize);
    If S<>'' then Dest.Add('awe32ram='+S);
    S:=Trim(Game.AWE32RomFile);
    If S<>'' then Dest.Add('awe32rom='+MakeAbsPath(S,PrgSetup.BaseDir));
  end;

  Dest.Add('gus='+BoolToStr(Game.GUS));
  If Game.GUS then begin
    S:=Trim(Game.GUSBase);
    If S<>'' then Dest.Add('gusbase='+S);
    Dest.Add('gusirq='+IntToStr(Game.GUSIRQ));
    Dest.Add('gusdma='+IntToStr(Game.GUSDMA));
    S:=Trim(Game.GUSUltraDir);
    If S<>'' then Dest.Add('ultradir='+S);
    S:=Trim(Game.GUSDrive);
    If SameText(S,'off') then Dest.Add('gusdrive=none')
    else If S<>'' then Dest.Add('gusdrive='+ExtLowerCase(S));
  end;

  MidiDev:=Trim(ExtLowerCase(Game.MIDIDevice));
  If SameText(Trim(Game.MIDIType),'none') or (MidiDev='none') then
    Dest.Add('midisynth=none')
  else If MidiDev='mt32' then begin
    Dest.Add('midisynth=mt32');
    S:=Trim(Game.MIDIMT32Model);
    If S<>'' then Dest.Add('mt32model='+S);
    S:=Trim(Game.MIDIMT32RomDir);
    If S<>'' then Dest.Add('mt32roms='+MakeAbsPath(S,PrgSetup.BaseDir));
  end else If (MidiDev='soundcanvas') or (MidiDev='sc55') then begin
    Dest.Add('midisynth=sc55');
    S:=Trim(Game.SoundCanvasModel);
    If S<>'' then Dest.Add('sc55model='+S);
    S:=Trim(Game.SoundCanvasRomDir);
    If S<>'' then Dest.Add('sc55roms='+MakeAbsPath(S,PrgSetup.BaseDir));
  end else If (MidiDev='soundfont') or (MidiDev='fluidsynth') then begin
    Dest.Add('midisynth=soundfont');
    S:=Trim(Game.FluidSoundFont);
    If S<>'' then Dest.Add('soundfont='+MakeAbsPath(S,PrgSetup.BaseDir));
  end else If MidiDev='gus' then
    Dest.Add('midisynth=gus')
  else begin
    MidiPort:=Trim(MakeDOSBoxMIDIString(Game.MIDIConfig));
    If MidiPort<>'' then begin
      Dest.Add('midisynth=host');
      Dest.Add('midiport='+MidiPort);
    end else
      Dest.Add('midisynth=auto');
  end;

  S:=Trim(Game.SpeakerTandy);
  If S<>'' then Dest.Add('tandy='+ExtLowerCase(S));
  Dest.Add('pit2_gate_at_start='+BoolToStr(Game.Pit2GateAtStart));
  S:=Trim(Game.SpeakerLptDac);
  If S<>'' then
    Dest.Add('lpt_dac='+ExtLowerCase(S))
  else
    Dest.Add('lpt_dac=none');

  S:=Trim(Game.HardDiskNoise);
  If S<>'' then Dest.Add('hard_disk_noise='+ExtLowerCase(S));
  S:=Trim(Game.FloppyDiskNoise);
  If S<>'' then Dest.Add('floppy_disk_noise='+ExtLowerCase(S));
end;

Procedure GenerateMixerSection(const Game: TGame; const Dest: TStrings);
Var S: String;
    V: Integer;
begin
  Dest.Add('');
  Dest.Add('[mixer]');
  If Game.MixerNosound then Dest.Add('audio_output=null');
  Dest.Add('blocksize='+IntToStr(Game.MixerBlocksize));
  Dest.Add('prebuffer='+IntToStr(Game.MixerPrebuffer));
  Dest.Add('master='+IntToStr((Game.MixerVolumeMasterLeft+Game.MixerVolumeMasterRight) div 2));
  Dest.Add('sb='+IntToStr((Game.MixerVolumeSBLeft+Game.MixerVolumeSBRight) div 2));
  Dest.Add('fm='+IntToStr((Game.MixerVolumeFMLeft+Game.MixerVolumeFMRight) div 2));
  Dest.Add('gus='+IntToStr((Game.MixerVolumeGUSLeft+Game.MixerVolumeGUSRight) div 2));
  Dest.Add('cdaudio='+IntToStr((Game.MixerVolumeCDLeft+Game.MixerVolumeCDRight) div 2));
  Dest.Add('lptdac='+IntToStr((Game.MixerVolumeDisneyLeft+Game.MixerVolumeDisneyRight) div 2));
  If Game.SpeakerPC then
    Dest.Add('speaker='+IntToStr((Game.MixerVolumeSpeakerLeft+Game.MixerVolumeSpeakerRight) div 2))
  else
    Dest.Add('speaker=0');
  If Game.GetValidMidiGain(V) then begin
    If V>200 then V:=200;
    Dest.Add('midi='+IntToStr(V));
  end;
  S:=Trim(Game.SpeakerPCFilter);
  If S<>'' then Dest.Add('speaker_filter='+ExtLowerCase(S));
  S:=Trim(Game.SBFilter);
  If S<>'' then Dest.Add('sb_filter='+ExtLowerCase(S));
  If Game.MixerDCBiasCorrection then
    Dest.Add('sb_coupling=on')
  else
    Dest.Add('sb_coupling=off');
  S:=Trim(Game.MixerReverb);
  If S<>'' then Dest.Add('reverb='+ExtLowerCase(S));
  If (S<>'') and (Trim(Game.MixerReverbMix)<>'') then Dest.Add('reverb_mix='+Trim(Game.MixerReverbMix));
  S:=Trim(Game.MixerChorus);
  If S<>'' then Dest.Add('chorus='+ExtLowerCase(S));
  If (S<>'') and (Trim(Game.MixerChorusMix)<>'') then Dest.Add('chorus_mix='+Trim(Game.MixerChorusMix));
end;

Procedure GenerateJoystickSection(const Game: TGame; const Dest: TStrings);
Var S: String;
begin
  Dest.Add('');
  Dest.Add('[joystick]');
  S:=Trim(Game.JoystickType);
  If S<>'' then Dest.Add('joysticktype='+ExtLowerCase(S));
  S:=Trim(Game.JoystickDeadzone);
  If S<>'' then Dest.Add('deadzone='+S);
end;

Procedure GenerateNetworkSection(const Game: TGame; const Dest: TStrings);
Var S: String;
begin
  Dest.Add('');
  Dest.Add('[network]');
  Dest.Add('ipx='+BoolToStr(Game.IPX));
  If PrgSetup.AllowNe2000 then begin
    Dest.Add('ne2000='+BoolToStr(Game.NE2000));
    If Game.NE2000 then begin
      S:=Trim(Game.NE2000Base);
      If S<>'' then Dest.Add('nicbase='+S);
      Dest.Add('nicirq='+IntToStr(Game.NE2000IRQ));
      S:=Trim(Game.NE2000MACAddress);
      If S<>'' then Dest.Add('macaddr='+S);
    end;
  end;
end;

Procedure GenerateSerialSection(const Game: TGame; const Dest: TStrings);
Var ModemListen, S: String;

  Procedure EmitPort(const PortNum: Integer; const RawVal: String);
  Var S, Tok, Dev, Key, Val: String;
      P, ColonPos, N: Integer;
  begin
    S:=Trim(ExtLowerCase(RawVal));
    If S='' then exit;
    P:=Pos(' ',S);
    If P>0 then begin
      Tok:=Copy(S,1,P-1);
      S:=Trim(Copy(S,P+1,MaxInt));
    end else begin
      Tok:=S;
      S:='';
    end;
    If (Tok='disabled') or (Tok='off') or (Tok='directserial') then Dev:='off'
    else If (Tok='dummy') or (Tok='empty') then Dev:='empty'
    else If Tok='modem' then Dev:='modem'
    else If Tok='nullmodem' then Dev:='nullmodem'
    else If Tok='mouse' then Dev:='mouse'
    else exit;

    Dest.Add('serial'+IntToStr(PortNum)+'='+Dev);
    If Dev='off' then exit;

    While S<>'' do begin
      P:=Pos(' ',S);
      If P>0 then begin
        Tok:=Copy(S,1,P-1);
        S:=Trim(Copy(S,P+1,MaxInt));
      end else begin
        Tok:=S;
        S:='';
      end;
      ColonPos:=Pos(':',Tok);
      If ColonPos>0 then begin
        Key:=Copy(Tok,1,ColonPos-1);
        Val:=Copy(Tok,ColonPos+1,MaxInt);
        If (Key='irq') and TryStrToInt(Val,N) then begin
          Case N of
            3,4,5,7,9,10,11,12,15: Dest.Add('serial'+IntToStr(PortNum)+'irq='+IntToStr(N));
          end;
        end else If (Dev='modem') and (Key='listenport') and (ModemListen='') and TryStrToInt(Val,N) and (N>=1) and (N<=65535) then
          ModemListen:=IntToStr(N);
      end;
    end;
  end;

begin
  Dest.Add('');
  Dest.Add('[serial]');
  ModemListen:='';
  EmitPort(1,Game.Serial1);
  EmitPort(2,Game.Serial2);
  EmitPort(3,Game.Serial3);
  EmitPort(4,Game.Serial4);
  If ModemListen<>'' then Dest.Add('modemlisten='+ModemListen);
  S:=Trim(Game.MouseDriverModel);
  If SameText(S,'2button') then Dest.Add('mousetype=microsoft')
  else If SameText(S,'3button') or SameText(S,'wheel') then Dest.Add('mousetype=logitech');
  S:=Trim(Game.SerialUART);
  If S<>'' then Dest.Add('uart='+ExtLowerCase(S));
  If Game.SerialModemTelnet then Dest.Add('modemtelnet=on') else Dest.Add('modemtelnet=off');
end;

Procedure GeneratePrinterSection(const Game: TGame; const Dest: TStrings; const BuildForArchivePackage: Boolean);
Var S, T, WStr, HStr: String;
begin
  Dest.Add('');
  Dest.Add('[printer]');
  If PrgSetup.AllowPrinterSettings and Game.EnablePrinterEmulation then begin
    S:=Trim(ExtLowerCase(Game.PrinterOutputFormat));
    If (S<>'pdf') and (S<>'png') and (S<>'printer') and (S<>'file') then S:='pdf';
    Dest.Add('output='+S);
    Dest.Add('dpi='+IntToStr(Game.PrinterResolution));
    If (Game.PaperWidth=85) and (Game.PaperHeight=110) then
      Dest.Add('paper=letter')
    else If (Game.PaperWidth=83) and (Game.PaperHeight=117) then
      Dest.Add('paper=a4')
    else If (Game.PaperWidth=85) and (Game.PaperHeight=140) then
      Dest.Add('paper=legal')
    else If (Game.PaperWidth>0) and (Game.PaperHeight>0) then begin
      WStr:=StringReplace(FloatToStrF(Game.PaperWidth/10.0,ffGeneral,4,2),FormatSettings.DecimalSeparator,'.',[rfReplaceAll]);
      HStr:=StringReplace(FloatToStrF(Game.PaperHeight/10.0,ffGeneral,4,2),FormatSettings.DecimalSeparator,'.',[rfReplaceAll]);
      Dest.Add('paper='+WStr+'x'+HStr);
    end;
    Dest.Add('multipage='+BoolToStr(Game.PrinterMultiPage));
    T:=UnmapDrive(MakeAbsPath(Game.CaptureFolder,PrgSetup.BaseDir),ptScreenshot);
    If BuildForArchivePackage then T:=MakeRelPath(T,PrgDataDir);
    If Trim(T)<>'' then Dest.Add('docpath='+T);
    If S='printer' then begin
      T:=Trim(Game.PrinterDevice);
      If T<>'' then Dest.Add('device='+T);
    end;
    If S<>'file' then begin
      T:=Trim(Game.PrinterFontPath);
      If T<>'' then begin
        T:=MakeAbsPath(T,PrgSetup.BaseDir);
        If BuildForArchivePackage then T:=MakeRelPath(T,PrgDataDir);
        Dest.Add('fontpath='+T);
      end;
    end;
  end else
    Dest.Add('output=none');
end;

Procedure GenerateRustDosConf(const Game: TGame; const Dest: TStrings; const DOSBoxNr: Integer; const BuildForArchivePackage: Boolean);
begin
  GenerateEmulatorSection(Game,Dest,DOSBoxNr,BuildForArchivePackage);
  GenerateSoundSection(Game,Dest);
  GenerateMixerSection(Game,Dest);
  GenerateJoystickSection(Game,Dest);
  GenerateNetworkSection(Game,Dest);
  GenerateSerialSection(Game,Dest);
  GeneratePrinterSection(Game,Dest,BuildForArchivePackage);
end;

Function RustDosCrossfeedAutoexecLine(const Crossfeed: String): String;
Var S: String;
begin
  Result:='';
  S:=Trim(ExtLowerCase(Crossfeed));
  If S='light' then Result:='mixer X15 /NOSHOW'
  else If S='normal' then Result:='mixer X40 /NOSHOW'
  else If S='strong' then Result:='mixer X65 /NOSHOW';
end;

Function RustDosSwapStereoAutoexecLine(const Game: TGame): String;
Var SB, S: String;
begin
  Result:='';
  If not Game.MixerSwapStereo then exit;
  SB:=Trim(ExtLowerCase(Game.SBType));
  S:='';
  If (SB<>'none') and (SB<>'gb') then S:=S+' SB REVERSE';
  S:=S+' OPL REVERSE';
  If SB='awe32' then S:=S+' AWE32 REVERSE';
  If (SB='gb') or (Game.SBCMS and (SB='sb2')) then S:=S+' CMS REVERSE';
  If Game.GUS then S:=S+' GUS REVERSE';
  S:=S+' MIDI REVERSE CDAUDIO REVERSE';
  Result:='mixer'+S+' /NOSHOW';
end;

end.
