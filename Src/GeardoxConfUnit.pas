unit GeardoxConfUnit;
interface

uses Classes, GameDBUnit;

Procedure GenerateGeardoxConf(const Game: TGame; const Dest: TStrings; const DOSBoxNr: Integer; const BuildForArchivePackage: Boolean);
Procedure MergeGeardoxCustomSettings(const Dest: TStrings; const Custom: String);

implementation

uses SysUtils, Math, PrgSetupUnit, CommonHelpers, CommonTools;

Function OnOff(const B: Boolean): String;
begin
  If B then Result:='on' else Result:='off';
end;

Function AvgVol(const L, R: Integer): String;
begin
  Result:=IntToStr((L+R) div 2);
end;

Function HostPath(const P: String; const BuildForArchivePackage: Boolean): String;
begin
  Result:=Trim(P);
  If Result='' then exit;
  Result:=UnmapDrive(MakeAbsPath(Result,PrgSetup.BaseDir),ptMount);
  If BuildForArchivePackage then Result:=MakeRelPath(Result,PrgDataDir);
end;

Function JoinComma(const St: TStrings): String;
Var I: Integer;
    S: String;
begin
  Result:='';
  For I:=0 to St.Count-1 do begin
    S:=Trim(St[I]);
    If S='' then continue;
    If Result<>'' then Result:=Result+',';
    Result:=Result+S;
  end;
end;

Procedure AddKV(const Dest: TStrings; const Key, Value: String);
Var S: String;
begin
  S:=Trim(Value);
  If S<>'' then Dest.Add(Key+'='+S);
end;

Function ExtractKeyboardLayout(const Game: TGame; const DOSBoxNr: Integer): String;
Var T, S: String;
begin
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
  Result:=T;
  If SameText(Result,'default') or SameText(Result,'none') then Result:='';
end;

Function FirstToken(const Raw: String): String;
Var S: String;
    P: Integer;
begin
  S:=Trim(Raw);
  P:=Pos(' ',S);
  If P>0 then S:=Copy(S,1,P-1);
  Result:=S;
end;

Function GeardoxComValue(const Raw: String): String;
Var S: String;
begin
  S:=ExtUpperCase(FirstToken(Raw));
  If (S='NULLMODEM') or (S='NULL_MODEM') then Result:='null_modem'
  else If S='MODEM' then Result:='modem'
  else If (S='DISABLED') or (S='NONE') then Result:='none'
  else Result:='';
end;

Function GeardoxScaleValue(const Game: TGame): String;
Var S: String;
    V: Integer;
begin
  Result:='';
  S:=ExtLowerCase(Trim(Game.Scale));
  If (S='auto') or (S='height') or (S='stretch') then
    Result:=S
  else If S='window' then begin
    If TryStrToInt(Trim(Game.WindowResolution),V) and (V>=1) and (V<=20) then
      Result:=IntToStr(V);
  end;
end;

Function GeardoxShaderValue(const Raw: String): String;
Var S: String;
begin
  Result:='';
  S:=Trim(Raw);
  If SameText(S,'off') then
    Result:='off'
  else If SameText(ExtractFileExt(S),'.gshader') then
    Result:=S;
end;

Function GeardoxMouseSensitivity(const Sens: Integer): String;
Var V: Integer;
begin
  Result:='';
  If (Sens<=0) or (Sens=100) then exit;
  V:=Round(7.0+4.0*Log2(Sens/100.0));
  If V<1 then V:=1
  else If V>15 then V:=15;
  Result:=IntToStr(V);
end;

Function IsMountCmdLine(const Line: String): Boolean;
Var U: String;
begin
  U:=Trim(ExtUpperCase(Line));
  Result:=(Copy(U,1,6)='MOUNT ') or (Copy(U,1,9)='IMGMOUNT ') or
          (U='MOUNT') or (U='IMGMOUNT');
end;

Function ToRunPath(const HostExe, Source: String): String;
Var AbsExe, AbsSrc, Rest: String;
begin
  Result:=Trim(HostExe);
  If Result='' then exit;
  AbsExe:=MakeAbsPath(Result,PrgSetup.BaseDir);
  AbsSrc:=IncludeTrailingPathDelimiter(Source);
  If (AbsSrc<>'') and (AbsSrc<>'\') and
     (Copy(ExtUpperCase(AbsExe),1,Length(ExtUpperCase(AbsSrc)))=ExtUpperCase(AbsSrc)) then begin
    Rest:=Copy(AbsExe,Length(AbsSrc)+1,MaxInt);
    Result:=StringReplace(Rest,'/','\',[rfReplaceAll]);
    While (Result<>'') and ((Result[1]='\') or (Result[1]='/')) do Delete(Result,1,1);
    exit;
  end;
  If (Length(Result)>=3) and (UpCase(Result[1])='C') and (Result[2]=':') and
     ((Result[3]='\') or (Result[3]='/')) then begin
    Result:=StringReplace(Copy(Result,4,MaxInt),'/','\',[rfReplaceAll]);
    exit;
  end;
  Result:=StringReplace(Result,'/','\',[rfReplaceAll]);
end;

Function DosMemoryMode(const Game: TGame): String;
begin
  If Game.EMS then Result:='ems'
  else If Game.UMB then Result:='umb'
  else If Game.XMS then Result:='xms'
  else Result:='none';
end;

Procedure SplitMountPaths(const Raw: String; const Dest: TStrings);
Var S: String;
    I: Integer;
begin
  S:=Trim(Raw);
  I:=Pos('$',S);
  While I>0 do begin
    Dest.Add(Trim(Copy(S,1,I-1)));
    S:=Trim(Copy(S,I+1,MaxInt));
    I:=Pos('$',S);
  end;
  If S<>'' then Dest.Add(S);
end;

Function SkipSpecialCdPath(const P: String): Boolean;
Var U: String;
begin
  U:=Trim(ExtUpperCase(P));
  Result:=(U='ASK') or (Copy(U,1,7)='NUMBER:') or (Copy(U,1,6)='LABEL:') or
          (Copy(U,1,5)='FILE:') or (Copy(U,1,7)='FOLDER:');
end;

Procedure GenerateGeardoxConf(const Game: TGame; const Dest: TStrings; const DOSBoxNr: Integer; const BuildForArchivePackage: Boolean);
Var S, T, Source, Letter, MType, MidiDev, MidiPort, Layout, Boot: String;
    I, J, V: Integer;
    St, Paths, FloppyA, FloppyB, Cdroms: TStringList;
    CdLabel: String;
    Hdd1, Hdd2, FreeMb: String;
    WroteEnv, WroteAuto, SourceIsImage: Boolean;
begin
  Source:='';
  SourceIsImage:=False;
  CdLabel:='';
  Hdd1:='';
  Hdd2:='';
  FreeMb:='';
  FloppyA:=TStringList.Create;
  FloppyB:=TStringList.Create;
  Cdroms:=TStringList.Create;
  try
    For I:=0 to Game.NrOfMounts-1 do begin
      St:=ValueToList(Game.Mount[I]);
      try
        If St.Count<3 then continue;
        If St.Count=3 then St.Add('false');
        If St.Count=4 then St.Add('');
        If St.Count=5 then St.Add('');
        MType:=Trim(ExtUpperCase(St[1]));
        Letter:=Trim(ExtUpperCase(St[2]));
        Paths:=TStringList.Create;
        try
          SplitMountPaths(St[0],Paths);
          If (MType='DRIVE') or (MType='ZIP') or (MType='PHYSFS') then begin
            If Letter='C' then begin
              If Paths.Count>=1 then begin
                If SourceIsImage and (Source<>'') then begin
                  If Hdd1='' then Hdd1:=Source
                  else If Hdd2='' then Hdd2:=Source;
                end;
                Source:=HostPath(Paths[0],BuildForArchivePackage);
                SourceIsImage:=False;
              end;
              If Trim(St[5])<>'' then FreeMb:=Trim(St[5]);
            end;
          end else If (MType='FLOPPY') or (MType='FLOPPYIMAGE') then begin
            For J:=0 to Paths.Count-1 do
              If Trim(Paths[J])<>'' then begin
                T:=HostPath(Paths[J],BuildForArchivePackage);
                If (Letter='A') or (Letter='0') then FloppyA.Add(T)
                else If (Letter='B') or (Letter='1') then FloppyB.Add(T)
                else If FloppyA.Count=0 then FloppyA.Add(T)
                else FloppyB.Add(T);
              end;
          end else If (MType='CDROM') or (MType='CDROMIMAGE') then begin
            For J:=0 to Paths.Count-1 do
              If (Trim(Paths[J])<>'') and (not SkipSpecialCdPath(Paths[J])) then
                Cdroms.Add(HostPath(Paths[J],BuildForArchivePackage));
            If Trim(St[4])<>'' then CdLabel:=Trim(St[4]);
          end else If MType='IMAGE' then begin
            T:=HostPath(St[0],BuildForArchivePackage);
            If ((Letter='C') or (Letter='2')) and (Source='') then begin
              Source:=T;
              SourceIsImage:=True;
            end else If Hdd1='' then Hdd1:=T
            else If Hdd2='' then Hdd2:=T;
          end;
        finally
          Paths.Free;
        end;
      finally
        St.Free;
      end;
    end;

    If Source='' then begin
      S:=Trim(Game.GameExe);
      If S<>'' then Source:=HostPath(ExtractFilePath(S),BuildForArchivePackage);
    end;

    Dest.Add('[geardox]');
    Dest.Add('version=1');

    Dest.Add('');
    Dest.Add('[game]');
    AddKV(Dest,'name',Game.Name);
    AddKV(Dest,'source',Source);
    If not SourceIsImage then Dest.Add('folder=C:\');
    AddKV(Dest,'free_mb',FreeMb);
    S:=Trim(Game.CaptureFolder);
    If S<>'' then begin
      S:=UnmapDrive(MakeAbsPath(S,PrgSetup.BaseDir),ptScreenshot);
      If BuildForArchivePackage then S:=MakeRelPath(S,PrgDataDir);
      AddKV(Dest,'screenshots_dir',S);
      AddKV(Dest,'video_recording_dir',S);
    end;
    S:=Game.ResolveDataDir;
    If (S<>'') and DirectoryExists(S) then begin
      S:=UnmapDrive(IncludeTrailingPathDelimiter(S)+'.geardox',ptMount);
      If BuildForArchivePackage then S:=MakeRelPath(S,PrgDataDir);
      AddKV(Dest,'save_states_dir',S);
    end;

    Dest.Add('');
    Dest.Add('[machine]');
    S:=Trim(Game.CPUType);
    If (S<>'') and not SameText(S,'auto') then Dest.Add('model='+S);
    S:=Trim(Game.Cycles);
    If (S<>'') and not SameText(S,'auto') and not SameText(S,'max') and not SameText(FirstToken(S),'fixed') then
      Dest.Add('cpu_mhz='+S);
    Dest.Add('ram_mb='+IntToStr(Game.Memory));
    S:=Trim(Game.FPU);
    If (S<>'') and not SameText(S,'default') then Dest.Add('fpu='+S);
    S:=Trim(Game.VideoCard);
    If S<>'' then Dest.Add('video='+S);
    S:=Trim(Game.VideoComposite);
    If (S<>'') and not SameText(S,'default') then Dest.Add('cga_output='+S);
    If Game.isGlideEnabled then Dest.Add('voodoo=on') else Dest.Add('voodoo=off');
    AddKV(Dest,'cdrom_speed',Game.CDSpeed);
    S:=Trim(Game.HardDiskSpeed);
    If S='' then S:=Trim(Game.FloppyDiskSpeed);
    AddKV(Dest,'drive_timing',S);

    S:=GeardoxScaleValue(Game);
    T:=GeardoxShaderValue(Game.PixelShader);
    If (S<>'') or (T<>'') then begin
      Dest.Add('');
      Dest.Add('[video]');
      AddKV(Dest,'scale',S);
      AddKV(Dest,'shader',T);
    end;

    Dest.Add('');
    Dest.Add('[sound]');
    AddKV(Dest,'card',Game.SBType);
    Dest.Add('irq='+IntToStr(Game.SBIRQ));
    Dest.Add('dma='+IntToStr(Game.SBDMA));
    AddKV(Dest,'mpu',Game.MIDIType);
    Dest.Add('gus='+OnOff(Game.GUS));
    MidiDev:=Trim(Game.MIDIDevice);
    MidiPort:=Trim(Game.MIDIConfig);
    If SameText(MidiDev,'soundfont') then begin
      Dest.Add('midi=gm');
      If MidiPort='' then Dest.Add('midi_out=builtin');
    end else If (MidiDev<>'') and not SameText(MidiDev,'default') then
      Dest.Add('midi='+MidiDev);
    AddKV(Dest,'mt32_model',Game.MIDIMT32Model);
    If SameText(MidiDev,'mt32') then
      AddKV(Dest,'mt32_rom_dir',HostPath(Game.MIDIMT32RomDir,BuildForArchivePackage));
    If SameText(MidiDev,'soundfont') or SameText(MidiDev,'gm') then
      AddKV(Dest,'gm_soundfont_file',HostPath(Game.FluidSoundFont,BuildForArchivePackage));
    If Game.GetValidMidiGain(V) then begin
      If V>200 then V:=200;
      If SameText(MidiDev,'mt32') then
        Dest.Add('mt32_volume='+IntToStr(V))
      else If SameText(MidiDev,'soundfont') or SameText(MidiDev,'gm') then
        Dest.Add('gm_volume='+IntToStr(V));
    end;
    If MidiPort<>'' then begin
      Dest.Add('midi_out=external');
      Dest.Add('midi_port='+MidiPort);
    end;
    If Game.MixerNosound then Dest.Add('master_volume=0')
    else Dest.Add('master_volume='+AvgVol(Game.MixerVolumeMasterLeft,Game.MixerVolumeMasterRight));
    Dest.Add('pcm_volume='+AvgVol(Game.MixerVolumeSBLeft,Game.MixerVolumeSBRight));
    Dest.Add('fm_volume='+AvgVol(Game.MixerVolumeFMLeft,Game.MixerVolumeFMRight));
    Dest.Add('cdda_volume='+AvgVol(Game.MixerVolumeCDLeft,Game.MixerVolumeCDRight));
    Dest.Add('gus_volume='+AvgVol(Game.MixerVolumeGUSLeft,Game.MixerVolumeGUSRight));
    If Game.SpeakerPC then
      Dest.Add('buzzer_volume='+AvgVol(Game.MixerVolumeSpeakerLeft,Game.MixerVolumeSpeakerRight))
    else
      Dest.Add('buzzer_mute=on');

    Dest.Add('');
    Dest.Add('[network]');
    If Game.NE2000 then begin
      Dest.Add('card=ne2000');
      AddKV(Dest,'port',Game.NE2000Base);
      Dest.Add('irq='+IntToStr(Game.NE2000IRQ));
    end else
      Dest.Add('card=none');
    S:=GeardoxComValue(Game.Serial1);
    If S<>'' then Dest.Add('com1='+S);
    S:=GeardoxComValue(Game.Serial2);
    If S<>'' then Dest.Add('com2='+S);

    Dest.Add('');
    Dest.Add('[input]');
    AddKV(Dest,'mouse',Game.MouseDriverModel);
    AddKV(Dest,'mouse_sensitivity',GeardoxMouseSensitivity(Game.MouseSensitivity));
    AddKV(Dest,'joystick',Game.JoystickType);

    Dest.Add('');
    Dest.Add('[dos]');
    Dest.Add('memory='+DosMemoryMode(Game));
    S:=Trim(Game.ReportedDOSVersion);
    If (S<>'') and not SameText(S,'default') and not SameText(S,'auto') then
      Dest.Add('version='+S);
    Layout:=ExtractKeyboardLayout(Game,DOSBoxNr);
    AddKV(Dest,'keyboard',Layout);

    WroteEnv:=False;
    St:=StringToStringList(Game.Environment);
    try
      For I:=0 to St.Count-1 do begin
        S:=Trim(St[I]);
        If (S='') or (Pos('=',S)<2) then continue;
        T:=Trim(Copy(S,Pos('=',S)+1,MaxInt));
        If (Length(T)>=2) and (UpCase(T[1])='Z') and (T[2]=':') then continue;
        If not WroteEnv then begin
          Dest.Add('');
          Dest.Add('[env]');
          WroteEnv:=True;
        end;
        Dest.Add(S);
      end;
    finally
      St.Free;
    end;

    Boot:=Trim(Game.AutoexecBootImage);
    If (Boot<>'') and (Boot<>'2') and (Boot<>'3') then begin
      Paths:=TStringList.Create;
      try
        SplitMountPaths(Boot,Paths);
        For I:=0 to Paths.Count-1 do
          If Trim(Paths[I])<>'' then begin
            T:=HostPath(Paths[I],BuildForArchivePackage);
            If FloppyA.IndexOf(T)<0 then FloppyA.Add(T);
          end;
      finally
        Paths.Free;
      end;
    end;

    If (FloppyA.Count>0) or (FloppyB.Count>0) or (Cdroms.Count>0) or (Hdd1<>'') or (Hdd2<>'') then begin
      Dest.Add('');
      Dest.Add('[drives]');
      AddKV(Dest,'floppy_a',JoinComma(FloppyA));
      AddKV(Dest,'floppy_b',JoinComma(FloppyB));
      AddKV(Dest,'hdd_primary_slave',Hdd1);
      AddKV(Dest,'hdd_secondary_slave',Hdd2);
      AddKV(Dest,'cdrom',JoinComma(Cdroms));
      AddKV(Dest,'cdrom_label',CdLabel);
    end;

    Dest.Add('');
    Dest.Add('[run]');
    If not Game.AutoexecOverridegamestart then begin
      AddKV(Dest,'exe',ToRunPath(Game.GameExe,Source));
      AddKV(Dest,'args',Game.GameParameters);
    end;
    AddKV(Dest,'setup_exe',ToRunPath(Game.SetupExe,Source));
    AddKV(Dest,'setup_args',Game.SetupParameters);
    If Game.CloseDosBoxAfterGameExit then Dest.Add('on_exit=quit');
    If Boot='2' then Dest.Add('boot=c')
    else If (Boot<>'') and (Boot<>'3') then Dest.Add('boot=a');

    WroteAuto:=False;
    St:=StringToStringList(Game.Autoexec);
    try
      For I:=0 to St.Count-1 do begin
        S:=Trim(St[I]);
        If (S='') or IsMountCmdLine(S) then continue;
        If not WroteAuto then begin
          Dest.Add('');
          Dest.Add('[autoexec]');
          WroteAuto:=True;
        end;
        Dest.Add(S);
      end;
    finally
      St.Free;
    end;
  finally
    FloppyA.Free;
    FloppyB.Free;
    Cdroms.Free;
  end;
end;

Procedure MergeGeardoxCustomSettings(const Dest: TStrings; const Custom: String);
Var St: TStringList;
    I, J, P, SecStart, SecEnd, FoundIdx: Integer;
    Line, CurSec, S, Key, ExistingKey: String;
begin
  If (Dest=nil) or (Trim(Custom)='') then exit;
  St:=StringToStringList(Custom);
  try
    CurSec:='';
    For I:=0 to St.Count-1 do begin
      Line:=Trim(St[I]);
      If Line='' then continue;
      If (Line[1]='[') and (Line[Length(Line)]=']') then begin
        CurSec:=Trim(ExtLowerCase(Copy(Line,2,Length(Line)-2)));
        continue;
      end;
      If CurSec='' then continue;
      If (CurSec<>'config_sys') and (CurSec<>'autoexec') and ((Line[1]=';') or (Line[1]='#')) then continue;

      SecStart:=-1;
      SecEnd:=Dest.Count;
      For J:=0 to Dest.Count-1 do begin
        S:=Trim(Dest[J]);
        If (S<>'') and (S[1]='[') and (S[Length(S)]=']') then begin
          If SecStart>=0 then begin
            SecEnd:=J;
            break;
          end;
          If Trim(ExtLowerCase(Copy(S,2,Length(S)-2)))=CurSec then
            SecStart:=J;
        end;
      end;

      If SecStart<0 then begin
        If (Dest.Count>0) and (Trim(Dest[Dest.Count-1])<>'') then Dest.Add('');
        Dest.Add('['+CurSec+']');
        SecStart:=Dest.Count-1;
        SecEnd:=Dest.Count;
      end else begin
        While (SecEnd>SecStart+1) and (Trim(Dest[SecEnd-1])='') do Dec(SecEnd);
      end;

      If (CurSec='config_sys') or (CurSec='autoexec') then begin
        Dest.Insert(SecEnd,Line);
      end else begin
        P:=Pos('=',Line);
        If P<=1 then continue;
        Key:=Trim(ExtLowerCase(Copy(Line,1,P-1)));
        FoundIdx:=-1;
        For J:=SecStart+1 to SecEnd-1 do begin
          S:=Trim(Dest[J]);
          P:=Pos('=',S);
          If P>1 then begin
            ExistingKey:=Trim(ExtLowerCase(Copy(S,1,P-1)));
            If ExistingKey=Key then begin
              FoundIdx:=J;
              break;
            end;
          end;
        end;
        If FoundIdx>=0 then
          Dest[FoundIdx]:=Line
        else
          Dest.Insert(SecEnd,Line);
      end;
    end;
  finally
    St.Free;
  end;
end;

end.
