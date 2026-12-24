unit UDemo;

{ TMS FNC UI Pack - Label Maker

  A small shop prints its shipping labels. Every choice is a picker or a group control: the label size in a radio
  group (TTMSFNCRadioGroup), what is printed in a check group (TTMSFNCCheckGroup), the carrier and the handling
  marks in drop-down groups (TTMSFNCRadioGroupPicker, TTMSFNCCheckGroupPicker), the font (TTMSFNCFontNamePicker),
  the accent in the colours of the theme (TTMSFNCColorSelector and TTMSFNCColorPicker in Mode csmTheme), an icon
  (TTMSFNCBitmapSelector with theme icons) and the number of labels and the paper on a spinner (TTMSFNCSpinner).
  The label on the right follows every choice. }

interface

uses
  {$IFDEF VCL}
  Winapi.Windows, System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCRadioGroup, VCL.TMSFNCCheckGroup, VCL.TMSFNCRadioGroupPicker,
  VCL.TMSFNCCheckGroupPicker, VCL.TMSFNCFontNamePicker, VCL.TMSFNCCustomSelector, VCL.TMSFNCColorSelector,
  VCL.TMSFNCColorPicker, VCL.TMSFNCBitmapSelector, VCL.TMSFNCSpinner, VCL.TMSFNCImage, VCL.TMSFNCThemeIcons,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCRadioGroup, FMX.TMSFNCCheckGroup, FMX.TMSFNCRadioGroupPicker,
  FMX.TMSFNCCheckGroupPicker, FMX.TMSFNCFontNamePicker, FMX.TMSFNCCustomSelector, FMX.TMSFNCColorSelector,
  FMX.TMSFNCColorPicker, FMX.TMSFNCBitmapSelector, FMX.TMSFNCSpinner, FMX.TMSFNCImage, FMX.TMSFNCThemeIcons,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCRadioGroup,
  WEBLib.TMSFNCCheckGroup, WEBLib.TMSFNCRadioGroupPicker, WEBLib.TMSFNCCheckGroupPicker,
  WEBLib.TMSFNCFontNamePicker, WEBLib.TMSFNCCustomSelector, WEBLib.TMSFNCColorSelector,
  WEBLib.TMSFNCColorPicker, WEBLib.TMSFNCBitmapSelector, WEBLib.TMSFNCSpinner, WEBLib.TMSFNCImage,
  WEBLib.TMSFNCThemeIcons,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    SizeCaption: TTMSFNCHTMLText;
    SizeGroup: TTMSFNCRadioGroup;
    PrintCaption: TTMSFNCHTMLText;
    PrintGroup: TTMSFNCCheckGroup;
    CarrierCaption: TTMSFNCHTMLText;
    CarrierRow: TTMSFNCPanel;
    CarrierPicker: TTMSFNCRadioGroupPicker;
    HandlingPicker: TTMSFNCCheckGroupPicker;
    FontCaption: TTMSFNCHTMLText;
    FontPicker: TTMSFNCFontNamePicker;
    AccentCaption: TTMSFNCHTMLText;
    AccentRow: TTMSFNCPanel;
    AccentPicker: TTMSFNCColorPicker;
    AccentSelector: TTMSFNCColorSelector;
    SpinnerCaption: TTMSFNCHTMLText;
    PaperSpinner: TTMSFNCSpinner;
    LabelCard: TTMSFNCPanel;
    IconCaption: TTMSFNCHTMLText;
    IconRow: TTMSFNCPanel;
    IconSelector: TTMSFNCBitmapSelector;
    LabelCaption: TTMSFNCHTMLText;
    LabelHost: TTMSFNCPanel;
    PaperLabel: TTMSFNCHTMLText;
    LabelIcon: TTMSFNCImage;
    SummaryText: TTMSFNCHTMLText;
    procedure Changed(Sender: TObject);
    procedure FontSelected(Sender: TObject; AFontName: string);
    procedure ColorSelected(Sender: TObject; AColor: TTMSFNCGraphicsColor);
    procedure IconSelected(Sender: TObject; AItemIndex: Integer);
    procedure SpinnerChanged(Sender: TObject; AColumn, ASelectedCustomIndex: Integer; ASelectedValue: Double;
      ARangeType: TTMSFNCSpinnerRangeType);
  private
    FAccentColor: TTMSFNCGraphicsColor;
    FFontName: string;
    function PixelSize(AValue: Integer): Integer;
    function HTMLSize(APixels: Integer): string;
    procedure UpdateLabel;
  protected
    procedure DoShow; override;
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
  IconNames: array[0..5] of string = ('Star', 'Flash', 'Shield', 'Warning', 'People', 'Calendar');
  SizeNames: array[0..2] of string = ('Small', 'Medium', 'Large');
  SizeWidths: array[0..2] of Integer = (280, 340, 400);
  PaperNames: array[0..2] of string = ('A4 sheet', 'Letter sheet', 'Label roll');

{ an item index for an array: the first item while nothing is selected }
function NotBelowZero(AIndex: Integer): Integer;
begin
  if AIndex < 0 then
    Result := 0
  else
    Result := AIndex;
end;

{ what the form file cannot hold: the theme icons, the spinner columns with their custom items, the selections of
  the check groups, and the label as paper, white with dark ink under every theme (demo-colors: content, as printed) }
procedure TForm1.DoShow;
var
  I: Integer;
begin
  inherited;
  FFontName := FontPicker.SelectedFontName;
  FAccentColor := gcNull;

  IconSelector.Items.Clear;
  for I := 0 to High(IconNames) do
    TTMSFNCThemeIcons.LoadInto(IconSelector.Items.Add.Bitmap, IconNames[I], PixelSize(24), gcDarkgray);
  IconSelector.SelectedItemIndex := 0;

  PrintGroup.Checked[0] := True;
  PrintGroup.Checked[2] := True;
  HandlingPicker.Checked[0] := True;

  PaperSpinner.BeginUpdate;
  try
    PaperSpinner.Columns.Clear;
    with PaperSpinner.Columns.Add do
    begin
      RangeType := rtNumber;
      RangeFrom := 1;
      RangeTo := 50;
      Step := 1;
      ValueFormat := '%g';
      SelectedValue := 10;
    end;
    with PaperSpinner.Columns.Add do
    begin
      RangeType := rtCustom;
      for I := 0 to High(PaperNames) do
        CustomItems.Add.Text := PaperNames[I];
      SelectedCustomIndex := 0;
    end;
  finally
    PaperSpinner.EndUpdate;
  end;

  PaperLabel.ThemingEnabled := False;
  PaperLabel.Fill.Kind := gfkSolid;
  PaperLabel.Fill.Color := gcWhite;
  PaperLabel.Font.Color := MakeGraphicsColor(34, 34, 34);
  { the printed text keeps a margin from the edge of the label }
  PaperLabel.TextIndentMargins.Left := PixelSize(16);
  PaperLabel.TextIndentMargins.Top := PixelSize(12);
  PaperLabel.TextIndentMargins.Right := PixelSize(64);
  PaperLabel.TextIndentMargins.Bottom := PixelSize(12);
  UpdateLabel;
end;

{ a size in pixels at 96 DPI as the form's DPI shows it: sizes set in code are not scaled by the form }
function TForm1.PixelSize(AValue: Integer): Integer;
begin
  {$IFDEF VCL}
  Result := MulDiv(AValue, CurrentPPI, 96);
  {$ELSE}
  Result := AValue;
  {$ENDIF}
end;

{ the size attribute of a font tag for a text of APixels pixels at 96 DPI: points of the form's DPI in VCL }
function TForm1.HTMLSize(APixels: Integer): string;
begin
  {$IFDEF VCL}
  Result := IntToStr(Round(PixelSize(APixels) * 0.75));
  {$ELSE}
  Result := IntToStr(APixels);
  {$ENDIF}
end;

procedure TForm1.UpdateLabel;
var
  s, marks, acc: string;
  I, w: Integer;
  ink: TTMSFNCGraphicsColor;
begin
  if (csLoading in ComponentState) or (SummaryText = nil) or (PaperSpinner.Columns.Count < 2) then
    Exit;
  if FAccentColor = gcNull then
    ink := MakeGraphicsColor(15, 108, 189)
  else
    ink := FAccentColor;
  acc := TTMSFNCGraphics.ColorToHTML(ink);
  marks := '';
  for I := 0 to HandlingPicker.Items.Count - 1 do
    if HandlingPicker.Checked[I] then
    begin
      if marks <> '' then
        marks := marks + ' &middot; ';
      marks := marks + UpperCase(HandlingPicker.Items[I]);
    end;

  s := '<font face="' + FFontName + '"><font color="' + acc + '" size="' + HTMLSize(11) + '"><b>' +
    UpperCase(CarrierPicker.Items[NotBelowZero(CarrierPicker.ItemIndex)]) + '</b></font><br><br>' +
    '<b>Larkhaven Traders</b><br>Ms. Maria Anders<br>Obere Str. 57<br>12209 Berlin, Germany';
  if PrintGroup.Checked[3] then
    s := s + '<br>+49 30 0074321';
  if PrintGroup.Checked[2] then
    s := s + '<br><br><font color="' + acc + '">Order SO-10248</font>';
  if PrintGroup.Checked[1] then
    s := s + '<br><font size="' + HTMLSize(9) + '" color="#666666">' +
      'Return: Label Maker Shop, Market Street 12, Ghent</font>';
  if marks <> '' then
    s := s + '<br><br><font color="' + acc + '"><b>' + marks + '</b></font>';
  s := s + '</font>';
  PaperLabel.Text := s;

  { the label has the width of its size, from the left of the row }
  w := PixelSize(SizeWidths[NotBelowZero(SizeGroup.ItemIndex)]);
  PaperLabel.SetBounds(0, 0, w, LabelHost.Height);
  if PrintGroup.Checked[0] then
  begin
    PaperLabel.Stroke.Kind := gskSolid;
    PaperLabel.Stroke.Color := ink;
    PaperLabel.Stroke.Width := 2;
  end
  else
    PaperLabel.Stroke.Kind := gskNone;

  if (IconSelector.SelectedItemIndex >= 0) and (IconSelector.SelectedItemIndex <= High(IconNames)) then
    TTMSFNCThemeIcons.LoadInto(LabelIcon.Bitmap, IconNames[IconSelector.SelectedItemIndex], PixelSize(40), ink);
  LabelIcon.SetBounds(w - PixelSize(52), PixelSize(12), PixelSize(40), PixelSize(40));

  SummaryText.Text := Format('%s label, %g copies on %s, font %s.', [SizeNames[NotBelowZero(SizeGroup.ItemIndex)],
    PaperSpinner.Columns[0].SelectedValue, PaperNames[NotBelowZero(PaperSpinner.Columns[1].SelectedCustomIndex)],
    FFontName]);
end;

procedure TForm1.Changed(Sender: TObject);
begin
  UpdateLabel;
  if Sender = SizeGroup then
    ShowLastAction('Label size: ' + SizeNames[NotBelowZero(SizeGroup.ItemIndex)])
  else if Sender = CarrierPicker then
    ShowLastAction('Carrier: ' + CarrierPicker.Items[NotBelowZero(CarrierPicker.ItemIndex)])
  else if Sender = PrintGroup then
    ShowLastAction('Print options changed')
  else
    ShowLastAction('Handling marks changed');
end;

procedure TForm1.FontSelected(Sender: TObject; AFontName: string);
begin
  FFontName := AFontName;
  UpdateLabel;
  ShowLastAction('Font: ' + AFontName);
end;

procedure TForm1.ColorSelected(Sender: TObject; AColor: TTMSFNCGraphicsColor);
begin
  FAccentColor := AColor;
  UpdateLabel;
  ShowLastAction('Accent colour chosen');
end;

procedure TForm1.IconSelected(Sender: TObject; AItemIndex: Integer);
begin
  UpdateLabel;
  if (AItemIndex >= 0) and (AItemIndex <= High(IconNames)) then
    ShowLastAction('Icon: ' + IconNames[AItemIndex]);
end;

procedure TForm1.SpinnerChanged(Sender: TObject; AColumn, ASelectedCustomIndex: Integer; ASelectedValue: Double;
  ARangeType: TTMSFNCSpinnerRangeType);
begin
  UpdateLabel;
  ShowLastAction('Copies and paper changed');
end;

end.
