unit UDemo;

{ TMS FNC UI Pack - Control Picker

  Four control pickers, each with another control in its drop-down: a tree view and a list editor (FNC controls that
  report the picked item themselves), a native list box (wired with OnSetContent, OnAdjustDropDownHeight and
  CallItemClicked) and a button of the demo's own (it implements ITMSFNCControlPickerBase and counts its clicks). }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton,
  VCL.TMSFNCTreeView, VCL.TMSFNCListEditor, VCL.TMSFNCControlPicker,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Layouts, FMX.ListBox,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton,
  FMX.TMSFNCTreeView, FMX.TMSFNCListEditor, FMX.TMSFNCControlPicker,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton,
  WEBLib.TMSFNCTreeView, WEBLib.TMSFNCListEditor, WEBLib.TMSFNCControlPicker,
  {$ENDIF}
  UDemoFrame;

type
  {$IFDEF WEBLIB}
  { the native list box of the browser, under the name the shared form file uses }
  TListBox = TWebListBox;
  {$ENDIF}

  { a button that tells the picker what to show: the number of clicks }
  TClickCounter = class(TTMSFNCButton, ITMSFNCControlPickerBase)
  private
    FCount: Integer;
    function PickerGetContent: string;
  public
    property Count: Integer read FCount write FCount;
  end;

  TForm1 = class(TDemoFrameForm)
    HowCaption: TTMSFNCHTMLText;
    HowNote: TTMSFNCHTMLText;
    Columns: TTMSFNCPanel;
    LeftGroup: TTMSFNCPanel;
    TreeCaption: TTMSFNCHTMLText;
    TreeText: TTMSFNCHTMLText;
    TreePicker: TTMSFNCControlPicker;
    ListEditorCaption: TTMSFNCHTMLText;
    ListEditorText: TTMSFNCHTMLText;
    ListEditorPicker: TTMSFNCControlPicker;
    RightGroup: TTMSFNCPanel;
    ListBoxCaption: TTMSFNCHTMLText;
    ListBoxText: TTMSFNCHTMLText;
    ListBoxPicker: TTMSFNCControlPicker;
    ButtonCaption: TTMSFNCHTMLText;
    ButtonText: TTMSFNCHTMLText;
    ButtonPicker: TTMSFNCControlPicker;
    Cars: TTMSFNCTreeView;
    Numbers: TTMSFNCListEditor;
    Words: TListBox;
    procedure FormCreate(Sender: TObject);
    procedure PickerItemSelected(Sender: TObject; AText: string; AItemIndex: Integer);
    procedure ListBoxPickerAdjustDropDownHeight(Sender: TObject; var ASize: Single; var AAllow: Boolean);
    procedure ListBoxPickerSetContent(Sender: TObject; var AText: string; var AAllow: Boolean);
    procedure WordsClick(Sender: TObject);
  private
    FCounter: TClickCounter;
    procedure CounterClick(Sender: TObject);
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

function TClickCounter.PickerGetContent: string;
begin
  Result := IntToStr(FCount) + ' clicks';
end;

{ the click counter is the demo's own class: it cannot be placed on the form, so it is made here }
procedure TForm1.FormCreate(Sender: TObject);
begin
  FCounter := TClickCounter.Create(Self);
  FCounter.Text := 'Click this';
  FCounter.OnClick := CounterClick;
  FCounter.Parent := Self;
  ButtonPicker.Control := FCounter;
end;

procedure TForm1.CounterClick(Sender: TObject);
begin
  FCounter.Count := FCounter.Count + 1;
  ButtonPicker.UpdateDropDown;
  ShowLastAction('Own control: ' + FCounter.PickerGetContent);
end;

procedure TForm1.PickerItemSelected(Sender: TObject; AText: string; AItemIndex: Integer);
begin
  ShowLastAction('Picked: ' + AText);
end;

procedure TForm1.ListBoxPickerAdjustDropDownHeight(Sender: TObject; var ASize: Single; var AAllow: Boolean);
begin
  ASize := 4 * Words.ItemHeight;
end;

procedure TForm1.ListBoxPickerSetContent(Sender: TObject; var AText: string; var AAllow: Boolean);
begin
  {$IFDEF VCL}
  { a VCL list box reads its item index from its window: none yet while the form loads }
  if not Words.HandleAllocated then
    Exit;
  {$ENDIF}
  if Words.ItemIndex >= 0 then
    AText := Words.Items[Words.ItemIndex];
end;

procedure TForm1.WordsClick(Sender: TObject);
begin
  ListBoxPicker.CallItemClicked(Words.ItemIndex);
end;

end.
