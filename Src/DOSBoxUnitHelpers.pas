unit DOSBoxUnitHelpers;

interface

uses
  SysUtils, Classes, CommonHelpers, PrgConsts;

function IsWindowsExe(const FileName: String): Boolean;
function IsDOSExe(const FileName: String): Boolean;
function DeepWindowsCheck(const FSt: TFileStream): Boolean;
function IsDosZipHybridExe(const FileName: String): Boolean;

{ Normalize PE ProductVersion e.g. "0, 83, 0, 0" → "0.83.0.0". }
function NormalizeProductVersionString(const Raw: String): String;

{ Numeric multi-part compare of normalized (or dotted) versions.
  Missing parts count as 0. Returns -1 if A<B, 0 if equal, 1 if A>B.
  Example: CompareDOSBoxVersion('1.2','0.8.2.3') = 1. }
function CompareDOSBoxVersion(const VersionA, VersionB: String): Integer;

{ Appends integer parts as Pointer-sized integers into Parts (TList of Integer). }
procedure ParseVersionParts(const Version: String; Parts: TList);

{ First two numeric parts as "X.Y" for legacy float conf gates.
  Accepts dotted and comma/space-separated forms (via ParseVersionParts).
  Fewer than two parts → ''. }
function ShortDOSBoxVersion(const Version: String): String;

{ DOSBox Staging conf value maps (0.82+ and 0.83). Pure; no I/O.
  Section names and keys match across current Staging trees, so callers may
  gate with DosBoxKind=dbkStaging only (no version split needed for these). }

{ Classic "higher,normal" → Staging space form "higher normal". }
function StagingMapPriority(const Priority: string): string;

{ Map classic cycles string to [cpu] cpu_cycles value.
  Bare integer / "fixed N" → "N"; "max" → "max".
  "auto" and other unmapped forms → '' (caller keeps classic cycles=). }
function StagingMapCpuCycles(const Cycles: string): string;

{ Profile PC speaker on → "impulse"; off → "none". }
function StagingMapPCSpeaker(const Enabled: Boolean): string;
function CtmouseShouldRun(const Force2Button, SwapButtons, Ps2Enabled, CtmouseEnabled: Boolean; const Kind: TDOSBoxKind): Boolean;
function BuildCtmouseAutoexecLine(const Force2Button, SwapButtons, Ps2Enabled: Boolean; const Ps2Model: String): String;
function TextModeAutoexecLine(const Kind: TDOSBoxKind; const Lines: Integer): String;
function BuildEmulatorCommandLine(const Kind: TDOSBoxKind; const DOSBoxVersion, ConfFile: String; const ShowConsole: Integer; const HideDosBoxConsole, WebserverEnabled: Boolean; const InstallParams, ExtraParams: String): String;
function FormatRustDosDriveLine(const MountType, DriveKey: String; const Paths: TStrings; const DriveLabel, ExtraOpt: String): String;

implementation

uses
  Windows;

function DeepWindowsCheck(const FSt: TFileStream): Boolean;
const SearchString = 'Microsoft Windows';
var I, J: Integer;
    A: array[0..$400] of Char;
begin
  Result := False;
  FSt.Seek(0, soBeginning); FSt.ReadBuffer(A, SizeOf(A));
  J := 1;
  for I := 0 to $400 do
    if A[I] <> SearchString[J] then J := 1
    else begin
      Inc(J);
      if J = Length(SearchString) then begin Result := True; Exit; end;
    end;
end;

function IsDosZipHybridExe(const FileName: String): Boolean;
begin
  Result := False;
  if ExtUpperCase(ExtractFileName(FileName)) <> 'DZ.EXE' then Exit;
  if not FileExists(ChangeFileExt(FileName, '.DOS')) then Exit;
  Result := True;
end;

function IsWindowsExe(const FileName: String): Boolean;
var FSt: TFileStream;
    I: Integer;
    C: array[0..3] of Char;
    W: Word;
begin
  Result := False;
  if not FileExists(FileName) then Exit;
  if Trim(ExtUpperCase(ExtractFileExt(FileName))) <> '.EXE' then Exit;
  try FSt := TFileStream.Create(FileName, fmOpenRead); except Exit; end;
  try
    try
      if FSt.Size < 4 then Exit;
      FSt.Read(C, 4);
      if (C[0] <> 'M') or (C[1] <> 'Z') then Exit;
      if $3C > FSt.Size - 4 then Exit;
      {$O-}
      FSt.Read(W, 2);

      {Detect win32 PE header}
      FSt.Seek($3C, soBeginning);
      FSt.Read(I, 4);
      if (I < 0) or (I > FSt.Size - 4) then Exit;
      FSt.Seek(I, soBeginning);
      FSt.Read(C, 4);
      if (C[0] = 'P') and (C[1] = 'E') and (C[2] = #0) and (C[3] = #0) then begin
        if IsDosZipHybridExe(FileName) then begin Result := False; Exit; end;
        Result := True;
        Exit;
      end;

      {Detect win16 NE header}
      FSt.Seek($3C, soBeginning);
      FSt.Read(W, 2);
      if W > FSt.Size - 2 then Exit;
      FSt.Seek(W, soBeginning);
      FSt.Read(C, 2);
      if (C[0] = 'N') and (C[1] = 'E') then begin Result := DeepWindowsCheck(FSt); Exit; end;
    finally
      FSt.Free;
    end;
  except Result := False; end;
end;

function IsDOSExe(const FileName: String): Boolean;
var FSt: TFileStream;
    I: Integer;
    C: array[0..3] of Char;
begin
  Result := False;
  if not FileExists(FileName) then Exit;
  if Trim(ExtUpperCase(ExtractFileExt(FileName))) <> '.EXE' then Exit;
  try FSt := TFileStream.Create(FileName, fmOpenRead); except Exit; end;
  try
    try
      if FSt.Size < 4 then Exit;
      FSt.Read(C, 4);
      if (C[0] <> 'M') or (C[1] <> 'Z') then Exit;
      if $3C > FSt.Size - 4 then Exit;
      FSt.Seek($3C, soBeginning);
      FSt.Read(I, 4);
      if (I < 0) or (I > FSt.Size - 4) then begin Result := True; Exit; end;
      FSt.Seek(I, soBeginning);
      FSt.Read(C, 4);
      Result := not ((C[0] = 'P') and (C[1] = 'E') and (C[2] = #0) and (C[3] = #0));
    finally
      FSt.Free;
    end;
  except Result := False; end;
end;

function NormalizeProductVersionString(const Raw: String): String;
var
  I: Integer;
  Part: String;
  C: Char;
  HasDigit: Boolean;

  procedure FlushPart;
  begin
    if Part = '' then
      Exit;
    if Result <> '' then
      Result := Result + '.';
    Result := Result + Part;
    Part := '';
  end;

begin
  Result := '';
  Part := '';
  for I := 1 to Length(Raw) do begin
    C := Raw[I];
    if (C >= '0') and (C <= '9') then
      Part := Part + C
    else if (C = ',') or (C = '.') or (C = ' ') or (C = #9) then
      FlushPart
    else
      FlushPart;
  end;
  FlushPart;

  HasDigit := False;
  for I := 1 to Length(Result) do
    if (Result[I] >= '0') and (Result[I] <= '9') then begin
      HasDigit := True;
      Break;
    end;
  if not HasDigit then
    Result := '';
end;

procedure ParseVersionParts(const Version: String; Parts: TList);
var
  S, Part: String;
  I, V: Integer;
  C: Char;
begin
  Parts.Clear;
  S := Trim(Version);
  Part := '';
  for I := 1 to Length(S) do begin
    C := S[I];
    if (C >= '0') and (C <= '9') then
      Part := Part + C
    else if (C = '.') or (C = ',') or (C = ' ') or (C = #9) then begin
      if Part <> '' then begin
        if not TryStrToInt(Part, V) then
          V := 0;
        Parts.Add(Pointer(V));
        Part := '';
      end;
    end else begin
      if Part <> '' then begin
        if not TryStrToInt(Part, V) then
          V := 0;
        Parts.Add(Pointer(V));
        Part := '';
      end;
    end;
  end;
  if Part <> '' then begin
    if not TryStrToInt(Part, V) then
      V := 0;
    Parts.Add(Pointer(V));
  end;
end;

function ShortDOSBoxVersion(const Version: String): String;
var
  Parts: TList;
begin
  Result := '';
  Parts := TList.Create;
  try
    ParseVersionParts(Version, Parts);
    if Parts.Count < 2 then
      Exit;
    Result := IntToStr(Integer(Parts[0])) + '.' + IntToStr(Integer(Parts[1]));
  finally
    Parts.Free;
  end;
end;

function CompareDOSBoxVersion(const VersionA, VersionB: String): Integer;
var
  A, B: TList;
  I, N, VA, VB: Integer;
begin
  A := TList.Create;
  B := TList.Create;
  try
    ParseVersionParts(VersionA, A);
    ParseVersionParts(VersionB, B);
    if A.Count > B.Count then
      N := A.Count
    else
      N := B.Count;
    for I := 0 to N - 1 do begin
      if I < A.Count then
        VA := Integer(A[I])
      else
        VA := 0;
      if I < B.Count then
        VB := Integer(B[I])
      else
        VB := 0;
      if VA < VB then begin
        Result := -1;
        Exit;
      end;
      if VA > VB then begin
        Result := 1;
        Exit;
      end;
    end;
    Result := 0;
  finally
    A.Free;
    B.Free;
  end;
end;

function StagingMapPriority(const Priority: string): string;
var
  S: string;
begin
  S := Trim(Priority);
  S := StringReplace(S, ',', ' ', [rfReplaceAll]);
  while Pos('  ', S) > 0 do
    S := StringReplace(S, '  ', ' ', [rfReplaceAll]);
  Result := Trim(S);
end;

function StagingMapCpuCycles(const Cycles: string): string;
var
  S, Rest: string;
  N: Integer;
begin
  Result := '';
  S := Trim(Cycles);
  if S = '' then
    Exit;
  if SameText(S, 'max') then begin
    Result := 'max';
    Exit;
  end;
  if SameText(S, 'auto') then
    Exit;
  if TryStrToInt(S, N) then begin
    Result := IntToStr(N);
    Exit;
  end;
  if (Length(S) >= 5) and (ExtUpperCase(Copy(S, 1, 5)) = 'FIXED') then begin
    Rest := Trim(Copy(S, 6, MaxInt));
    if TryStrToInt(Rest, N) then
      Result := IntToStr(N);
  end;
end;

function StagingMapPCSpeaker(const Enabled: Boolean): string;
begin
  if Enabled then
    Result := 'impulse'
  else
    Result := 'none';
end;

function CtmouseShouldRun(const Force2Button, SwapButtons, Ps2Enabled, CtmouseEnabled: Boolean; const Kind: TDOSBoxKind): Boolean;
begin
  if not Ps2Enabled then
    Result := False
  else if Kind in [dbkStaging, dbkX] then
    Result := CtmouseEnabled or Force2Button or SwapButtons
  else
    Result := Force2Button or SwapButtons;
end;

function BuildCtmouseAutoexecLine(const Force2Button, SwapButtons, Ps2Enabled: Boolean; const Ps2Model: String): String;
  procedure AddFlag(const Flag: String);
  begin
    if Result <> '' then
      Result := Result + ' ';
    Result := Result + Flag;
  end;
var
  S: String;
begin
  Result := 'ctmouse';
  if Ps2Enabled then
    AddFlag('/P');
  if Force2Button then
    AddFlag('/Y')
  else if Ps2Enabled then begin
    S := Trim(Ps2Model);
    if SameText(S, '2button') or SameText(S, 'standard') then
      AddFlag('/Y')
    else
      AddFlag('/3');
  end;
  if SwapButtons then
    AddFlag('/L');
end;

function TextModeAutoexecLine(const Kind: TDOSBoxKind; const Lines: Integer): String;
begin
  Result := '';
  case Kind of
    dbkX:
      case Lines of
        28: Result := 'Z:\TEXTUTIL\28.COM';
        50: Result := 'Z:\TEXTUTIL\50.COM';
      else
        Result := 'Z:\TEXTUTIL\25.COM';
      end;
    dbkStaging:
      case Lines of
        28: Result := 'mode 80x28';
        50: Result := 'mode 80x50';
      else
        Result := 'mode 80x25';
      end;
    dbkRust:
      case Lines of
        25: Result := 'mode co80,25';
        43: Result := 'mode co80,43';
        50: Result := 'mode co80,50';
      end;
  end;
end;

function BuildEmulatorCommandLine(const Kind: TDOSBoxKind; const DOSBoxVersion, ConfFile: String; const ShowConsole: Integer; const HideDosBoxConsole, WebserverEnabled: Boolean; const InstallParams, ExtraParams: String): String;
var
  Add, TrimInstall, TrimExtra: String;
  WantConsole, HasDebugServer, HasMcpFlag: Boolean;
begin
  TrimInstall := Trim(InstallParams);
  TrimExtra := Trim(ExtraParams);
  Add := '';
  if Kind = dbkGeardox then begin
    if WebserverEnabled then begin
      HasMcpFlag := (Pos(' --MCP-HTTP ', ' ' + ExtUpperCase(TrimInstall) + ' ') > 0) or
        (Pos(' --MCP-HTTP ', ' ' + ExtUpperCase(TrimExtra) + ' ') > 0) or
        (Pos(' --MCP-STDIO ', ' ' + ExtUpperCase(TrimInstall) + ' ') > 0) or
        (Pos(' --MCP-STDIO ', ' ' + ExtUpperCase(TrimExtra) + ' ') > 0);
      if not HasMcpFlag then
        Add := Add + ' --mcp-http';
    end;
    if TrimInstall <> '' then
      Add := Add + ' ' + TrimInstall;
    if ExtraParams <> '' then
      Add := Add + ' ' + ExtraParams;
    Result := '"' + ConfFile + '"' + Add;
    Exit;
  end;
  if Kind = dbkRust then begin
    if WebserverEnabled then begin
      HasDebugServer := (Pos('--DEBUG-SERVER', ExtUpperCase(TrimInstall)) > 0) or
        (Pos('--DEBUG-SERVER', ExtUpperCase(TrimExtra)) > 0);
      if not HasDebugServer then
        Add := Add + ' --debug-server';
    end;
    if TrimInstall <> '' then
      Add := Add + ' ' + TrimInstall;
    if ExtraParams <> '' then
      Add := Add + ' ' + ExtraParams;
    Result := '-c "' + ConfFile + '"' + Add;
    Exit;
  end;

  WantConsole := False;
  case ShowConsole of
    0: begin
      Add := ' -NOCONSOLE';
      WantConsole := False;
    end;
    2: WantConsole := True;
  else
    WantConsole := not HideDosBoxConsole;
    if not WantConsole then
      Add := ' -NOCONSOLE';
  end;
  if WantConsole and (Kind = dbkX) then
    Add := Add + ' -console';
  if (Kind = dbkX) and (CompareDOSBoxVersion(DOSBoxVersion, '0.83.13') >= 0) then
    Add := Add + ' -nopromptfolder';
  if TrimInstall <> '' then
    Add := Add + ' ' + TrimInstall;
  if ExtraParams <> '' then
    Add := Add + ' ' + ExtraParams;
  Result := '-CONF "' + ConfFile + '"' + Add;
end;

function FormatRustDosDriveLine(const MountType, DriveKey: String; const Paths: TStrings; const DriveLabel, ExtraOpt: String): String;
var
  T, Key, S: String;
  I: Integer;
begin
  Result := '';
  if (Paths = nil) or (Paths.Count = 0) then Exit;
  T := Trim(ExtUpperCase(MountType));
  Key := Trim(ExtUpperCase(DriveKey));
  if Key = '' then Exit;

  if T = 'DRIVE' then begin
    Result := Key + '="' + Paths[0] + '"';
    if ExtraOpt <> '' then Result := Result + ' -freesize ' + ExtraOpt;
  end else if T = 'FLOPPY' then begin
    Result := Key + '="' + Paths[0] + '" -t floppy';
  end else if T = 'CDROM' then begin
    Result := Key + '="' + Paths[0] + '" -t cdrom';
    if DriveLabel <> '' then Result := Result + ' -label ' + DriveLabel;
  end else if T = 'FLOPPYIMAGE' then begin
    S := '"' + Paths[0] + '"';
    for I := 1 to Paths.Count - 1 do S := S + ' "' + Paths[I] + '"';
    Result := Key + '=' + S + ' -t floppy';
  end else if T = 'CDROMIMAGE' then begin
    S := '"' + Paths[0] + '"';
    for I := 1 to Paths.Count - 1 do S := S + ' "' + Paths[I] + '"';
    Result := Key + '=' + S + ' -t cdrom';
  end else if T = 'IMAGE' then begin
    Result := Key + '="' + Paths[0] + '" -t hdd';
    if Trim(ExtraOpt) <> '' then Result := Result + ' -size ' + Trim(ExtraOpt);
  end else if T = 'PHYSFS' then begin
    if Paths.Count = 2 then begin
      Result := Key + '="' + Paths[1] + '" -overlay "' + Paths[0] + '"';
      if ExtraOpt <> '' then Result := Result + ' -freesize ' + ExtraOpt;
    end;
  end else if T = 'ZIP' then begin
    if Paths.Count = 2 then begin
      Result := Key + '="' + Paths[0] + '"';
      if ExtraOpt <> '' then Result := Result + ' -freesize ' + ExtraOpt;
    end;
  end;
end;

end.