unit DataReaderIGDBUnit;

interface

uses Classes, System.JSON, DataReaderBaseUnit;

type
  TIGDBDataReader = class(TDataReader)
  private
    FCoverURLs: TStringList;
    function TokenStillValid: Boolean;
    function EnsureToken: Boolean;
    function PostBody(const URL, Body, ContentType: String; Headers: TStrings; out Resp: String; out Status: Integer): Boolean;
    function PostIGDB(const Query: String; out Resp: String): Boolean;
    function ApicalypseQuote(const S: String): String;
    function ImageURL(const Raw, Size: String): String;
    function YearFromUnix(const S: String): String;
    function JoinNames(const Arr: TJSONArray; const Role: String): String;
    procedure ParseImages(const GameObj: TJSONObject; const Id: String);
  public
    constructor Create;
    destructor Destroy; override;
    function ReadList(const ASearchString: String): Boolean; override;
    function GetListURL(const all: Boolean): String; override;
    function GetGameData(const Nr: Integer; out Meta: TGameMetadata): Boolean; override;
    function GetGameCover(const CoverPageURL: String; var ImageURL: String; const MaxImages: Integer): Boolean; override;
  end;

procedure IGDBResetToken;

implementation

uses
  SysUtils, Windows, DateUtils, System.NetEncoding,
  PrgSetupUnit, LoggingUnit, HTTPDownloadHelpers;

const
  IGDBPlatformDOS = 13;
  IGDBAPIGames = 'https://api.igdb.com/v4/games';
  IGDBTokenURL = 'https://id.twitch.tv/oauth2/token';

var
  IGDBLastCalledAt: UInt64 = 0;
  IGDBAccessToken: String = '';
  IGDBTokenExpiresAt: Int64 = 0;

procedure IGDBResetToken;
begin
  IGDBAccessToken := '';
  IGDBTokenExpiresAt := 0;
end;

procedure WaitIGDBRateLimit;
var
  PT, CT, Elapsed: UInt64;
begin
  PT := IGDBLastCalledAt;
  CT := GetTickCount64;
  if PT <> 0 then begin
    if CT >= PT then
      Elapsed := CT - PT
    else
      Elapsed := High(UInt64) - PT + CT + 1;
    if Elapsed < 250 then
      Sleep(250 - Elapsed);
  end;
  IGDBLastCalledAt := GetTickCount64;
end;

constructor TIGDBDataReader.Create;
begin
  inherited Create;
  FDataDomain := 'api.igdb.com';
  FBrowserURLAll := 'https://www.igdb.com/';
  FBrowserURLDOS := 'https://www.igdb.com/';
  FCoverURLs := TStringList.Create;
  FCoverURLs.NameValueSeparator := '=';
end;

destructor TIGDBDataReader.Destroy;
begin
  FCoverURLs.Free;
  inherited Destroy;
end;

function TIGDBDataReader.TokenStillValid: Boolean;
begin
  Result := (IGDBAccessToken <> '') and (IGDBTokenExpiresAt > DateTimeToUnix(Now, True) + 60);
end;

function TIGDBDataReader.PostBody(const URL, Body, ContentType: String; Headers: TStrings; out Resp: String; out Status: Integer): Boolean;
var
  Attempt: Integer;
begin
  Result := False;
  Resp := '';
  Status := -1;
  for Attempt := 1 to 2 do begin
    WaitIGDBRateLimit;
    Result := THTTPDownloadHelper.HTTPPostToString(URL, Body, ContentType,
      PrgSetup.HTTPUserAgent, Headers, 30000, 60000, Resp, Status);
    if Result then Exit;
    if Status <> 429 then Exit;
    Sleep(1000);
  end;
end;

function TIGDBDataReader.PostIGDB(const Query: String; out Resp: String): Boolean;
var
  Headers: TStringList;
  Status, AuthAttempt: Integer;
begin
  Result := False;
  Resp := '';
  for AuthAttempt := 1 to 2 do begin
    if not EnsureToken then Exit;
    Headers := TStringList.Create;
    try
      Headers.Values['Client-ID'] := Trim(PrgSetup.IGDBClientID);
      Headers.Values['Authorization'] := 'Bearer ' + IGDBAccessToken;
      Result := PostBody(IGDBAPIGames, Query, 'text/plain', Headers, Resp, Status);
    finally
      Headers.Free;
    end;
    if Result then Exit;
    if Status <> 401 then Exit;
    IGDBResetToken;
  end;
end;

function TIGDBDataReader.EnsureToken: Boolean;
var
  Form, Body, Token: String;
  Root: TJSONObject;
  JSONVal, V: TJSONValue;
  ExpiresIn: Int64;
  Status: Integer;
begin
  if TokenStillValid then Exit(True);
  Result := False;
  if (Trim(PrgSetup.IGDBClientID) = '') or (Trim(PrgSetup.IGDBClientSecret) = '') then begin
    LogInfo('IGDB.EnsureToken: client id or secret not set');
    Exit;
  end;
  Form := 'client_id=' + TNetEncoding.URL.Encode(Trim(PrgSetup.IGDBClientID))
    + '&client_secret=' + TNetEncoding.URL.Encode(Trim(PrgSetup.IGDBClientSecret))
    + '&grant_type=client_credentials';
  if not PostBody(IGDBTokenURL, Form, 'application/x-www-form-urlencoded', nil, Body, Status) then Exit;
  JSONVal := TJSONObject.ParseJSONValue(Body);
  if not (JSONVal is TJSONObject) then begin
    JSONVal.Free;
    Exit;
  end;
  Root := TJSONObject(JSONVal);
  try
    V := Root.Values['access_token'];
    if V = nil then Exit;
    Token := V.Value;
    V := Root.Values['expires_in'];
    if (V = nil) or not TryStrToInt64(V.Value, ExpiresIn) or (ExpiresIn <= 0) or (Token = '') then Exit;
    IGDBAccessToken := Token;
    IGDBTokenExpiresAt := DateTimeToUnix(Now, True) + ExpiresIn;
    Result := True;
  finally
    Root.Free;
  end;
end;

function TIGDBDataReader.ApicalypseQuote(const S: String): String;
var
  I: Integer;
  C: Char;
begin
  Result := '';
  for I := 1 to Length(S) do begin
    C := S[I];
    if (C = #10) or (C = #13) then Continue;
    if (C = '\') or (C = '"') then Result := Result + '\';
    Result := Result + C;
  end;
end;

function TIGDBDataReader.ImageURL(const Raw, Size: String): String;
begin
  Result := Trim(Raw);
  if Result = '' then Exit;
  if Copy(Result, 1, 2) = '//' then
    Result := 'https:' + Result
  else if Pos('://', Result) = 0 then
    Result := 'https://' + Result;
  Result := StringReplace(Result, '/t_thumb/', '/' + Size + '/', [rfReplaceAll]);
end;

function TIGDBDataReader.YearFromUnix(const S: String): String;
var
  TS: Int64;
begin
  Result := '';
  if not TryStrToInt64(Trim(S), TS) or (TS <= 0) then Exit;
  Result := IntToStr(YearOf(UnixToDateTime(TS, True)));
end;

function TIGDBDataReader.JoinNames(const Arr: TJSONArray; const Role: String): String;
var
  I: Integer;
  Item, Company: TJSONObject;
  V: TJSONValue;
  Name: String;
  function Add(const Dest, Piece: String): String;
  begin
    if Piece = '' then Exit(Dest);
    if Dest = '' then Exit(Piece);
    Result := Dest + '; ' + Piece;
  end;
begin
  Result := '';
  if Arr = nil then Exit;
  for I := 0 to Arr.Count - 1 do begin
    if not (Arr.Items[I] is TJSONObject) then Continue;
    Item := TJSONObject(Arr.Items[I]);
    if Role <> '' then begin
      V := Item.Values[Role];
      if (V = nil) or not SameText(V.Value, 'true') then Continue;
      V := Item.Values['company'];
      if not (V is TJSONObject) then Continue;
      Company := TJSONObject(V);
      V := Company.Values['name'];
      if V = nil then Continue;
      Name := V.Value;
    end else begin
      V := Item.Values['name'];
      if V = nil then Continue;
      Name := V.Value;
    end;
    Result := Add(Result, Name);
  end;
end;

procedure TIGDBDataReader.ParseImages(const GameObj: TJSONObject; const Id: String);
var
  V: TJSONValue;
  Cover: TJSONObject;
  Shots: TJSONArray;
  URLs, One: String;
  I: Integer;
  procedure AddURL(const U: String);
  begin
    if U = '' then Exit;
    if URLs <> '' then URLs := URLs + '$';
    URLs := URLs + U;
  end;
begin
  URLs := '';
  V := GameObj.Values['cover'];
  if V is TJSONObject then begin
    Cover := TJSONObject(V);
    V := Cover.Values['url'];
    if V <> nil then AddURL(ImageURL(V.Value, 't_cover_big'));
  end;
  V := GameObj.Values['screenshots'];
  if V is TJSONArray then begin
    Shots := TJSONArray(V);
    for I := 0 to Shots.Count - 1 do begin
      if not (Shots.Items[I] is TJSONObject) then Continue;
      V := TJSONObject(Shots.Items[I]).Values['url'];
      if V = nil then Continue;
      One := ImageURL(V.Value, 't_screenshot_big');
      AddURL(One);
    end;
  end;
  FCoverURLs.Values[Id] := URLs;
end;

function TIGDBDataReader.GetListURL(const all: Boolean): String;
begin
  Result := 'https://www.igdb.com/search?type=1&q=%s';
end;

function TIGDBDataReader.ReadList(const ASearchString: String): Boolean;
var
  Body, Query, Title, IdStr: String;
  Root: TJSONValue;
  Games: TJSONArray;
  GameObj: TJSONObject;
  I: Integer;
  V: TJSONValue;
begin
  FGameNames.Clear;
  FGameURLs.Clear;
  FLastListRequest := '';
  Result := False;
  if Trim(ASearchString) = '' then Exit;

  Query := 'fields id,name; search "' + ApicalypseQuote(ASearchString) + '"; ';
  if not PrgSetup.DataReaderAllPlatforms then
    Query := Query + 'where platforms = (' + IntToStr(IGDBPlatformDOS) + '); ';
  Query := Query + 'limit 20;';

  if not PostIGDB(Query, Body) then Exit;

  Root := TJSONObject.ParseJSONValue(Body);
  if not (Root is TJSONArray) then begin
    Root.Free;
    Exit;
  end;
  Games := TJSONArray(Root);
  try
    for I := 0 to Games.Count - 1 do begin
      if not (Games.Items[I] is TJSONObject) then Continue;
      GameObj := TJSONObject(Games.Items[I]);
      Title := '';
      IdStr := '';
      V := GameObj.Values['name'];
      if V <> nil then Title := V.Value;
      V := GameObj.Values['id'];
      if V <> nil then IdStr := V.Value;
      if (Title <> '') and (IdStr <> '') then begin
        FGameNames.Add(Title);
        FGameURLs.Add(IdStr);
      end;
    end;
    FLastListRequest := Query;
    Result := True;
  finally
    Games.Free;
  end;
end;

function TIGDBDataReader.GetGameData(const Nr: Integer; out Meta: TGameMetadata): Boolean;
var
  Id, Body, Query, Notes, Year, Genre, Developer, Publisher, CoverId: String;
  Root: TJSONValue;
  Games: TJSONArray;
  GameObj: TJSONObject;
  V: TJSONValue;
begin
  Result := False;
  Meta := nil;
  if (Nr < 0) or (Nr >= FGameURLs.Count) then Exit;
  Id := FGameURLs[Nr];
  if Id = '' then Exit;

  Query := 'fields summary,first_release_date,genres.name,'
    + 'involved_companies.company.name,involved_companies.developer,involved_companies.publisher,'
    + 'cover.url,screenshots.url; where id = ' + Id + ';';

  if not PostIGDB(Query, Body) then Exit;

  Root := TJSONObject.ParseJSONValue(Body);
  if not (Root is TJSONArray) then begin
    Root.Free;
    Exit;
  end;
  Games := TJSONArray(Root);
  try
    if Games.Count = 0 then Exit;
    if not (Games.Items[0] is TJSONObject) then Exit;
    GameObj := TJSONObject(Games.Items[0]);
    Notes := '';
    Year := '';
    Genre := '';
    Developer := '';
    Publisher := '';
    V := GameObj.Values['summary'];
    if V <> nil then Notes := V.Value;
    V := GameObj.Values['first_release_date'];
    if V <> nil then Year := YearFromUnix(V.Value);
    V := GameObj.Values['genres'];
    if V is TJSONArray then Genre := JoinNames(TJSONArray(V), '');
    V := GameObj.Values['involved_companies'];
    if V is TJSONArray then begin
      Developer := JoinNames(TJSONArray(V), 'developer');
      Publisher := JoinNames(TJSONArray(V), 'publisher');
    end;
    ParseImages(GameObj, Id);
    if FCoverURLs.Values[Id] <> '' then CoverId := Id else CoverId := '';
    Meta := TGameMetadata.Create(Genre, Developer, Publisher, Year, Notes, CoverId);
    Result := True;
  finally
    Games.Free;
  end;
end;

function TIGDBDataReader.GetGameCover(const CoverPageURL: String; var ImageURL: String; const MaxImages: Integer): Boolean;
var
  S, URL: String;
  I, Count: Integer;
begin
  ImageURL := '';
  Result := False;
  if Trim(CoverPageURL) = '' then Exit;
  S := FCoverURLs.Values[Trim(CoverPageURL)];
  Count := 0;
  while (S <> '') and (Count < MaxImages) do begin
    I := Pos('$', S);
    if I > 0 then begin
      URL := Copy(S, 1, I - 1);
      S := Copy(S, I + 1, MaxInt);
    end else begin
      URL := S;
      S := '';
    end;
    if URL = '' then Continue;
    if ImageURL <> '' then ImageURL := ImageURL + '$';
    ImageURL := ImageURL + URL;
    Inc(Count);
  end;
  Result := ImageURL <> '';
end;

end.
