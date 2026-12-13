unit DataReaderFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons, DataReaderBaseUnit, Vcl.Mask;

type
  TDataReaderForm = class(TForm)
    GameNameEdit: TLabeledEdit;
    SearchButton: TBitBtn;
    SearchResultsLabel: TLabel;
    ListBox: TListBox;
    GameDataBox: TGroupBox;
    InsertButton: TBitBtn;
    CancelButton: TBitBtn;
    GenreCheckBox: TCheckBox;
    DeveloperCheckBox: TCheckBox;
    PublisherCheckBox: TCheckBox;
    YearCheckBox: TCheckBox;
    DownloadCoverCheckBox: TCheckBox;
    GenreLabel: TLabel;
    DeveloperLabel: TLabel;
    PublisherLabel: TLabel;
    YearLabel: TLabel;
    SearchTypeCheckBox: TCheckBox;
    NameCheckBox: TCheckBox;
    NameLabel: TLabel;
    DownloadCoverAllCheckBox: TCheckBox;
    DescriptionCheckBox: TCheckBox;
    SourceLabel: TLabel;
    SourceComboBox: TComboBox;
    btnSetDataReaderAPIKey: TButton;
    TitleCheckBox: TCheckBox;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure SearchButtonClick(Sender: TObject);
    procedure ListBoxClick(Sender: TObject);
    procedure InsertButtonClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SearchTypeCheckBoxClick(Sender: TObject);
    procedure DownloadCoverCheckBoxClick(Sender: TObject);
    procedure SourceComboBoxChange(Sender: TObject);
    procedure btnSetDataReaderAPIKeyClick(Sender: TObject);
  private
    { Private-Deklarationen }
    GenreSt, DeveloperSt, PublisherSt, YearSt, CoverSt, NotesSt : TStringList;
    DataReader : TDataReader;
    ShowCompleted : Boolean;
  public
    { Public-Deklarationen }
    ConfigOK : Boolean;
    CaptureDir : String;
    Name, Title, Genre, Developer, Publisher, Year, Internet, Notes : String;
  end;

var
  DataReaderForm: TDataReaderForm;

Function ShowDataReaderDialog(const AOwner : TComponent; const AGameName : String; var Name, Title, Genre, Developer, Publisher, Year, Internet, Notes : String; const CaptureDir : String) : Boolean;

implementation

uses Math, LanguageSetupUnit, CommonHelpers, CommonTools, VistaToolsUnit,
     InternetDataWaitFormUnit, PrgSetupUnit, PrgConsts, IconLoaderUnit,
     GameDBToolsUnit, GameDBToolsHelpers, DataReaderTheGamesDBUnit,
     DataReaderIGDBUnit, DataReaderHelpers, DataReaderExoDOSUnit, DataReaderThreadsUnit;

{$R *.dfm}

procedure TDataReaderForm.FormCreate(Sender: TObject);
begin
  ShowCompleted:=False;
  GenreSt:=TStringList.Create;
  DeveloperSt:=TStringList.Create;
  PublisherSt:=TStringList.Create;
  YearSt:=TStringList.Create;
  CoverSt:=TStringList.Create;
  NotesSt:=TStringList.Create;

  {No config/network here. Active reader is created in SourceComboBoxChange.}
  DataReader:=nil;
  ConfigOK:=True;

  if PrgSetup.HasValidExoInstallation then
    SourceComboBox.Items.Add('eXoDOS ('+Trim(PrgSetup.ExoDOSDir)+')');
  SourceComboBox.Items.Add('IGDB (igdb.com)');
end;

procedure TDataReaderForm.FormShow(Sender: TObject);
Var S : String;
begin
  SetVistaFonts(self);
  Font.Charset:=CharsetNameToFontCharSet(LanguageSetup.CharsetName);

  IGDBResetToken;

  NameLabel.Font.Style:=[fsBold];
  GenreLabel.Font.Style:=[fsBold];
  DeveloperLabel.Font.Style:=[fsBold];
  PublisherLabel.Font.Style:=[fsBold];
  YearLabel.Font.Style:=[fsBold];
  NameLabel.Caption:='';
  GenreLabel.Caption:='';
  DeveloperLabel.Caption:='';
  PublisherLabel.Caption:='';
  YearLabel.Caption:='';

  Caption:=LanguageSetup.DataReader;
  SourceLabel.Caption:=LanguageSetup.DataReaderSource;
  btnSetDataReaderAPIKey.Caption:=LanguageSetup.DataReaderSetAPIKey;
  GameNameEdit.EditLabel.Caption:=LanguageSetup.GameName;
  SearchButton.Caption:=LanguageSetup.Search;
  SearchTypeCheckBox.Caption:=LanguageSetup.DataReaderSearchForDOSGames;
  SearchResultsLabel.Caption:=LanguageSetup.DataReaderSearchResults;
  GameDataBox.Caption:=LanguageSetup.DataReaderNoSearchResults;
  NameCheckBox.Caption:=LanguageSetup.ProfileNameFull;
  TitleCheckBox.Caption:=LanguageSetup.GameTitleFull;
  GenreCheckBox.Caption:=LanguageSetup.GameGenre;
  DeveloperCheckBox.Caption:=LanguageSetup.GameDeveloper;
  PublisherCheckBox.Caption:=LanguageSetup.GamePublisher;
  YearCheckBox.Caption:=LanguageSetup.GameYear;
  DownloadCoverCheckBox.Caption:=LanguageSetup.DataReaderCoverCheckbox;
  DownloadCoverAllCheckBox.Caption:=LanguageSetup.DataReaderCoverAllCheckbox;
  DescriptionCheckBox.Caption:=LanguageSetup.CaptureNotes;

  InsertButton.Caption:=LanguageSetup.DataReaderInsert;
  CancelButton.Caption:=LanguageSetup.Cancel;

  UserIconLoader.DialogImage(DI_FindFile,SearchButton);
  UserIconLoader.DialogImage(DI_OK,InsertButton);
  UserIconLoader.DialogImage(DI_Cancel,CancelButton);

  SourceComboBox.ItemIndex:=Min(SourceComboBox.Items.Count-1,Max(0,PrgSetup.DataReaderSource));
  SourceComboBoxChange(nil);

  SearchTypeCheckBox.Checked:=not PrgSetup.DataReaderAllPlatforms;

  {No auto-search on open — only when user clicks Search.}
  ListBoxClick(Sender);
  ShowCompleted:=True;

  S:=Trim(PrgSetup.DataReaderActiveSettings);
  While length(S)<9 do S:=S+'X';
  { Name: default on only for eXoDOS; Moby/TheGamesDB leave name unchecked. }
  NameCheckBox.Checked:=(DataReader is TExoDOSDataReader);
  TitleCheckBox.Checked:=(S[9]<>'-');
  GenreCheckBox.Checked:=(S[2]<>'-');
  DeveloperCheckBox.Checked:=(S[3]<>'-');
  PublisherCheckBox.Checked:=(S[4]<>'-');
  YearCheckBox.Checked:=(S[5]<>'-');
  DownloadCoverCheckBox.Checked:=(S[6]<>'-');
  DownloadCoverAllCheckBox.Enabled:=DownloadCoverCheckBox.Checked;
  DownloadCoverAllCheckBox.Checked:=(S[7]<>'-');
  DescriptionCheckBox.Checked:=(S[8]<>'-');

  SearchTypeCheckBox.Visible:=not (DataReader is TExoDOSDataReader);
end;

procedure TDataReaderForm.FormDestroy(Sender: TObject);
Var S : String;
begin
  PrgSetup.DataReaderSource:=SourceComboBox.ItemIndex;

  S:='';
  If NameCheckBox.Checked then S:=S+'X' else S:=S+'-';
  If GenreCheckBox.Checked then S:=S+'X' else S:=S+'-';
  If DeveloperCheckBox.Checked then S:=S+'X' else S:=S+'-';
  If PublisherCheckBox.Checked then S:=S+'X' else S:=S+'-';
  If YearCheckBox.Checked then S:=S+'X' else S:=S+'-';
  If DownloadCoverCheckBox.Checked then S:=S+'X' else S:=S+'-';
  If DownloadCoverAllCheckBox.Checked then S:=S+'X' else S:=S+'-';
  if DescriptionCheckBox.Checked then S:=S+'X' else S:=S+'-';
  If TitleCheckBox.Checked then S:=S+'X' else S:=S+'-';

  PrgSetup.DataReaderActiveSettings:=S;

  GenreSt.Free;
  DeveloperSt.Free;
  PublisherSt.Free;
  YearSt.Free;
  CoverSt.Free;
  NotesSt.Free;
  DataReader.Free;
end;

procedure TDataReaderForm.DownloadCoverCheckBoxClick(Sender: TObject);
begin
  DownloadCoverAllCheckBox.Enabled:=DownloadCoverCheckBox.Checked and DownloadCoverCheckBox.Enabled and (ListBox.ItemIndex>=0) and (Pos('$',CoverSt[ListBox.ItemIndex])>0);
end;

procedure TDataReaderForm.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  If Key<>VK_RETURN then exit;

  If GameNameEdit.Focused then begin
    SearchButtonClick(Sender);
  end else begin
    ModalResult:=mrOK;
    InsertButtonClick(Sender);
  end;
end;

procedure TDataReaderForm.SearchButtonClick(Sender: TObject);
Var I : Integer;
    O : TComponent;
    ListSuccess : Boolean;
begin
  ListBox.Items.Clear;
  GenreSt.Clear;
  DeveloperSt.Clear;
  PublisherSt.Clear;
  YearSt.Clear;
  CoverSt.Clear;
  NotesSt.Clear;

  try
    { TheGamesDB REST API requires ProgramSets/TheGamesDBAPIKey in DFendX.ini. }
    if (DataReader is TTheGamesDBDataReader) and (Trim(PrgSetup.TheGamesDBAPIKey)='') then begin
      MessageDlg(LanguageSetup.DataReaderAPIKeyMissing,mtError,[mbOK],0);
      exit;
    end;
    if (DataReader is TIGDBDataReader) and ((Trim(PrgSetup.IGDBClientID)='') or (Trim(PrgSetup.IGDBClientSecret)='')) then begin
      MessageDlg(LanguageSetup.DataReaderIGDBCredentialsMissing,mtError,[mbOK],0);
      exit;
    end;

    ListSuccess:=False;
    Enabled:=False;
    try
      If ShowCompleted then O:=self else O:=Owner;
      ListSuccess:=ShowDataReaderInternetListWaitDialog(O,DataReader,GameNameEdit.Text,LanguageSetup.DataReaderDownloadCaption,LanguageSetup.DataReaderDownloadInfo,LanguageSetup.DataReaderDownloadError);
    finally
      Enabled:=True;
    end;
    if not ListSuccess then begin
      ListBoxClick(Sender);
      exit;
    end;

    For I:=0 to DataReader.GameNames.Count-1 do begin
      ListBox.Items.Add(DataReader.GameNames[I]);
      GenreSt.Add('');
      DeveloperSt.Add('');
      PublisherSt.Add('');
      YearSt.Add('');
      CoverSt.Add('');
      NotesSt.Add('');
    end;
  finally
    If ListBox.Items.Count>0 then ListBox.ItemIndex:=0;
    ListBoxClick(Sender);
    If ListBox.Items.Count>0 then ActiveControl:=ListBox;
  end;
end;

procedure TDataReaderForm.SearchTypeCheckBoxClick(Sender: TObject);
begin
  PrgSetup.DataReaderAllPlatforms:=not SearchTypeCheckBox.Checked;
end;

procedure TDataReaderForm.SourceComboBoxChange(Sender: TObject);
var
  S: String;
begin
  if DataReader<>nil then FreeAndNil(DataReader);

  if SourceComboBox.ItemIndex>=0 then S:=SourceComboBox.Items[SourceComboBox.ItemIndex] else S:='';
  if Copy(S,1,4)='IGDB' then
    DataReader:=TIGDBDataReader.Create
  else if Copy(S,1,6)='eXoDOS' then
    DataReader:=TExoDOSDataReader.Create
  else
    DataReader:=TTheGamesDBDataReader.Create;

  ListBox.Items.Clear;
  GenreSt.Clear;
  DeveloperSt.Clear;
  PublisherSt.Clear;
  YearSt.Clear;
  CoverSt.Clear;
  NotesSt.Clear;

  GameDataBox.Caption:=LanguageSetup.DataReaderNoSearchResults;
  InsertButton.Enabled:=False;
  NameCheckBox.Enabled:=False;
  TitleCheckBox.Enabled:=False;
  NameLabel.Caption:='';
  GenreCheckBox.Enabled:=False;
  GenreLabel.Caption:='';
  DeveloperCheckBox.Enabled:=False;
  DeveloperLabel.Caption:='';
  PublisherCheckBox.Enabled:=False;
  PublisherLabel.Caption:='';
  YearCheckBox.Enabled:=False;
  YearLabel.Caption:='';
  DownloadCoverCheckBox.Enabled:=False;
  DownloadCoverAllCheckBox.Enabled:=False;
  DescriptionCheckBox.Enabled:=False;
  DescriptionCheckBox.Hint:='';

  SearchTypeCheckBox.Visible:=not (DataReader is TExoDOSDataReader);
  btnSetDataReaderAPIKey.Enabled:=not (DataReader is TExoDOSDataReader);
  { Name default on only for eXoDOS. }
  NameCheckBox.Checked:=(DataReader is TExoDOSDataReader);
end;

function AskIGDBCredentials(var ClientID, ClientSecret: String): Boolean;
var
  F: TForm;
  IDEdit, SecretEdit: TLabeledEdit;
  OKBtn, CancelBtn: TButton;
begin
  F:=TForm.CreateNew(nil);
  try
    SetVistaFonts(F);
    F.Font.Charset:=CharsetNameToFontCharSet(LanguageSetup.CharsetName);
    F.Caption:=LanguageSetup.DataReaderSetAPIKey;
    F.BorderStyle:=bsDialog;
    F.Position:=poScreenCenter;
    F.ClientWidth:=360;
    F.ClientHeight:=148;
    IDEdit:=TLabeledEdit.Create(F);
    IDEdit.Parent:=F;
    IDEdit.Left:=12;
    IDEdit.Top:=28;
    IDEdit.Width:=336;
    IDEdit.EditLabel.Caption:=LanguageSetup.DataReaderIGDBClientID;
    IDEdit.Text:=ClientID;
    SecretEdit:=TLabeledEdit.Create(F);
    SecretEdit.Parent:=F;
    SecretEdit.Left:=12;
    SecretEdit.Top:=76;
    SecretEdit.Width:=336;
    SecretEdit.EditLabel.Caption:=LanguageSetup.DataReaderIGDBClientSecret;
    SecretEdit.Text:=ClientSecret;
    SecretEdit.PasswordChar:='*';
    OKBtn:=TButton.Create(F);
    OKBtn.Parent:=F;
    OKBtn.Caption:=LanguageSetup.OK;
    OKBtn.ModalResult:=mrOK;
    OKBtn.Default:=True;
    OKBtn.SetBounds(196,112,75,25);
    CancelBtn:=TButton.Create(F);
    CancelBtn.Parent:=F;
    CancelBtn.Caption:=LanguageSetup.Cancel;
    CancelBtn.ModalResult:=mrCancel;
    CancelBtn.Cancel:=True;
    CancelBtn.SetBounds(276,112,75,25);
    Result:=F.ShowModal=mrOK;
    if Result then begin
      ClientID:=Trim(IDEdit.Text);
      ClientSecret:=Trim(SecretEdit.Text);
    end;
  finally
    F.Free;
  end;
end;

procedure TDataReaderForm.btnSetDataReaderAPIKeyClick(Sender: TObject);
Var S, ID, Secret: String;
begin
  if DataReader is TExoDOSDataReader then exit;
  if DataReader is TIGDBDataReader then begin
    ID:=PrgSetup.IGDBClientID;
    Secret:=PrgSetup.IGDBClientSecret;
    if not AskIGDBCredentials(ID,Secret) then exit;
    PrgSetup.IGDBClientID:=ID;
    PrgSetup.IGDBClientSecret:=Secret;
    PrgSetup.UpdateFile;
    IGDBResetToken;
    exit;
  end;
  S:='';
  If not InputQuery(LanguageSetup.DataReaderSetAPIKey,LanguageSetup.DataReaderSetAPIKeyPrompt,S) then exit;
  if DataReader is TTheGamesDBDataReader then begin
    PrgSetup.TheGamesDBAPIKey:=Trim(S);
    PrgSetup.UpdateFile;
  end;
end;

procedure TDataReaderForm.ListBoxClick(Sender: TObject);
Var DataReaderGameDataThread : TDataReaderGameDataThread;
    Nr : Integer;
    O : TComponent;
begin
  Nr:=ListBox.ItemIndex;
  If Nr<0 then begin
    GameDataBox.Caption:=LanguageSetup.DataReaderNoSearchResults;
    InsertButton.Enabled:=False;
    NameCheckBox.Enabled:=False;
    TitleCheckBox.Enabled:=False;
    GenreCheckBox.Enabled:=False;
    GenreLabel.Caption:='';
    DeveloperCheckBox.Enabled:=False;
    DeveloperLabel.Caption:='';
    PublisherCheckBox.Enabled:=False;
    PublisherLabel.Caption:='';
    YearCheckBox.Enabled:=False;
    YearLabel.Caption:='';
    DownloadCoverCheckBox.Enabled:=False;
    DownloadCoverAllCheckBox.Enabled:=False;
    DeveloperCheckBox.Enabled:=False;
    exit;
  end;

  If (Trim(GenreSt[Nr])='') and (Trim(DeveloperSt[Nr])='') and (Trim(PublisherSt[Nr])='') and (Trim(YearSt[Nr])='') and (Trim(CoverSt[Nr])='') and (Trim(NotesSt[Nr])='') then begin
    Enabled:=False;
    try
      If ShowCompleted then O:=self else O:=Owner;
      DataReaderGameDataThread:=ShowDataReaderInternetDataWaitDialog(O,DataReader,Nr,(DataReader is TTheGamesDBDataReader) or (DataReader is TIGDBDataReader),LanguageSetup.DataReaderDownloadCaption,LanguageSetup.DataReaderDownloadInfo,LanguageSetup.DataReaderDownloadError);
    finally
      Enabled:=True;
    end;
    If DataReaderGameDataThread<>nil then try
      if DataReaderGameDataThread.Meta<>nil then begin
        GenreSt[Nr]:=GetCustomGenreName(ProcessGenre(DataReaderGameDataThread.Meta.Genre));
        DeveloperSt[Nr]:=DataReaderGameDataThread.Meta.Developer;
        PublisherSt[Nr]:=DataReaderGameDataThread.Meta.Publisher;
        YearSt[Nr]:=DataReaderGameDataThread.Meta.Year;
        CoverSt[Nr]:=DataReaderGameDataThread.Meta.ImagePageURL;
        NotesSt[Nr]:=DecodeHTMLSymbols(DataReaderGameDataThread.Meta.Notes, LanguageSetup.CharsetHTMLTranslate);
      end;
    finally
      DataReaderGameDataThread.Free;
    end;
  end;

  GameDataBox.Caption:=ListBox.Items[Nr];
  if DataReader is TExoDOSDataReader then
    NameLabel.Caption:=ExoDOSTitleWithoutYear(ListBox.Items[Nr])
  else
    NameLabel.Caption:=ListBox.Items[Nr];
  NameCheckBox.Enabled:=True;
  TitleCheckBox.Enabled:=True;
  GenreCheckBox.Enabled:=(Trim(GenreSt[Nr])<>'');
  GenreLabel.Caption:=GenreSt[Nr];
  DeveloperCheckBox.Enabled:=(Trim(DeveloperSt[Nr])<>'');
  DeveloperLabel.Caption:=DeveloperSt[Nr];
  PublisherCheckBox.Enabled:=(Trim(PublisherSt[Nr])<>'');
  PublisherLabel.Caption:=PublisherSt[Nr];
  YearCheckBox.Enabled:=(Trim(YearSt[Nr])<>'');
  YearLabel.Caption:=YearSt[Nr];
  DownloadCoverCheckBox.Enabled:=(Trim(CoverSt[Nr])<>'') and (Trim(CaptureDir)<>'');
  If not DownloadCoverCheckBox.Enabled then DownloadCoverCheckBox.Checked:=False;
  DownloadCoverAllCheckBox.Enabled:=DownloadCoverCheckBox.Enabled and DownloadCoverCheckBox.Checked and (Pos('$',CoverSt[Nr])>0);
  DescriptionCheckBox.Enabled:=(Trim(NotesSt[Nr])<>'');
  DescriptionCheckBox.Hint:=BuildHint(NotesSt[Nr]);

  InsertButton.Enabled:=(Trim(GenreSt[Nr])<>'') or (Trim(DeveloperSt[Nr])<>'') or (Trim(PublisherSt[Nr])<>'') or (Trim(YearSt[Nr])<>'') or (Trim(CoverSt[Nr])<>'') or (Trim(NotesSt[Nr])<>'');
end;

procedure TDataReaderForm.InsertButtonClick(Sender: TObject);
Var S,T : String;
    I : Integer;
    DataReaderGameDataThread : TDataReaderGameDataThread;
    St : TStringList;
begin
  Name:='';
  Title:='';
  Genre:='';
  Developer:='';
  Publisher:='';
  Year:='';
  Notes:='';

  If NameCheckBox.Enabled and NameCheckBox.Checked then Name:=NameLabel.Caption;
  If TitleCheckBox.Enabled and TitleCheckBox.Checked then Title:=NameLabel.Caption;
  If GenreCheckBox.Enabled and GenreCheckBox.Checked then Genre:=GenreLabel.Caption;
  If DeveloperCheckBox.Enabled and DeveloperCheckBox.Checked then Developer:=DeveloperLabel.Caption;
  If PublisherCheckBox.Enabled and PublisherCheckBox.Checked then Publisher:=PublisherLabel.Caption;
  If YearCheckBox.Enabled and YearCheckBox.Checked then Year:=YearLabel.Caption;

  If DownloadCoverCheckBox.Enabled and DownloadCoverCheckBox.Checked and (CaptureDir<>'') then begin
    ForceDirectories(CaptureDir);
    If DownloadCoverAllCheckBox.Checked then begin
      {Get URLs of all images}
      if (DataReader is TTheGamesDBDataReader) or (DataReader is TIGDBDataReader) then begin
        S:=CoverSt[ListBox.ItemIndex];
      end else begin
        S:='';
        DataReaderGameDataThread:=ShowDataReaderInternetDataWaitDialog(self,DataReader,ListBox.ItemIndex,True,LanguageSetup.DataReaderDownloadCaption,LanguageSetup.DataReaderDownloadInfo,LanguageSetup.DataReaderDownloadError);
        If DataReaderGameDataThread<>nil then try
          if DataReaderGameDataThread.Meta<>nil then
            S:=DataReaderGameDataThread.Meta.ImagePageURL;
        finally
          DataReaderGameDataThread.Free;
        end;
      end;
      {Download all}
      St:=TStringList.Create;
      try
        I:=Pos('$',S); While I>0 do begin
          T:=Trim(Copy(S,1,I-1));
          S:=Trim(Copy(S,I+1,MaxInt));
          if T<>'' then St.Add(T);
          If not DownloadCoverAllCheckBox.Checked then break;
          I:=Pos('$',S);
        end;
        if S<>'' then St.Add(S);
        If St.Count>0 then ShowDataReaderInternetCoverWaitDialog(self,DataReader,St,CaptureDir,LanguageSetup.DataReaderDownloadCaption,LanguageSetup.DataReaderDownloadInfo,LanguageSetup.DataReaderDownloadError);
      finally
        St.Free;
      end;
    end else begin
      S:=CoverSt[ListBox.ItemIndex];
      {Download first}
      I:=Pos('$',S); If I>0 then S:=Trim(Copy(S,1,I-1));
      ShowDataReaderInternetCoverWaitDialog(self,DataReader,S,CaptureDir,LanguageSetup.DataReaderDownloadCaption,LanguageSetup.DataReaderDownloadInfo,LanguageSetup.DataReaderDownloadError);
    end;
  end;

  If DescriptionCheckBox.Enabled and DescriptionCheckBox.Checked then Notes:=NotesSt[ListBox.ItemIndex];
end;

{ global }

Function ShowDataReaderDialog(const AOwner : TComponent; const AGameName : String; var Name, Title, Genre, Developer, Publisher, Year, Internet, Notes : String; const CaptureDir : String) : Boolean;
begin
  DataReaderForm:=TDataReaderForm.Create(AOwner);
  try
    If not DataReaderForm.ConfigOk then begin result:=False; exit; end;
    DataReaderForm.GameNameEdit.Text:=AGameName;
    DataReaderForm.CaptureDir:=CaptureDir;
    result:=(DataReaderForm.ShowModal=mrOK);
    if result then begin
      Name:=DataReaderForm.Name;
      Title:=DataReaderForm.Title;
      Genre:=DataReaderForm.Genre;
      Developer:=DataReaderForm.Developer;
      Publisher:=DataReaderForm.Publisher;
      Year:=DataReaderForm.Year;
      Internet:=DataReaderForm.Internet;
      Notes:=DataReaderForm.Notes;
    end;
  finally
    DataReaderForm.Free;
  end;
end;

end.
