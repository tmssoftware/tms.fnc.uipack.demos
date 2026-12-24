unit UDemo;

{ TMS FNC UI Pack - HeaderControl

  Column headers as a file list or a table shows them: drag the border between two sections to resize one,
  double click the border to size it to its content, drag a section to another position, click a section to
  sort by it. The first section can be fixed, the last one stretched to the right edge; OffsetX scrolls the
  header together with the content below it. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCHeaderControl,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCHeaderControl,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox,
  WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCHeaderControl,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    SortCaption: TTMSFNCHTMLText;
    NoSortRadio: TTMSFNCRadioButton;
    SortRadio: TTMSFNCRadioButton;
    TriStateRadio: TTMSFNCRadioButton;
    SectionsCaption: TTMSFNCHTMLText;
    ResizeCheck: TTMSFNCCheckBox;
    MoveCheck: TTMSFNCCheckBox;
    StretchCheck: TTMSFNCCheckBox;
    FixedCheck: TTMSFNCCheckBox;
    ScrollLeftButton: TTMSFNCButton;
    ScrollRightButton: TTMSFNCButton;
    FilesCaption: TTMSFNCHTMLText;
    FilesHeader: TTMSFNCHeaderControl;
    FilesRows: TTMSFNCHTMLText;
    TableCaption: TTMSFNCHTMLText;
    TableHeader: TTMSFNCHeaderControl;
    TableNote: TTMSFNCHTMLText;
    procedure SettingChange(Sender: TObject);
    procedure SectionClick(Sender: TObject; ASection: TTMSFNCHeaderControlSection);
    procedure SectionResized(Sender: TObject; ASection: TTMSFNCHeaderControlSection);
    procedure SectionMoved(Sender: TObject; ASection: TTMSFNCHeaderControlSection; AFromIndex, AToIndex: Integer);
    procedure SortChanged(Sender: TObject; ASection: TTMSFNCHeaderControlSection;
      ASortIndicator: TTMSFNCHeaderControlSortIndicator);
    procedure SectionAutoSize(Sender: TObject; ASection: TTMSFNCHeaderControlSection; var AWidth: Single);
    procedure ScrollLeftClick(Sender: TObject);
    procedure ScrollRightClick(Sender: TObject);
  private
    procedure ApplySettings(AHeader: TTMSFNCHeaderControl);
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
  { how far the scroll buttons move the table header }
  ScrollStep = 60;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ApplySettings(FilesHeader);
  ApplySettings(TableHeader);
  TableHeader.Sections[0].Fixed := FixedCheck.Checked;
end;

procedure TForm1.ApplySettings(AHeader: TTMSFNCHeaderControl);
var
  I: Integer;
begin
  AHeader.BeginUpdate;
  if NoSortRadio.Checked then
    AHeader.SortMode := hsmNone
  else if TriStateRadio.Checked then
    AHeader.SortMode := hsmSingleTriState
  else
    AHeader.SortMode := hsmSingle;
  AHeader.StretchLastSection := StretchCheck.Checked;
  for I := 0 to AHeader.Sections.Count - 1 do
  begin
    AHeader.Sections[I].AllowResize := ResizeCheck.Checked;
    { the first section of the table is its row number: it never moves }
    AHeader.Sections[I].AllowMove := MoveCheck.Checked and ((AHeader = FilesHeader) or (I > 0));
  end;
  AHeader.EndUpdate;
end;

procedure TForm1.SectionClick(Sender: TObject; ASection: TTMSFNCHeaderControlSection);
begin
  ShowLastAction('Click: ' + ASection.Text);
end;

procedure TForm1.SectionResized(Sender: TObject; ASection: TTMSFNCHeaderControlSection);
begin
  ShowLastAction('Resized: ' + ASection.Text + ' to ' + IntToStr(Round(ASection.Width)) + ' px');
end;

procedure TForm1.SectionMoved(Sender: TObject; ASection: TTMSFNCHeaderControlSection; AFromIndex, AToIndex: Integer);
begin
  ShowLastAction('Moved: ' + ASection.Text + ' from ' + IntToStr(AFromIndex) + ' to ' + IntToStr(AToIndex));
end;

procedure TForm1.SortChanged(Sender: TObject; ASection: TTMSFNCHeaderControlSection;
  ASortIndicator: TTMSFNCHeaderControlSortIndicator);
const
  Names: array[TTMSFNCHeaderControlSortIndicator] of string = ('not sorted', 'ascending', 'descending');
begin
  if Assigned(ASection) then
    ShowLastAction('Sort: ' + ASection.Text + ' ' + Names[ASortIndicator])
  else
    ShowLastAction('Sort: ' + Names[ASortIndicator]);
end;

procedure TForm1.SectionAutoSize(Sender: TObject; ASection: TTMSFNCHeaderControlSection; var AWidth: Single);
begin
  { a double click on the border: the application knows the width its content needs }
  if ASection.Text = 'Name' then
    AWidth := 180
  else
    AWidth := 110;
  ShowLastAction('Sized to content: ' + ASection.Text);
end;

procedure TForm1.ScrollLeftClick(Sender: TObject);
begin
  if TableHeader.OffsetX >= ScrollStep then
    TableHeader.OffsetX := TableHeader.OffsetX - ScrollStep
  else
    TableHeader.OffsetX := 0;
end;

procedure TForm1.ScrollRightClick(Sender: TObject);
begin
  TableHeader.OffsetX := TableHeader.OffsetX + ScrollStep;
end;

end.
