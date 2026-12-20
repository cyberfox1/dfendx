unit GameDBToolsHelpers;

interface

uses Classes, PrgConsts, CommonHelpers;

function IsWindowsExeMode(const ProfileMode: String): Boolean;
function TryStrToHex(const S: String; var Hex: Integer): Boolean;
function EncodeCSV(S: String): String;
function RemoveBackslash(const S: String): String;
function GroupMatch(const GameGroupUpper, SelectedGroupUpper: String): Boolean;
procedure CopyTemplates(Dir1, Dir2: String);
function GetGamesListExportXMLColumns: TStringList;
function RemoveDoubleEntrys(const St: TStringList): TStringList;
function UserInfoGetValue(const UserInfo, Key: String): String;
function UserDataContainValue(const UserInfo, Key, Value: String): Boolean;
{ CharsetHTMLTranslate: language-file pair list (char,entity,...) from caller. }
function EncodeUserHTMLSymbolsOnly(const S, CharsetHTMLTranslate: String): String;
function EncodeHTMLSymbols(const S, CharsetHTMLTranslate: String): String;
function DecodeHTMLSymbols(const S, CharsetHTMLTranslate: String): String;

function IsDBX(const Info: TExeInfoFields; out Version: String): Boolean;
function IsDBStaging(const Info: TExeInfoFields; out Version: String): Boolean;
function IsDBPure(const Info: TExeInfoFields; out Version: String): Boolean;
function IsDBStandard(const Info: TExeInfoFields; const ExeName: String; out Version: String): Boolean;
function IsRustDOS(const Info: TExeInfoFields; const ExeName: String; out Version: String): Boolean;
function IsGeardox(const Info: TExeInfoFields; const ExeName: String; out Version: String): Boolean;
function DetermineDosBoxKind(const Path: String; out Version: String): TDOSBoxKind;
function DOSBoxKindToDisplay(Kind: TDOSBoxKind): String;
function DOSBoxKindToIconFileName(Kind: TDOSBoxKind): String;
{ Multi-size ICO basename under IconSets\DOSBoxKind\ for the given kind. }
function DOSBoxKindToPreviewFileName(Kind: TDOSBoxKind): String;
{ Full-resolution PNG basename for profile-editor preview (not multi-size ICO). }

{ Exe directory without CommonTools/VCL (ParamStr(0)). }
function ProgramInstallDir: String;

{ Screenshot pane pick: lower prio first; same prio prefers larger file via inverted size key. }
{ True when taller than wide and h/w <= 1.8 (not overly elongated). }
function ImageIsPortrait(const ImageW, ImageH: Integer): Boolean;
function DetermineImagePriority(const FileNameOrPath: String; const IsPortrait: Boolean;
  const ImageW, ImageH: Integer): Integer;
function DetermineCoverImagePriority(const FileNameOrPath: String; const IsPortrait: Boolean;
  const ImageW, ImageH: Integer): Integer;
function DetermineScreenshotImagePriority(const FileNameOrPath: String; const IsPortrait: Boolean;
  const ImageW, ImageH: Integer): Integer;
function BuildScreenshotPaneSortKey(const Prio: Integer; const FileSize: Int64; const FilePath: String;
  const ImageW, ImageH: Integer; const ApplyPortraitSizeBoost: Boolean = True): String;
function ExtractPathFromScreenshotPaneSortKey(const SortKey: String): String;

implementation

uses Windows, SysUtils, Math, DOSBoxUnitHelpers;

function ProgramInstallDir: String;
begin
  Result := IncludeTrailingPathDelimiter(ExtractFilePath(ExpandFileName(ParamStr(0))));
end;

function IsWindowsExeMode(const ProfileMode: String): Boolean;
begin
  result:=AnsiSameText(Trim(ProfileMode),'WINDOWS');
end;

function TryStrToHex(const S: String; var Hex: Integer): Boolean;
Var I : Integer;
begin
  result:=False;
  Hex:=0;
  For I:=1 to length(S) do begin
    Hex:=Hex*16;
    Case UpCase(S[I]) of
      '0'..'9' : Hex:=Hex+(ord(S[I])-ord('0'));
      'A'..'F' : Hex:=Hex+(ord(UpCase(S[I]))-ord('A')+10);
      else exit;
    End;
  end;
  result:=True;
end;

function EncodeCSV(S: String): String;
Var I : Integer;
begin
  result:='';
  I:=Pos('"',S);
  While I>0 do begin
    result:=result+Copy(S,1,I-1)+'""';
    S:=Copy(S,I+1,MaxInt);
    I:=Pos('"',S);
  end;
  result:=result+S;
end;

function RemoveBackslash(const S: String): String;
begin
  If S='\' then result:='' else result:=S;
end;

function GroupMatch(const GameGroupUpper, SelectedGroupUpper: String): Boolean;
Var I : Integer;
    S : String;
begin
  result:=True;
  If GameGroupUpper=SelectedGroupUpper then exit;

  S:=GameGroupUpper;
  I:=Pos(';',S);
  If I<>0 then While S<>'' do begin
    If I>0 then begin
      If Trim(Copy(S,1,I-1))=SelectedGroupUpper then exit;
      S:=Trim(Copy(S,I+1,MaxInt));
    end else begin
      If Trim(S)=SelectedGroupUpper then exit;
      break;
    end;
    I:=Pos(';',S);
  end;

  result:=False;
end;

procedure CopyTemplates(Dir1, Dir2: String);
Var Rec : TSearchRec;
    I : Integer;
begin
  Dir1:=IncludeTrailingPathDelimiter(Dir1);
  Dir2:=IncludeTrailingPathDelimiter(Dir2);
  I:=SysUtils.FindFirst(Dir1+'*.prof',faAnyFile,Rec);
  try
    While I=0 do begin
      Windows.CopyFile(PChar(Dir1+Rec.Name),PChar(Dir2+Rec.Name),False);
      I:=SysUtils.FindNext(Rec);
    end;
  finally
    SysUtils.FindClose(Rec);
  end;
end;

function GetGamesListExportXMLColumns: TStringList;
begin
  result:=TStringList.Create;

  result.Add('Name');
  result.Add('EmulationType');
  result.Add('Genre');
  result.Add('Developer');
  result.Add('Publisher');
  result.Add('Year');
  result.Add('Language');
  result.Add('WWW');
  result.Add('License');
  result.Add('StartCount');
end;

function RemoveDoubleEntrys(const St: TStringList): TStringList;
Var I : Integer;
    Upper : TStringList;
    S : String;
begin
  result:=St;

  Upper:=TStringList.Create;
  try
    I:=0;
    While I<St.Count do begin
      If Trim(St[I])='' then begin St.Delete(I); continue; end;
      S:=ExtUpperCase(St[I]);
      If Upper.IndexOf(S)>=0 then begin St.Delete(I); continue; end;
      Upper.Add(S); inc(I);
    end;
  finally
    Upper.Free;
  end;
end;

function UserInfoGetValue(const UserInfo, Key: String): String;
Var I,J : Integer;
    St : TStringList;
    S,KeyUpper : String;
begin
 result:='';
 KeyUpper:=ExtUpperCase(Key);

  St:=StringToStringList(UserInfo);
  try
    For I:=0 to St.Count-1 do begin
      S:=Trim(ExtUpperCase(St[I]));
      J:=Pos('=',S);
      If J=0 then continue;
      If Trim(Copy(S,1,J-1))=KeyUpper then begin
        result:=Trim(Copy(Trim(St[I]),J+1,MaxInt));
        exit;
      end;
    end;
  finally
    St.Free;
  end;
end;

function UserDataContainValue(const UserInfo, Key, Value: String): Boolean;
Var St : TStringList;
    I,J : Integer;
    S,T : String;
begin
  result:=False;

  St:=StringToStringList(UserInfo);
  try
    For I:=0 to St.Count-1 do begin
      S:=Trim(ExtUpperCase(St[I]));
      J:=Pos('=',S);
      If J=0 then continue;
      T:=Trim(Copy(S,J+1,MaxInt));
      S:=Trim(Copy(S,1,J-1));
      If (S=Key) and GroupMatch(T,Value) then begin result:=True; exit; end;
    end;
  finally
    St.Free;
  end;
end;

function EncodeUserHTMLSymbolsOnly(const S, CharsetHTMLTranslate: String): String;
Var I : Integer;
    St : TStringList;
    A,B : String;
begin
  result:=S;

  St:=ValueToList(CharsetHTMLTranslate,',');
  try
    If St.Count mod 2=1 then St.Add(St[St.Count-1]);
    For I:=0 to (St.Count div 2)-1 do begin
      A:=St[2*I]; If length(A)=0 then continue;
      B:=St[2*I+1]; If (B<>'') and (B[length(B)]<>';') then B:=B+';';
      If (A[1]='&') or (ExtUpperCase(B)='&AMP;') then continue;
      result:=Replace(result,A[1],B);
    end;
  finally
    St.Free;
  end;
end;

function EncodeHTMLSymbols(const S, CharsetHTMLTranslate: String): String;
begin
  result:=S;
  result:=Replace(result,'&','&amp;');
  result:=Replace(result,'<','&lt;');
  result:=Replace(result,'>','&gt;');
  result:=Replace(result,'"','&quot;');
  result:=EncodeUserHTMLSymbolsOnly(result, CharsetHTMLTranslate);
end;

function DecodeHTMLSymbols(const S, CharsetHTMLTranslate: String): String;
Var I,J,K : Integer;
    St : TStringList;
    A,B : String;
begin
  result:=S;
  result:=Replace(result,'&amp;','&');
  result:=Replace(result,'&lt;','<');
  result:=Replace(result,'&gt;','>');
  result:=Replace(result,'&quot;','"');
  result:=Replace(result,'&apos;','''');

  I:=1;
  While I<length(result)-1 do begin
    If (result[I]='&') and (result[I+1]='#') then begin
      If (I<length(result)-2) and (result[I+2]='x') then begin
        J:=0; while (I+3+J<length(result)) and (result[I+3+J]<>';') do inc(J);
        If (J>=1) and (J<=3) and TryStrToHex(Copy(result,I+3,J),K) then result:=copy(result,1,I-1)+chr(K)+copy(result,I+4+J);
      end else begin
        J:=0; while (I+2+J<length(result)) and (result[I+2+J]<>';') do inc(J);
        If (J>=1) and (J<=2) and TryStrToInt(Copy(result,I+2,J),K) then result:=copy(result,1,I-1)+chr(K)+copy(result,I+3+J);
      end;
    end;
    inc(I);
  end;

  St:=ValueToList(CharsetHTMLTranslate,',');
  try
    If St.Count mod 2=1 then St.Add(St[St.Count-1]);
    For I:=0 to (St.Count div 2)-1 do begin
      A:=St[2*I]; If length(A)=0 then continue;
      B:=St[2*I+1]; If (B<>'') and (B[length(B)]<>';') then B:=B+';';
      If (A[1]='&') or (ExtUpperCase(B)='&AMP;') then continue;
      result:=Replace(result,B,A[1]);
    end;
  finally
    St.Free;
  end;
end;

function ValidPEVersion(const Raw: String; out Version: String): Boolean;
begin
  Version := NormalizeProductVersionString(Raw);
  Result := (Version <> '') and (CompareDOSBoxVersion(Version, '0.0.0.0') > 0);
end;

function IsDBX(const Info: TExeInfoFields; out Version: String): Boolean;
begin
  Result := False;
  Version := '';
  if Pos('DOSBOX-X', ExtUpperCase(Info.FileDescription)) = 0 then
    Exit;
  Result := ValidPEVersion(Info.ProductVersion, Version);
end;

function IsDBStaging(const Info: TExeInfoFields; out Version: String): Boolean;
begin
  Result := False;
  Version := '';
  if Pos('STAGING', ExtUpperCase(Info.FileDescription)) = 0 then
    Exit;
  Result := ValidPEVersion(Info.ProductVersion, Version);
end;

function IsDBPure(const Info: TExeInfoFields; out Version: String): Boolean;
var
  UpperDesc, UpperProd: String;
begin
  Result := False;
  Version := '';
  UpperDesc := ExtUpperCase(Info.FileDescription);
  UpperProd := ExtUpperCase(Info.ProductName);
  if (Pos('DOSBOXPURE', UpperDesc) = 0) and (Pos('DOSBOXPURE', UpperProd) = 0) then
    Exit;
  Version := Trim(Info.BinaryProductVersion);
  Result := (Version <> '') and (CompareDOSBoxVersion(Version, '0.0.0.0') > 0);
  if not Result then
    Version := '';
end;

function IsDBStandard(const Info: TExeInfoFields; const ExeName: String; out Version: String): Boolean;
begin
  Result := False;
  Version := '';
  if not SameText(ExeName, 'dosbox.exe') then
    Exit;
  if Pos('DOSBOX', ExtUpperCase(Info.FileDescription)) = 0 then
    Exit;
  Result := ValidPEVersion(Info.ProductVersion, Version);
end;

function IsRustDOS(const Info: TExeInfoFields; const ExeName: String; out Version: String): Boolean;
var
  UpperDesc, UpperProd: String;
begin
  Result := False;
  Version := '';
  if not SameText(ExeName, RustDosFileName) then
    Exit;
  UpperDesc := ExtUpperCase(Info.FileDescription);
  UpperProd := ExtUpperCase(Info.ProductName);
  if (Pos('RUST-DOS', UpperDesc) = 0) and (Pos('RUST-DOS', UpperProd) = 0) then
    Exit;
  if ValidPEVersion(Info.ProductVersion, Version) then
    Result := True
  else
    Result := ValidPEVersion(Info.BinaryProductVersion, Version);
  if not Result then
    Version := '';
end;

function IsGeardox(const Info: TExeInfoFields; const ExeName: String; out Version: String): Boolean;
var
  UpperDesc, UpperProd: String;
begin
  Result := False;
  Version := '';
  if not SameText(ExeName, GeardoxFileName) then
    Exit;
  UpperDesc := ExtUpperCase(Info.FileDescription);
  UpperProd := ExtUpperCase(Info.ProductName);
  if (Pos('GEARDOX', UpperDesc) = 0) and (Pos('GEARDOX', UpperProd) = 0) then
    Exit;
  if ValidPEVersion(Info.ProductVersion, Version) then
    Result := True
  else
    Result := ValidPEVersion(Info.BinaryProductVersion, Version);
  if not Result then
    Version := '';
end;

function DetermineDosBoxKind(const Path: String; out Version: String): TDOSBoxKind;
var
  AbsDir, ExePath: String;
  Info: TExeInfoFields;
  SR: TSearchRec;
begin
  Version := '';
  Result := dbkNone;
  if Trim(Path) = '' then Exit;

  Result := dbkUnknown;
  AbsDir := IncludeTrailingPathDelimiter(Path);
  if not DirectoryExists(AbsDir) then Exit;

  if FindFirst(AbsDir + 'dosbox*.exe', faAnyFile, SR) = 0 then
  try
    repeat
      if (SR.Attr and faDirectory) <> 0 then
        Continue;

      ExePath := AbsDir + SR.Name;
      Info := GetExeInfoFields(ExePath);

      if IsDBX(Info, Version) then
      begin
        Result := dbkX;
        Exit;
      end;
      if IsDBStaging(Info, Version) then
      begin
        Result := dbkStaging;
        Exit;
      end;
      if IsDBPure(Info, Version) then
      begin
        Result := dbkPure;
        Exit;
      end;
      if IsDBStandard(Info, SR.Name, Version) then
      begin
        Result := dbkStandard;
        Exit;
      end;
    until FindNext(SR) <> 0;
  finally
    SysUtils.FindClose(SR);
  end;

  ExePath := AbsDir + RustDosFileName;
  if FileExists(ExePath) then
  begin
    Info := GetExeInfoFields(ExePath);
    if IsRustDOS(Info, RustDosFileName, Version) then
    begin
      Result := dbkRust;
      Exit;
    end;
  end;

  ExePath := AbsDir + GeardoxFileName;
  if FileExists(ExePath) then
  begin
    Info := GetExeInfoFields(ExePath);
    if IsGeardox(Info, GeardoxFileName, Version) then
    begin
      Result := dbkGeardox;
      Exit;
    end;
  end;

  Version := '';
  Result := dbkUnknown;
end;

function DOSBoxKindToDisplay(Kind: TDOSBoxKind): String;
begin
  case Kind of
    dbkStandard: Result := DosBoxKindDisplayStandard;
    dbkX:        Result := DosBoxKindDisplayX;
    dbkStaging:  Result := DosBoxKindDisplayStaging;
    dbkPure:     Result := DosBoxKindDisplayPure;
    dbkRust:     Result := DosBoxKindDisplayRust;
    dbkGeardox:  Result := DosBoxKindDisplayGeardox;
    dbkUnknown:  Result := DosBoxKindDisplayUnknown;
  else
    Result := '';
  end;
end;

function DOSBoxKindToIconFileName(Kind: TDOSBoxKind): String;
begin
  case Kind of
    dbkStandard: Result := 'dosbox-standard.ico';
    dbkX:        Result := 'dosbox-x.ico';
    dbkStaging:  Result := 'dosbox-staging.ico';
    dbkPure:     Result := 'dosbox-pure.ico';
    dbkRust:     Result := 'dosbox-rust.ico';
    dbkGeardox:  Result := 'dosbox-geardox.ico';
  else
    { dbkNone, dbkUnknown }
    Result := 'dosbox-unknown.ico';
  end;
end;

function DOSBoxKindToPreviewFileName(Kind: TDOSBoxKind): String;
begin
  case Kind of
    dbkStandard: Result := 'dosbox-standard.png';
    dbkX:        Result := 'dosbox-x.png';
    dbkStaging:  Result := 'dosbox-staging.png';
    dbkPure:     Result := 'dosbox-pure.png';
    dbkRust:     Result := 'dosbox-rust.png';
    dbkGeardox:  Result := 'dosbox-geardox.png';
  else
    Result := 'dosbox-unknown.png';
  end;
end;

function ImageIsPortrait(const ImageW, ImageH: Integer): Boolean;
begin
  Result := False;
  if (ImageW < 1) or (ImageH < 1) then Exit;
  if ImageH <= ImageW then Exit;
  if ImageH / ImageW > 1.8 then Exit;
  Result := True;
end;

function DetermineImagePriority(const FileNameOrPath: String; const IsPortrait: Boolean;
  const ImageW, ImageH: Integer): Integer;
var
  Name: String;
  Words: TStringList;
  I: Integer;
  Prio: Integer;
begin
  if (ImageW < 1) or (ImageH < 1) or (ImageW + ImageH < 300) then begin
    Result := 9;
    Exit;
  end;

  Name := AnsiLowerCase(FileNameOrPath);
  for I := 1 to Length(Name) do
    if not (Name[I] in ['a'..'z']) then
      Name[I] := ' ';

  Words := TStringList.Create;
  Words.AddStrings(Name.Split([' ', #9], TStringSplitOptions.ExcludeEmpty));

  Prio := -1;
  if Words.IndexOf('title') >= 0 then
    Prio := 0
  else if Words.IndexOf('cover') >= 0 then
    Prio := 1
  else if ((Words.IndexOf('box') >= 0) or (Words.IndexOf('boxart') >= 0)) and (Words.IndexOf('front') >= 0) then
    Prio := 2
  else if Words.IndexOf('poster') >= 0 then
    Prio := 3;

  if (Prio > -1) and (not IsPortrait) then
    Prio := Prio + 4;

  if Prio < 0 then begin
    if (Words.IndexOf('gameplay') >= 0) or (Words.IndexOf('screenshot') >= 0) then
      Prio := 8
    else
      Prio := 9;
  end;

  Words.Free;
  Result := Prio;
end;

function DetermineScreenshotImagePriority(const FileNameOrPath: String; const IsPortrait: Boolean;
  const ImageW, ImageH: Integer): Integer;
var
  R, Dist: Double;
begin
  if (ImageW < 1) or (ImageH < 1) or (ImageW + ImageH < 300) then begin
    Result := 4000;
    Exit;
  end;
  R := ImageW / ImageH;
  if (ImageW >= ImageH) and (Int64(ImageW) * 5 <= Int64(ImageH) * 8) then begin
    Dist := Abs(R - (4.0 / 3.0));
    Result := Round(Dist * 1000);
  end else if ImageW > ImageH then
    Result := 1000 + Round((R - 1.6) * 1000)
  else
    Result := 2000 + Round((1.0 - R) * 1000);
  If Result>9999 then Result:=9999;
end;

function DetermineCoverImagePriority(const FileNameOrPath: String; const IsPortrait: Boolean;
  const ImageW, ImageH: Integer): Integer;
var
  Name: String;
  Words: TStringList;
  I: Integer;
  Prio: Integer;
  HasCoverOrBox, HasFront, HasRearOrBack: Boolean;
begin
  if (ImageW < 1) or (ImageH < 1) or (ImageW + ImageH < 300) then begin
    Result := 9;
    Exit;
  end;

  Name := AnsiLowerCase(FileNameOrPath);
  for I := 1 to Length(Name) do
    if not (Name[I] in ['a'..'z']) then
      Name[I] := ' ';

  Words := TStringList.Create;
  Words.AddStrings(Name.Split([' ', #9, '(', ')', ',', '-'], TStringSplitOptions.ExcludeEmpty));

  HasCoverOrBox := (Words.IndexOf('cover') >= 0) or (Words.IndexOf('box') >= 0) or (Words.IndexOf('boxart') >= 0);
  HasFront := Words.IndexOf('front') >= 0;
  HasRearOrBack := (Words.IndexOf('rear') >= 0) or (Words.IndexOf('back') >= 0);

  Prio := -1;
  if HasCoverOrBox and HasFront then
    Prio := 0
  else if HasCoverOrBox and (not HasFront) and (not HasRearOrBack) then
    Prio := 1
  else if (Words.IndexOf('title') >= 0) and (not HasRearOrBack) then
    Prio := 2
  else if Words.IndexOf('poster') >= 0 then
    Prio := 3;

  if (Prio > -1) and (not IsPortrait) then
    Prio := Prio + 4;

  if Prio < 0 then begin
    if (Words.IndexOf('gameplay') >= 0) or (Words.IndexOf('screenshot') >= 0) then
      Prio := 8
    else
      Prio := 9;
  end;

  Words.Free;
  Result := Prio;
end;

function BuildScreenshotPaneSortKey(const Prio: Integer; const FileSize: Int64; const FilePath: String;
  const ImageW, ImageH: Integer; const ApplyPortraitSizeBoost: Boolean = True): String;
var
  Inv: Int64;
  ScaleF, R: Double;
  Size: Int64;
begin
  { Ascending key: lower prio first; inverted size (MaxInt-size) so larger files sort first. }
  if (ImageW < 1) or (ImageH < 1) then
    Size := 0
  else if not ApplyPortraitSizeBoost then
    Size := FileSize
  else begin
    ScaleF := Min(ImageH, ImageW) / Max(ImageH, ImageW);
    R := ImageH / ImageW;
    if (R >= 1.0) and (R <= 1.33) then
      ScaleF := 1.0 + (R - 1.0) / (1.33 - 1.0) * 0.1        { 1.0 → 1.1 }
    else if (R > 1.33) and (R <= 1.8) then
      ScaleF := 1.1 + (R - 1.33) / (1.8 - 1.33) * (ScaleF - 1.1); { 1.1 → base }
    Size := Trunc(FileSize * ScaleF);
  end;

  Inv := Int64(High(Integer)) - Size;
  if Inv < 0 then
    Inv := 0;
  Result := Format('%.4d', [Prio]) + ',' + Format('%.10d', [Inv]) + ',' + FilePath;
end;

function ExtractPathFromScreenshotPaneSortKey(const SortKey: String): String;
var
  P1, P2: Integer;
begin
  Result := '';
  P1 := Pos(',', SortKey);
  if P1 <= 0 then Exit;
  P2 := Pos(',', Copy(SortKey, P1 + 1, MaxInt));
  if P2 <= 0 then Exit;
  Result := Copy(SortKey, P1 + 1 + P2, MaxInt);
end;

end.
