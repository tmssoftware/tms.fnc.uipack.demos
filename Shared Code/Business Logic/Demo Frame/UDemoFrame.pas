unit UDemoFrame;

{ The frame every UI Pack demo shares, through form inheritance: a demo's form class descends from TDemoFrameForm and
  its form file starts with "inherited". The frame holds

    the window: 1100 x 700 at 96 DPI, centred, a theme manager on Fluent Light that follows the system;
    the header: the family crumb (DemoCrumb, "UI Pack / <family>[ / <group>]", its parts open the README index), the
      title (DemoTitle), one line of description (DemoDescription), "About this demo" and the theme switch: the
      theme family (in the theme panel of the FNC Showcase, UDemoThemes) and Light / Dark / Auto
      (ThemeModeSelector);
    the settings panel on the left (SettingsPanel, 260 wide) with the last action at its bottom (ShowLastAction);
    the content area for the subject of the demo (DemoContent);
    the About pane over the right of the content: the demo's README with the other demos of its family.

  A demo sets in its form file the caption, the texts of DemoCrumb, DemoTitle and DemoDescription, its settings as
  children of SettingsPanel and its subject as children of DemoContent. Its code handles its own events and calls
  ShowLastAction. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Types, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCTheme, VCL.TMSFNCThemeSelector, VCL.TMSFNCPopup,
  VCL.TMSFNCCardPanel, VCL.TMSFNCSegmentedControl;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCTheme, FMX.TMSFNCThemeSelector, FMX.TMSFNCPopup,
  FMX.TMSFNCCardPanel, FMX.TMSFNCSegmentedControl;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, Types, WEBLib.Controls, WEBLib.Forms, WEBLib.REST,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCTheme, WEBLib.TMSFNCThemeSelector,
  WEBLib.TMSFNCPopup, WEBLib.TMSFNCCardPanel, WEBLib.TMSFNCSegmentedControl;
  {$ENDIF}

type
  {$IFDEF WEBLIB}
  TDemoFrameBase = TWebForm;
  {$ELSE}
  TDemoFrameBase = TForm;
  {$ENDIF}

  TDemoFrameForm = class(TDemoFrameBase)
    ThemeManager: TTMSFNCThemeManager;
    DemoHeader: TTMSFNCPanel;
    ThemeModeSelector: TTMSFNCThemeSelector;
    ThemeFamilyButton: TTMSFNCButton;
    AboutButton: TTMSFNCButton;
    DemoTexts: TTMSFNCPanel;
    DemoCrumb: TTMSFNCHTMLText;
    DemoTitle: TTMSFNCHTMLText;
    DemoDescription: TTMSFNCHTMLText;
    SettingsPanel: TTMSFNCPanel;
    LastActionPanel: TTMSFNCPanel;
    LastActionLine: TTMSFNCPanel;
    LastActionCaption: TTMSFNCHTMLText;
    LastActionText: TTMSFNCHTMLText;
    DemoContent: TTMSFNCPanel;
    AboutPane: TTMSFNCPanel;
    AboutHeader: TTMSFNCPanel;
    AboutCloseButton: TTMSFNCButton;
    AboutTitle: TTMSFNCHTMLText;
    AboutText: TTMSFNCHTMLText;
    ThemePopup: TTMSFNCPopup;
    ThemePanel: TTMSFNCCardPanel;
    ThemePanelContent: TTMSFNCPanel;
    ThemeFamilySegmented: TTMSFNCSegmentedControl;
    procedure AboutButtonClick(Sender: TObject);
    procedure AboutCloseButtonClick(Sender: TObject);
    procedure ThemeFamilyButtonClick(Sender: TObject);
    procedure ThemeFamilySegmentedChange(Sender: TObject);
    procedure ThemePopupPopup(Sender: TObject);
    procedure LinkClick(Sender: TObject; AAnchor: string);
  private
    FCrumb: string;
    FLinks: TStringList;
    FReadmeLoaded: Boolean;
    FSyncing: Boolean;
    {$IFNDEF WEBLIB}
    function AddLink(const AFile: string): string;
    {$ENDIF}
    function IndexLink: string;
    function ReadmeHTML(const AText: string): string;
    procedure ShowCrumb;
    procedure ShowThemeFamilyName;
    procedure ShowAbout(AVisible: Boolean);
    procedure LoadReadme;
    procedure ReadmeLoaded(const AText: string);
    {$IFDEF WEBLIB}
    procedure ReadmeResponse(Sender: TObject; AResponse: string);
    {$ENDIF}
  protected
    procedure DoShow; override;
  public
    destructor Destroy; override;
    { the line at the bottom of the settings panel: what the user did last, e.g. 'Gain: +6.0 dB (mouse wheel)' }
    procedure ShowLastAction(const AText: string);
  end;

implementation

{$IFDEF FMX}
{$R *.fmx}
{$ENDIF}
{$IFDEF VCL}
{$R *.dfm}
{$ENDIF}
{$IFDEF WEBLIB}
{$R *.dfm}
{$ENDIF}

uses
  {$IFDEF VCL}
  System.IOUtils, System.NetEncoding, VCL.TMSFNCUtils,
  {$ENDIF}
  {$IFDEF FMX}
  System.IOUtils, System.NetEncoding, FMX.TMSFNCUtils,
  {$ENDIF}
  UDemoThemes;

const
  { the README of a demo is in the folder of its project; the README index is at the root of the repository, the
    folder that holds Shared Code }
  ReadmeFile = 'README.md';
  {$IFNDEF WEBLIB}
  RepositoryMarker = 'Shared Code';
  {$ENDIF}
  CrumbSeparator = ' / ';
  CrumbArrow = ' '#$203A' ';
  DropDownMark = ' '#$25BE;
  { the anchor of the crumb on WEB, where the demo's own README is the only one deployed }
  AboutAnchor = 'about';
  SiblingSeparator = ', ';

resourcestring
  sNoReadme = 'This demo has no README next to its project.';
  sFamily = '%s family';
  sThisDemo = 'this demo';
  {$IFNDEF WEBLIB}
  sOpenReadme = 'Open the README';
  {$ENDIF}

function Plain(const AText: string): string;
begin
  Result := StringReplace(AText, '&', '&amp;', [rfReplaceAll]);
  Result := StringReplace(Result, '<', '&lt;', [rfReplaceAll]);
  Result := StringReplace(Result, '>', '&gt;', [rfReplaceAll]);
end;

{ a line of the README without its markdown marks for code and bold }
function PlainLine(const AText: string): string;
begin
  Result := StringReplace(Plain(AText), '`', '', [rfReplaceAll]);
  Result := StringReplace(Result, '**', '', [rfReplaceAll]);
end;

function StartsWith(const AText, APrefix: string): Boolean;
begin
  Result := Copy(AText, 1, Length(APrefix)) = APrefix;
end;

{$IFNDEF WEBLIB}
{ the first folder from the application's folder up that holds AName (a file or a folder); '' when none does }
function FolderWith(const AName: string): string;
var
  dir, up: string;
begin
  dir := ExcludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0)));
  while dir <> '' do
  begin
    if FileExists(TPath.Combine(dir, AName)) or DirectoryExists(TPath.Combine(dir, AName)) then
      Exit(dir);
    up := ExcludeTrailingPathDelimiter(ExtractFilePath(dir));
    if up = dir then
      Break;
    dir := up;
  end;
  Result := '';
end;
{$ENDIF}

{ TDemoFrameForm }

destructor TDemoFrameForm.Destroy;
begin
  FLinks.Free;
  inherited;
end;

procedure TDemoFrameForm.DoShow;
begin
  inherited;
  if FCrumb = '' then
  begin
    FCrumb := DemoCrumb.Text;
    ShowCrumb;
  end;
  ShowThemeFamilyName;
end;

procedure TDemoFrameForm.ShowLastAction(const AText: string);
begin
  LastActionText.Text := Plain(AText);
end;

{$IFNDEF WEBLIB}
{ an anchor for a file the user can open: its index in the list of links }
function TDemoFrameForm.AddLink(const AFile: string): string;
begin
  if not Assigned(FLinks) then
    FLinks := TStringList.Create;
  Result := IntToStr(FLinks.Add(AFile));
end;
{$ENDIF}

function TDemoFrameForm.IndexLink: string;
{$IFNDEF WEBLIB}
var
  root: string;
{$ENDIF}
begin
  {$IFDEF WEBLIB}
  Result := AboutAnchor;
  {$ELSE}
  Result := '';
  root := FolderWith(RepositoryMarker);
  if root <> '' then
    Result := AddLink(TPath.Combine(root, ReadmeFile));
  {$ENDIF}
end;

{ every part of the crumb opens the README index }
procedure TDemoFrameForm.ShowCrumb;
var
  s, part, link, html: string;
  p: Integer;
begin
  link := IndexLink;
  s := FCrumb;
  html := '';
  while s <> '' do
  begin
    p := Pos(CrumbSeparator, s);
    if p = 0 then
      p := Length(s) + 1;
    part := Plain(Copy(s, 1, p - 1));
    Delete(s, 1, p + Length(CrumbSeparator) - 1);
    if html <> '' then
      html := html + CrumbArrow;
    if link <> '' then
      html := html + '<a href="' + link + '">' + part + '</a>'
    else
      html := html + part;
  end;
  DemoCrumb.Text := html;
end;

procedure TDemoFrameForm.LinkClick(Sender: TObject; AAnchor: string);
{$IFNDEF WEBLIB}
var
  I: Integer;
{$ENDIF}
begin
  if AAnchor = AboutAnchor then
  begin
    ShowAbout(True);
    Exit;
  end;
  {$IFNDEF WEBLIB}
  I := StrToIntDef(AAnchor, -1);
  if Assigned(FLinks) and (I >= 0) and (I < FLinks.Count) then
    TTMSFNCUtils.OpenFile(FLinks[I]);
  {$ENDIF}
end;

{ theme }

procedure TDemoFrameForm.ShowThemeFamilyName;
var
  I: Integer;
begin
  I := CurrentThemeFamily;
  if I >= 0 then
    ThemeFamilyButton.Text := ThemeFamilies[I] + DropDownMark;
end;

procedure TDemoFrameForm.ThemeFamilyButtonClick(Sender: TObject);
begin
  PopupUnder(ThemePopup, ThemeFamilyButton);
end;

procedure TDemoFrameForm.ThemePopupPopup(Sender: TObject);
begin
  FSyncing := True;
  try
    ShowThemeFamily(ThemeFamilySegmented);
  finally
    FSyncing := False;
  end;
end;

procedure TDemoFrameForm.ThemeFamilySegmentedChange(Sender: TObject);
begin
  if FSyncing then
    Exit;
  ApplyThemeFamily(ThemeManager, ThemeFamilySegmented.ItemIndex);
  ShowThemeFamilyName;
  ThemePopup.IsOpen := False;
end;

{ About this demo }

procedure TDemoFrameForm.AboutButtonClick(Sender: TObject);
begin
  ShowAbout(not AboutPane.Visible);
end;

procedure TDemoFrameForm.AboutCloseButtonClick(Sender: TObject);
begin
  ShowAbout(False);
end;

procedure TDemoFrameForm.ShowAbout(AVisible: Boolean);
begin
  AboutPane.Visible := AVisible;
  if not AVisible then
    Exit;
  AboutPane.BringToFront;
  LoadReadme;
end;

procedure TDemoFrameForm.LoadReadme;
{$IFDEF WEBLIB}
var
  r: TWebHttpRequest;
{$ELSE}
var
  dir: string;
{$ENDIF}
begin
  if FReadmeLoaded then
    Exit;
  FReadmeLoaded := True;
  {$IFDEF WEBLIB}
  { the README is deployed next to the page }
  r := TWebHttpRequest.Create(Self);
  r.URL := ReadmeFile;
  r.OnResponse := ReadmeResponse;
  r.Execute;
  {$ELSE}
  dir := FolderWith(ReadmeFile);
  if dir <> '' then
    ReadmeLoaded(TFile.ReadAllText(TPath.Combine(dir, ReadmeFile), TEncoding.UTF8))
  else
    ReadmeLoaded('');
  {$ENDIF}
end;

{$IFDEF WEBLIB}
procedure TDemoFrameForm.ReadmeResponse(Sender: TObject; AResponse: string);
begin
  ReadmeLoaded(AResponse);
end;
{$ENDIF}

procedure TDemoFrameForm.ReadmeLoaded(const AText: string);
begin
  if Trim(AText) = '' then
    AboutText.Text := Plain(sNoReadme)
  else
    AboutText.Text := ReadmeHTML(AText);
end;

{ the README as HTML: its description, the controls it uses and the demos of its family (this one among them, the
  others open their README); its title and crumb are in the header already }
function TDemoFrameForm.ReadmeHTML(const AText: string): string;
var
  lines: TStringList;
  I, p: Integer;
  line, name, html, gap, title: string;
  {$IFNDEF WEBLIB}
  dir, link: string;
  {$ENDIF}
  inFamily, shown, listed: Boolean;

  procedure Add(const AHTML: string);
  begin
    if html <> '' then
      html := html + gap;
    html := html + AHTML;
    gap := '<br>';
  end;

  { the family on a few wrapped lines, so a large family fits the pane }
  procedure AddSibling(const AHTML: string);
  begin
    if listed then
      gap := SiblingSeparator;
    Add(AHTML);
    listed := True;
  end;

  { this demo in the list of its family, in alphabetical order }
  procedure AddThis;
  begin
    AddSibling('<b>' + title + '</b> (' + sThisDemo + ')');
    shown := True;
  end;

  procedure EndFamily;
  begin
    if inFamily and not shown then
      AddThis;
    inFamily := False;
    listed := False;
  end;

begin
  {$IFNDEF WEBLIB}
  dir := FolderWith(ReadmeFile);
  {$ENDIF}
  title := Plain(DemoTitle.Text);
  html := '';
  gap := '';
  inFamily := False;
  shown := False;
  listed := False;
  lines := TStringList.Create;
  try
    lines.Text := AText;
    for I := 0 to lines.Count - 1 do
    begin
      line := Trim(lines[I]);
      { the title and the crumb are in the header }
      if StartsWith(line, '# ') or ((html = '') and StartsWith(line, '[')) then
        Continue;
      if line = '' then
      begin
        gap := '<br><br>';
        Continue;
      end;
      { "- [Name](path)", or "- Name (other repository)" without a link }
      if inFamily and StartsWith(line, '- ') then
      begin
        p := Pos('](', line);
        if StartsWith(line, '- [') and (p > 0) then
          name := Plain(Copy(line, 4, p - 4))
        else
          name := PlainLine(Copy(line, 3, MaxInt));
        if not shown and (CompareText(name, title) > 0) then
          AddThis;
        {$IFNDEF WEBLIB}
        if StartsWith(line, '- [') and (p > 0) then
        begin
          link := StringReplace(TNetEncoding.URL.Decode(Copy(line, p + 2, Length(line) - p - 2)), '/', PathDelim,
            [rfReplaceAll]);
          name := '<a href="' + AddLink(ExpandFileName(TPath.Combine(dir, link))) + '">' + name + '</a>';
        end;
        {$ENDIF}
        AddSibling(name);
        Continue;
      end;
      EndFamily;
      if StartsWith(line, '## ') then
      begin
        line := Copy(line, 4, MaxInt);
        { "## Same family: <family>" }
        p := Pos(':', line);
        inFamily := p > 0;
        if inFamily then
          line := Format(sFamily, [Trim(Copy(line, p + 1, MaxInt))]);
        gap := '<br><br>';
        Add('<b>' + PlainLine(line) + '</b>');
        Continue;
      end;
      Add(PlainLine(line));
    end;
    EndFamily;
  finally
    lines.Free;
  end;
  {$IFNDEF WEBLIB}
  if dir <> '' then
  begin
    gap := '<br><br>';
    Add('<a href="' + AddLink(TPath.Combine(dir, ReadmeFile)) + '">' + sOpenReadme + '</a>');
  end;
  {$ENDIF}
  Result := html;
end;

end.
