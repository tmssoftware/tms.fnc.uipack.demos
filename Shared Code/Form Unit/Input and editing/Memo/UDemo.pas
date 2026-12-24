unit UDemo;

{ TMS FNC UI Pack - Memo

  One code editor with its main features at once: Pascal syntax highlighting, find and replace, code completion with
  the demo's own items, breakpoints and bookmarks in the gutter and a debugger walk over the lines (start at the first
  breakpoint, step back and forward, go to the next breakpoint, stop). The settings switch the theme and the font. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCEdit,
  VCL.TMSFNCComboBox, VCL.TMSFNCWebBrowser, VCL.TMSFNCMemo,
  {$ENDIF}


  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCEdit,
  FMX.TMSFNCComboBox, FMX.TMSFNCWebBrowser, FMX.TMSFNCMemo,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton,
  WEBLib.TMSFNCEdit, WEBLib.TMSFNCComboBox, WEBLib.TMSFNCWebBrowser, WEBLib.TMSFNCMemo,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    FindCaption: TTMSFNCHTMLText;
    FindLabel: TTMSFNCHTMLText;
    FindEdit: TTMSFNCEdit;
    ReplaceLabel: TTMSFNCHTMLText;
    ReplaceEdit: TTMSFNCEdit;
    FindButton: TTMSFNCButton;
    ReplaceButton: TTMSFNCButton;
    LookCaption: TTMSFNCHTMLText;
    ThemeCombo: TTMSFNCComboBox;
    FontCombo: TTMSFNCComboBox;
    FontSizeCombo: TTMSFNCComboBox;
    DebugBar: TTMSFNCPanel;
    StartButton: TTMSFNCButton;
    StepBackButton: TTMSFNCButton;
    StepButton: TTMSFNCButton;
    NextBreakpointButton: TTMSFNCButton;
    StopButton: TTMSFNCButton;
    GutterHint: TTMSFNCHTMLText;
    Editor: TTMSFNCMemo;
    procedure FormCreate(Sender: TObject);
    procedure FindButtonClick(Sender: TObject);
    procedure ReplaceButtonClick(Sender: TObject);
    procedure LookChange(Sender: TObject);
    procedure StartButtonClick(Sender: TObject);
    procedure StepBackButtonClick(Sender: TObject);
    procedure StepButtonClick(Sender: TObject);
    procedure NextBreakpointButtonClick(Sender: TObject);
    procedure StopButtonClick(Sender: TObject);
    procedure EditorGetCodeCompletion(Sender: TObject; Token: string; CustomCompletionList: TTMSFNCMemoCodeCompletion;
      Position: TTMSFNCMemoCaretPosition);
    procedure EditorGutterClick(Sender: TObject; LineNumber: Integer);
    procedure EditorGutterRightClick(Sender: TObject; LineNumber: Integer);
  private
    FActiveLine: Integer;
    procedure GoToLine(ALine: Integer);
    function NextBreakpoint(AFrom: Integer): Integer;
  end;

var
  Form1: TForm1;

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

const
  Themes: array[0..2] of TTMSFNCMemoTheme = (mtVisualStudio, mtVisualStudioDark, mtHighContrastDark);

procedure TForm1.FormCreate(Sender: TObject);
begin
  FActiveLine := -1;
  LookChange(Self);
end;

procedure TForm1.FindButtonClick(Sender: TObject);
begin
  Editor.FindNext(FindEdit.Text);
end;

procedure TForm1.ReplaceButtonClick(Sender: TObject);
begin
  Editor.ReplaceNext(FindEdit.Text, ReplaceEdit.Text);
end;

procedure TForm1.LookChange(Sender: TObject);
begin
  Editor.Theme := Themes[ThemeCombo.ItemIndex];
  Editor.Font.Name := FontCombo.Text;
  Editor.Font.Size := StrToInt(FontSizeCombo.Text);
end;

{ the debugger walk: one highlighted line, FActiveLine (-1: not started) }
procedure TForm1.GoToLine(ALine: Integer);
begin
  if FActiveLine >= 0 then
    Editor.LineHighlight[FActiveLine] := False;
  FActiveLine := ALine;
  if FActiveLine >= 0 then
  begin
    Editor.LineHighlight[FActiveLine] := True;
    ShowLastAction(Format('Line %d', [FActiveLine + 1]));
  end;
end;

{ the first breakpoint from AFrom on, or -1 }
function TForm1.NextBreakpoint(AFrom: Integer): Integer;
var
  i: Integer;
begin
  for i := AFrom to Editor.Lines.Count - 1 do
    if Editor.BreakPoints[i] then
      Exit(i);
  Result := -1;
end;

procedure TForm1.StartButtonClick(Sender: TObject);
var
  b: Integer;
begin
  b := NextBreakpoint(0);
  if b < 0 then
    ShowLastAction('No breakpoints: click the gutter to add one')
  else
    GoToLine(b);
end;

procedure TForm1.StepBackButtonClick(Sender: TObject);
begin
  if FActiveLine <= 0 then
    GoToLine(Editor.Lines.Count - 1)
  else
    GoToLine(FActiveLine - 1);
end;

procedure TForm1.StepButtonClick(Sender: TObject);
begin
  if FActiveLine >= Editor.Lines.Count - 1 then
    GoToLine(0)
  else
    GoToLine(FActiveLine + 1);
end;

{ after the last breakpoint the walk starts again at the first }
procedure TForm1.NextBreakpointButtonClick(Sender: TObject);
var
  b: Integer;
begin
  b := NextBreakpoint(FActiveLine + 1);
  if b < 0 then
    StartButtonClick(Sender)
  else
    GoToLine(b);
end;

procedure TForm1.StopButtonClick(Sender: TObject);
begin
  GoToLine(-1);
  ShowLastAction('Stopped');
end;

procedure TForm1.EditorGetCodeCompletion(Sender: TObject; Token: string; CustomCompletionList: TTMSFNCMemoCodeCompletion;
  Position: TTMSFNCMemoCaretPosition);
begin
  CustomCompletionList.Add('console.log');
  CustomCompletionList.Add('IntToStr(');
  CustomCompletionList.Add('StrToInt(');
end;

procedure TForm1.EditorGutterClick(Sender: TObject; LineNumber: Integer);
begin
  Editor.BreakPoints[LineNumber] := not Editor.BreakPoints[LineNumber];
end;

procedure TForm1.EditorGutterRightClick(Sender: TObject; LineNumber: Integer);
begin
  Editor.BookMarks[LineNumber] := not Editor.BookMarks[LineNumber];
end;

end.
