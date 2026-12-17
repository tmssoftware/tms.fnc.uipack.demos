unit UDemo;

{ TMS FNC UI Pack - Memo Sources

  One memo holds several sources: each tab of the tab set is one source with its own text and language. The + tab
  adds an empty source, the cross on a tab closes it. On Windows and macOS a file opens in a new tab and the active
  source saves to a file; a browser has no file system, so WEB shows the tabs only. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText,
  VCL.TMSFNCButton, VCL.TMSFNCTabSet, VCL.TMSFNCWebBrowser, VCL.TMSFNCMemo,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText,
  FMX.TMSFNCButton, FMX.TMSFNCTabSet, FMX.TMSFNCWebBrowser, FMX.TMSFNCMemo,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText,
  WEBLib.TMSFNCButton, WEBLib.TMSFNCTabSet, WEBLib.TMSFNCWebBrowser, WEBLib.TMSFNCMemo,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    FilesCaption: TTMSFNCHTMLText;
    OpenButton: TTMSFNCButton;
    SaveButton: TTMSFNCButton;
    TabsCaption: TTMSFNCHTMLText;
    TabsNote: TTMSFNCHTMLText;
    FileTabs: TTMSFNCTabSet;
    Editor: TTMSFNCMemo;
    procedure FormCreate(Sender: TObject);
    procedure OpenButtonClick(Sender: TObject);
    procedure SaveButtonClick(Sender: TObject);
    procedure FileTabsBeforeCloseTab(Sender: TObject; ATabIndex: Integer; var ACloseAction: TTMSFNCTabSetTabCloseAction);
    procedure FileTabsChangeTab(Sender: TObject; APreviousTabIndex, ACurrentTabIndex: Integer);
    procedure FileTabsInsertTab(Sender: TObject; ANewTabIndex: Integer);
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

procedure TForm1.FormCreate(Sender: TObject);
begin
  {$IFDEF WEBLIB}
  FilesCaption.Visible := False;
  OpenButton.Visible := False;
  SaveButton.Visible := False;
  {$ENDIF}
end;

{ the file buttons are hidden on WEB (see FormCreate) }
procedure TForm1.OpenButtonClick(Sender: TObject);
{$IFNDEF WEBLIB}
var
  f: string;
  s: TTMSFNCMemoSource;
{$ENDIF}
begin
  {$IFNDEF WEBLIB}
  if not TTMSFNCUtils.SelectFile(f) then
    Exit;
  s := Editor.AddSourceFromFile(f);
  FileTabs.AddTab(s.Name);
  FileTabs.ActiveTabIndex := s.Index;
  Editor.ActiveSource := s.Index;
  ShowLastAction('Opened ' + s.Name);
  {$ENDIF}
end;

procedure TForm1.SaveButtonClick(Sender: TObject);
{$IFNDEF WEBLIB}
var
  f: string;
  s: TTMSFNCMemoSource;
{$ENDIF}
begin
  {$IFNDEF WEBLIB}
  s := Editor.Sources[Editor.ActiveSource];
  f := s.Name;
  if not TTMSFNCUtils.SaveFile(f) then
    Exit;
  Editor.Lines.SaveToFile(f);
  ShowLastAction('Saved ' + s.Name + ' as ' + ExtractFileName(f));
  {$ENDIF}
end;

procedure TForm1.FileTabsBeforeCloseTab(Sender: TObject; ATabIndex: Integer; var ACloseAction: TTMSFNCTabSetTabCloseAction);
begin
  ShowLastAction('Closed ' + Editor.Sources[ATabIndex].Name);
  Editor.Sources.Delete(ATabIndex);
end;

procedure TForm1.FileTabsChangeTab(Sender: TObject; APreviousTabIndex, ACurrentTabIndex: Integer);
begin
  Editor.ActiveSource := ACurrentTabIndex;
end;

procedure TForm1.FileTabsInsertTab(Sender: TObject; ANewTabIndex: Integer);
var
  s: TTMSFNCMemoSource;
begin
  s := Editor.Sources.Add;
  FileTabs.Tabs[ANewTabIndex].Text := s.Name;
  ShowLastAction('Added ' + s.Name);
end;

end.
