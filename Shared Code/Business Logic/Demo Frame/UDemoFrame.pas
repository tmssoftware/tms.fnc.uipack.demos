unit UDemoFrame;

{ The frame every UI Pack demo shares, through form inheritance: a demo's form class descends from TDemoFrameForm and
  its form file starts with "inherited". The frame holds

    the window: 1100 x 700 at 96 DPI, centred, a theme manager on Fluent Light that follows the system;
    the header: the family crumb (DemoCrumb, "UI Pack / <family>[ / <group>]", its parts open the README index), the
      title (DemoTitle), one line of description (DemoDescription), "About this demo" and the theme switch: the
      theme family (in the theme panel of the FNC Showcase, UDemoThemes) and Light / Dark / Auto
      (ThemeModeSelector);
    the settings panel on the left (SettingsPanel, 260 wide) with the last action at its bottom (ShowLastAction);
    the content area for the subject of the demo (DemoContent), with the card "The code" at its bottom (CodeCard) when
      CodeText holds lines;
    the About pane over the right of the content: the demo's README with the other demos of its family.

  A demo sets in its form file the caption, the texts of DemoCrumb, DemoTitle and DemoDescription, its settings as
  children of SettingsPanel, its subject as children of DemoContent and in the Text of CodeText the two or three lines of
  code that matter, as they stand in a unit (lines apart with #13#10, at most 100 characters each). Its code handles its
  own events and calls ShowLastAction.

  LCL has no theme manager: there the frame has no theme switch (ThemeManager, ThemeModeSelector, ThemeFamilyButton
  and the theme pop-up are left out of the class and of UDemoFrame.lfm) and no code card. }

interface

{$IFDEF LCL}
{$mode delphi}{$H+}
{ an event handler keeps the Sender of its event type, also when it does not use it }
{$WARN 5024 OFF}
{$ENDIF}

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Types, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCTheme, VCL.TMSFNCThemeSelector, VCL.TMSFNCPopup,
  VCL.TMSFNCCardPanel, VCL.TMSFNCSegmentedControl, VCL.TMSFNCScrollBox;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCTheme, FMX.TMSFNCThemeSelector, FMX.TMSFNCPopup,
  FMX.TMSFNCCardPanel, FMX.TMSFNCSegmentedControl, FMX.TMSFNCScrollBox, FMX.TMSFNCCheckBox,
  FMX.TMSFNCEdit;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, Types, WEBLib.Controls, WEBLib.Forms, WEBLib.REST,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCTheme, WEBLib.TMSFNCThemeSelector,
  WEBLib.TMSFNCPopup, WEBLib.TMSFNCCardPanel, WEBLib.TMSFNCSegmentedControl, WEBLib.TMSFNCScrollBox;
  {$ENDIF}

  {$IFDEF LCL}
  SysUtils, Classes, Controls, Forms,
  LCLTMSFNCTypes, LCLTMSFNCGraphicsTypes, LCLTMSFNCCustomControl, LCLTMSFNCPanel,
  LCLTMSFNCHTMLText, LCLTMSFNCButton;
  {$ENDIF}

type
  {$IFDEF WEBLIB}
  TDemoFrameBase = TWebForm;
  {$ELSE}
  TDemoFrameBase = TForm;
  {$ENDIF}

  TDemoFrameForm = class(TDemoFrameBase)
    DemoHeader: TTMSFNCPanel;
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
    {$IFNDEF LCL}
    CodeCard: TTMSFNCPanel;
    CodeCaption: TTMSFNCHTMLText;
    CodeBox: TTMSFNCPanel;
    CodeText: TTMSFNCHTMLText;
    {$ENDIF}
    AboutPane: TTMSFNCPanel;
    AboutHeader: TTMSFNCPanel;
    AboutCloseButton: TTMSFNCButton;
    AboutTitle: TTMSFNCHTMLText;
    {$IFNDEF LCL}
    AboutScroll: TTMSFNCScrollBox;
    {$ENDIF}
    AboutText: TTMSFNCHTMLText;
    {$IFNDEF LCL}
    ThemeManager: TTMSFNCThemeManager;
    ThemeModeSelector: TTMSFNCThemeSelector;
    ThemeFamilyButton: TTMSFNCButton;
    ThemePopup: TTMSFNCPopup;
    ThemePanel: TTMSFNCCardPanel;
    ThemePanelContent: TTMSFNCPanel;
    ThemeFamilySegmented: TTMSFNCSegmentedControl;
    {$ENDIF}
    procedure AboutButtonClick(Sender: TObject);
    procedure AboutCloseButtonClick(Sender: TObject);
    procedure LinkClick(Sender: TObject; AAnchor: string);
    {$IFNDEF LCL}
    procedure ThemeFamilyButtonClick(Sender: TObject);
    procedure ThemeFamilySegmentedChange(Sender: TObject);
    procedure ThemePopupPopup(Sender: TObject);
    {$ENDIF}
  private
    FCrumb: string;
    FLinks: TStringList;
    FReadmeLoaded: Boolean;
    {$IFNDEF LCL}
    FCodeShown: Boolean;
    FSyncing: Boolean;
    {$ENDIF}
    {$IFNDEF WEBLIB}
    function AddLink(const AFile: string): string;
    {$ENDIF}
    function IndexLink: string;
    function ReadmeHTML(const AText: string): string;
    procedure ShowCrumb;
    {$IFDEF FMX}
    procedure ShowPlatformShortcuts;
    {$ENDIF}
    {$IFNDEF LCL}
    procedure ShowCode;
    procedure CodeThemeChanged(Sender: TObject);
    procedure ShowThemeFamilyName;
    procedure ShowThemeFamilyWindow;
    {$ENDIF}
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
{$IFDEF LCL}
{$R *.lfm}
{$ENDIF}

uses
  {$IFDEF VCL}
  System.NetEncoding, VCL.TMSFNCUtils, VCL.TMSFNCLooks,
  {$ENDIF}
  {$IFDEF FMX}
  System.NetEncoding, FMX.TMSFNCUtils, FMX.TMSFNCLooks,
  {$ENDIF}
  {$IFDEF WEBLIB}
  WEBLib.TMSFNCLooks,
  {$ENDIF}
  {$IFDEF LCL}
  httpprotocol, LCLTMSFNCUtils;
  {$ELSE}
  UDemoThemes;
  {$ENDIF}

const
  { the README of a demo is in the folder of its project; the README index is at the root of the repository, the
    folder that holds Shared Code }
  ReadmeFile = 'README.md';
  {$IFNDEF WEBLIB}
  RepositoryMarker = 'Shared Code';
  {$ENDIF}
  CrumbSeparator = ' / ';
  { U+203A; LCL strings are UTF-8 }
  CrumbArrow = {$IFDEF LCL}' '#$E2#$80#$BA' '{$ELSE}' '#$203A' '{$ENDIF};
  {$IFNDEF LCL}
  DropDownMark = ' '#$25BE;
  GlassFamily = 'Glass';
  {$ENDIF}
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
{ file helpers that Delphi and Free Pascal share }
function JoinPath(const ADir, AName: string): string;
begin
  Result := IncludeTrailingPathDelimiter(ADir) + AName;
end;

function ReadTextFile(const AFile: string): string;
var
  l: TStringList;
begin
  l := TStringList.Create;
  try
    l.LoadFromFile(AFile, TEncoding.UTF8);
    Result := l.Text;
  finally
    l.Free;
  end;
end;

function DecodeURL(const AText: string): string;
begin
  {$IFDEF LCL}
  Result := HTTPDecode(AText);
  {$ELSE}
  Result := TNetEncoding.URL.Decode(AText);
  {$ENDIF}
end;

{ the first folder from the application's folder up that holds AName (a file or a folder); '' when none does }
function FolderWith(const AName: string): string;
var
  dir, up: string;
begin
  dir := ExcludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0)));
  while dir <> '' do
  begin
    if FileExists(JoinPath(dir, AName)) or DirectoryExists(JoinPath(dir, AName)) then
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
  {$IFNDEF LCL}
  if FCodeShown then
    TTMSFNCTheme.RemoveChangeListener({$IFDEF WEBLIB}@{$ENDIF}CodeThemeChanged);
  {$ENDIF}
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
    {$IFDEF FMX}
    ShowPlatformShortcuts;
    {$ENDIF}
  end;
  {$IFNDEF LCL}
  if not FCodeShown and (CodeText.Text <> '') then
    ShowCode;
  ShowThemeFamilyName;
  ShowThemeFamilyWindow;
  {$ENDIF}
end;

{$IFDEF FMX}
{ the shortcuts the texts of the demo name (Ctrl+K, Alt+F) in the key names of the platform (macOS: Command, Option) }
procedure TDemoFrameForm.ShowPlatformShortcuts;
var
  I: Integer;
  c: TComponent;
begin
  for I := 0 to ComponentCount - 1 do
  begin
    c := Components[I];
    if c is TTMSFNCHTMLText then
      TTMSFNCHTMLText(c).Text := TTMSFNCUtils.PlatformShortcutText(TTMSFNCHTMLText(c).Text)
    else if c is TTMSFNCCheckBox then
      TTMSFNCCheckBox(c).Text := TTMSFNCUtils.PlatformShortcutText(TTMSFNCCheckBox(c).Text)
    else if c is TTMSFNCEdit then
      TTMSFNCEdit(c).TextPrompt := TTMSFNCUtils.PlatformShortcutText(TTMSFNCEdit(c).TextPrompt);
  end;
end;
{$ENDIF}

procedure TDemoFrameForm.ShowLastAction(const AText: string);
var
  heading: Integer;
begin
  { the panel is its heading plus the text, which takes as many lines as it needs }
  heading := Round(LastActionPanel.Height - LastActionText.Height);
  LastActionText.Text := Plain(AText);
  LastActionPanel.Height := heading + LastActionText.Height;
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
    Result := AddLink(JoinPath(root, ReadmeFile));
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

{$IFNDEF LCL}
{ the code }

{ the card "The code" with the lines of CodeText, their spaces and line ends kept, under everything else in DemoContent }
procedure TDemoFrameForm.ShowCode;
var
  html: string;
begin
  html := StringReplace(Plain(CodeText.Text), ' ', '&nbsp;', [rfReplaceAll]);
  html := StringReplace(html, #13, '', [rfReplaceAll]);
  CodeText.Text := StringReplace(html, #10, '<br>', [rfReplaceAll]);
  CodeText.Font.Name := TTMSFNCThemeDefaults.CodeFontFamily;
  CodeCard.{$IFDEF FMX}Position.Y{$ELSE}Top{$ENDIF} := DemoContent.Height;
  CodeCard.Visible := True;
  TTMSFNCTheme.AddChangeListener({$IFDEF WEBLIB}@{$ENDIF}CodeThemeChanged);
  FCodeShown := True;
  CodeThemeChanged(nil);
end;

procedure TDemoFrameForm.CodeThemeChanged(Sender: TObject);
var
  t: TTMSFNCResolvedTheme;
begin
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if Assigned(t) then
    CodeBox.Fill.Color := t[ttSurfaceAlt];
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

{ the Glass family shows its glass in the window too (the backdrop of the theme, wbdAuto); the other families keep the
  window as it is }
procedure TDemoFrameForm.ShowThemeFamilyWindow;
begin
  if SameText(TTMSFNCTheme.ThemeFamily(TTMSFNCTheme.Current), GlassFamily) then
    ThemeManager.WindowBackdrop := wbdAuto
  else
    ThemeManager.WindowBackdrop := wbdNone;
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
  ShowThemeFamilyWindow;
  ThemePopup.IsOpen := False;
end;
{$ENDIF}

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
  {$IFDEF WEBLIB}
  { the anchors of a page move the pane by the whole size of the page: it takes the right edge of the content }
  AboutPane.Anchors := [];
  AboutPane.SetBounds(DemoContent.Left + DemoContent.Width - AboutPane.Width, DemoContent.Top, AboutPane.Width,
    DemoContent.Height);
  {$ENDIF}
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
    ReadmeLoaded(ReadTextFile(JoinPath(dir, ReadmeFile)))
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
  {$IFNDEF LCL}
  { the text is as high as its lines need: the box scrolls to the end of it }
  AboutScroll.UpdateContent;
  {$ENDIF}
end;

{ the README as HTML: its description, the controls it uses and the demos of its family (this one among them, the
  others open their README); its title and crumb are in the header already }
function TDemoFrameForm.ReadmeHTML(const AText: string): string;
var
  lines: TStringList;
  I, p: Integer;
  { no local named like a member of the form (Name): Free Pascal takes it for a duplicate }
  line, entry, html, gap, title: string;
  {$IFNDEF WEBLIB}
  dir: string;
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

  { the text of a markdown link; on desktop a link that opens its file }
  function LinkTo(const AText, ATarget: string): string;
  {$IFNDEF WEBLIB}
  var
    target: string;
  {$ENDIF}
  begin
    Result := Plain(AText);
    {$IFNDEF WEBLIB}
    target := ATarget;
    if Pos('#', target) > 0 then
      target := Copy(target, 1, Pos('#', target) - 1);
    target := StringReplace(DecodeURL(target), '/', PathDelim, [rfReplaceAll]);
    Result := '<a href="' + AddLink(ExpandFileName(JoinPath(dir, target))) + '">' + Result + '</a>';
    {$ENDIF}
  end;

  { a line with its markdown links as LinkTo gives them, so no link target shows (a path does not wrap) }
  function LinkedLine(const ALine: string): string;
  var
    rest, tail: string;
    s, m, e: Integer;
  begin
    Result := '';
    rest := ALine;
    s := Pos('[', rest);
    m := Pos('](', rest);
    while (s > 0) and (m > s) do
    begin
      tail := Copy(rest, m + 2, MaxInt);
      e := Pos(')', tail);
      if e = 0 then
        Break;
      Result := Result + PlainLine(Copy(rest, 1, s - 1)) + LinkTo(Copy(rest, s + 1, m - s - 1), Copy(tail, 1, e - 1));
      rest := Copy(tail, e + 1, MaxInt);
      s := Pos('[', rest);
      m := Pos('](', rest);
    end;
    Result := Result + PlainLine(rest);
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
          entry := Plain(Copy(line, 4, p - 4))
        else
          entry := PlainLine(Copy(line, 3, MaxInt));
        if not shown and (CompareText(entry, title) > 0) then
          AddThis;
        AddSibling(LinkedLine(Copy(line, 3, MaxInt)));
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
      { a list item of another section ("Also see") is a line of its own }
      if StartsWith(line, '- ') then
        line := Copy(line, 3, MaxInt);
      Add(LinkedLine(line));
    end;
    EndFamily;
  finally
    lines.Free;
  end;
  {$IFNDEF WEBLIB}
  if dir <> '' then
  begin
    gap := '<br><br>';
    Add('<a href="' + AddLink(JoinPath(dir, ReadmeFile)) + '">' + sOpenReadme + '</a>');
  end;
  {$ENDIF}
  Result := html;
end;

end.
