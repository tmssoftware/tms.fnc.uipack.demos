unit UDemo;

{ TMS FNC UI Pack - Pickers

  Time, fill and stroke, colour, date and font choices, each as a drop-down picker and as a selector that shows the
  choice inline. One tab per kind of choice; the settings on the left follow the tab. The picked value shows next to
  the controls, the fill and stroke kinds change the card, the colours change the swatch and the font changes the
  sample text. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCSegmentedControl,
  VCL.TMSFNCAnalogTimePicker, VCL.TMSFNCAnalogTimeSelector, VCL.TMSFNCDigitalTimePicker, VCL.TMSFNCDigitalTimeSelector,
  VCL.TMSFNCFillKindPicker, VCL.TMSFNCFillKindSelector, VCL.TMSFNCStrokeKindPicker, VCL.TMSFNCStrokeKindSelector,
  VCL.TMSFNCColorWheel, VCL.TMSFNCColorPicker, VCL.TMSFNCColorSelector, VCL.TMSFNCDateTimePicker,
  VCL.TMSFNCFontNamePicker, VCL.TMSFNCFontDialog,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCSegmentedControl,
  FMX.TMSFNCAnalogTimePicker, FMX.TMSFNCAnalogTimeSelector, FMX.TMSFNCDigitalTimePicker, FMX.TMSFNCDigitalTimeSelector,
  FMX.TMSFNCFillKindPicker, FMX.TMSFNCFillKindSelector, FMX.TMSFNCStrokeKindPicker, FMX.TMSFNCStrokeKindSelector,
  FMX.TMSFNCColorWheel, FMX.TMSFNCColorPicker, FMX.TMSFNCColorSelector, FMX.TMSFNCDateTimePicker,
  FMX.TMSFNCFontNamePicker, FMX.TMSFNCFontDialog,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton,
  WEBLib.TMSFNCSegmentedControl, WEBLib.TMSFNCAnalogTimePicker, WEBLib.TMSFNCAnalogTimeSelector, WEBLib.TMSFNCDigitalTimePicker,
  WEBLib.TMSFNCDigitalTimeSelector, WEBLib.TMSFNCFillKindPicker, WEBLib.TMSFNCFillKindSelector,
  WEBLib.TMSFNCStrokeKindPicker, WEBLib.TMSFNCStrokeKindSelector, WEBLib.TMSFNCColorWheel, WEBLib.TMSFNCColorPicker,
  WEBLib.TMSFNCColorSelector, WEBLib.TMSFNCDateTimePicker, WEBLib.TMSFNCFontNamePicker,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    TimeSettings: TTMSFNCPanel;
    PickerCaption: TTMSFNCHTMLText;
    EditableCheck: TTMSFNCCheckBox;
    OfficeCheck: TTMSFNCCheckBox;
    FormatCaption: TTMSFNCHTMLText;
    FormatMinutesRadio: TTMSFNCRadioButton;
    FormatSecondsRadio: TTMSFNCRadioButton;
    FormatMillisRadio: TTMSFNCRadioButton;
    SelectorCaption: TTMSFNCHTMLText;
    SecondsCheck: TTMSFNCCheckBox;
    ReadOnlyCheck: TTMSFNCCheckBox;
    BlackWhiteCheck: TTMSFNCCheckBox;
    UnitCaption: TTMSFNCHTMLText;
    UnitSecondsRadio: TTMSFNCRadioButton;
    UnitMinutesRadio: TTMSFNCRadioButton;
    UnitHoursRadio: TTMSFNCRadioButton;
    FillSettings: TTMSFNCPanel;
    FillHelpCaption: TTMSFNCHTMLText;
    FillHelpNote: TTMSFNCHTMLText;
    ColorSettings: TTMSFNCPanel;
    PaletteCaption: TTMSFNCHTMLText;
    PaletteSimpleRadio: TTMSFNCRadioButton;
    PaletteExtendedRadio: TTMSFNCRadioButton;
    PaletteMoreRadio: TTMSFNCRadioButton;
    PaletteThemeRadio: TTMSFNCRadioButton;
    DateSettings: TTMSFNCPanel;
    DateCaption: TTMSFNCHTMLText;
    DateEditableCheck: TTMSFNCCheckBox;
    ClockCaption: TTMSFNCHTMLText;
    ClockAnalogRadio: TTMSFNCRadioButton;
    ClockDigitalRadio: TTMSFNCRadioButton;
    FontCaption: TTMSFNCHTMLText;
    BoldCheck: TTMSFNCCheckBox;
    ItalicCheck: TTMSFNCCheckBox;
    ContentTabs: TTMSFNCSegmentedControl;
    TimePage: TTMSFNCPanel;
    TimePickersCaption: TTMSFNCHTMLText;
    AnalogPicker: TTMSFNCAnalogTimePicker;
    DigitalPicker: TTMSFNCDigitalTimePicker;
    PickedTime: TTMSFNCHTMLText;
    TimeSelectorsCaption: TTMSFNCHTMLText;
    AnalogSelector: TTMSFNCAnalogTimeSelector;
    DigitalSelector: TTMSFNCDigitalTimeSelector;
    ClockTime: TTMSFNCHTMLText;
    FillPage: TTMSFNCPanel;
    FillKindCaption: TTMSFNCHTMLText;
    FillSelector: TTMSFNCFillKindSelector;
    FillPicker: TTMSFNCFillKindPicker;
    StrokeKindCaption: TTMSFNCHTMLText;
    StrokeSelector: TTMSFNCStrokeKindSelector;
    StrokePicker: TTMSFNCStrokeKindPicker;
    PreviewCard: TTMSFNCPanel;
    PreviewNote: TTMSFNCHTMLText;
    ColorPage: TTMSFNCPanel;
    WheelCaption: TTMSFNCHTMLText;
    Wheel: TTMSFNCColorWheel;
    Swatch: TTMSFNCPanel;
    SwatchText: TTMSFNCHTMLText;
    ColorPickerCaption: TTMSFNCHTMLText;
    ColorDropDown: TTMSFNCColorPicker;
    ColorSelectorCaption: TTMSFNCHTMLText;
    ColorGrid: TTMSFNCColorSelector;
    DatePage: TTMSFNCPanel;
    DateTimeCaption: TTMSFNCHTMLText;
    DatePicker: TTMSFNCDateTimePicker;
    DateText: TTMSFNCHTMLText;
    FontNameCaption: TTMSFNCHTMLText;
    FontPicker: TTMSFNCFontNamePicker;
    FontDialogButton: TTMSFNCButton;
    FontSample: TTMSFNCHTMLText;
    procedure TabChange(Sender: TObject);
    procedure EditableChange(Sender: TObject);
    procedure RangeChange(Sender: TObject);
    procedure FormatChange(Sender: TObject);
    procedure ClockChange(Sender: TObject);
    procedure UnitChange(Sender: TObject);
    procedure PaletteChange(Sender: TObject);
    procedure DateEditableChange(Sender: TObject);
    procedure ClockModeChange(Sender: TObject);
    procedure FontStyleChange(Sender: TObject);
    procedure TimePicked(Sender: TObject; ATime: TTime);
    procedure ClockChanged(Sender: TObject; ATime: TTime);
    procedure FillKindSelected(Sender: TObject; AFillKind: TTMSFNCGraphicsFillKind);
    procedure StrokeKindSelected(Sender: TObject; AStrokeKind: TTMSFNCGraphicsStrokeKind);
    procedure ColorSelected(Sender: TObject; AColor: TTMSFNCGraphicsColor);
    procedure DateChanged(Sender: TObject; ADateTime: TDateTime);
    procedure FontPicked(Sender: TObject; AFontName: string);
    procedure FontDialogClick(Sender: TObject);
  protected
    procedure DoShow; override;
  private
    {$IFNDEF WEBLIB}
    FFontDialog: TTMSFNCFontDialog;
    procedure FontDialogResult(Sender: TObject; AModalResult: TModalResult);
    {$ENDIF}
    function TimeFormatText: string;
    procedure ShowDate(ADateTime: TDateTime);
    procedure ShowFont;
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
  OnOff: array[Boolean] of string = ('off', 'on');

{ the first date and time: the date picker starts on the current moment, the font dialog is a desktop dialog }
procedure TForm1.DoShow;
begin
  inherited;
  ShowDate(DatePicker.SelectedDateTime);
  { the picker shows the font of the sample }
  if FontPicker.SelectedFontName = '' then
    FontPicker.SelectedFontName := FontSample.Font.Name;
  ShowFont;
  {$IFNDEF WEBLIB}
  FFontDialog := TTMSFNCFontDialog.Create(Self);
  FFontDialog.OnDialogResult := FontDialogResult;
  {$ELSE}
  FontDialogButton.Visible := False;
  {$ENDIF}
end;

{ the settings belong to the tab: one panel per tab }
procedure TForm1.TabChange(Sender: TObject);
var
  i: Integer;
begin
  if (csLoading in ComponentState) or (ContentTabs.ItemIndex < 0) then
    Exit;
  i := ContentTabs.ItemIndex;
  TimePage.Visible := i = 0;
  FillPage.Visible := i = 1;
  ColorPage.Visible := i = 2;
  DatePage.Visible := i = 3;
  TimeSettings.Visible := i = 0;
  FillSettings.Visible := i = 1;
  ColorSettings.Visible := i = 2;
  DateSettings.Visible := i = 3;
  ShowLastAction('Tab: ' + ContentTabs.Items[i].Text);
end;

procedure TForm1.EditableChange(Sender: TObject);
begin
  AnalogPicker.Editable := EditableCheck.Checked;
  DigitalPicker.Editable := EditableCheck.Checked;
  ShowLastAction('Type the time in the picker: ' + OnOff[EditableCheck.Checked]);
end;

procedure TForm1.RangeChange(Sender: TObject);
begin
  if OfficeCheck.Checked then
  begin
    DigitalPicker.StartTime := EncodeTime(8, 0, 0, 0);
    DigitalPicker.EndTime := EncodeTime(16, 30, 0, 0);
  end
  else
  begin
    DigitalPicker.StartTime := 0;
    DigitalPicker.EndTime := EncodeTime(23, 59, 59, 0);
  end;
  ShowLastAction('Digital picker: office hours only ' + OnOff[OfficeCheck.Checked]);
end;

function TForm1.TimeFormatText: string;
begin
  if FormatMinutesRadio.Checked then
    Result := 'hh:nn'
  else if FormatMillisRadio.Checked then
    Result := 'hh:nn:ss.zzz'
  else
    Result := 'hh:nn:ss';
end;

{ a radio button that is switched off reports the change too: the one switched on says it }
procedure TForm1.FormatChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  AnalogPicker.TimeFormat := TimeFormatText;
  DigitalPicker.TimeFormat := TimeFormatText;
  DigitalSelector.TimeFormat := TimeFormatText;
  if (Sender as TTMSFNCRadioButton).Checked then
    ShowLastAction('Time format: ' + TimeFormatText);
end;

procedure TForm1.ClockChange(Sender: TObject);
begin
  AnalogSelector.Settings.Auto := SecondsCheck.Checked;
  AnalogSelector.Appearance.ShowSecondPointer := SecondsCheck.Checked;
  AnalogSelector.Settings.ReadOnly := ReadOnlyCheck.Checked;
  if BlackWhiteCheck.Checked then
    AnalogSelector.Style := wsBlackWhite
  else
  begin
    AnalogSelector.Style := wsClassic;
    AnalogSelector.Appearance.InitializeDefault;
    AnalogSelector.Appearance.ShowSecondPointer := SecondsCheck.Checked;
  end;
  ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

procedure TForm1.UnitChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  if UnitSecondsRadio.Checked then
    DigitalSelector.IntervalUnit := tsuSeconds
  else if UnitHoursRadio.Checked then
    DigitalSelector.IntervalUnit := tsuHours
  else
    DigitalSelector.IntervalUnit := tsuMinutes;
  if (Sender as TTMSFNCRadioButton).Checked then
    ShowLastAction('Interval unit: ' + (Sender as TTMSFNCRadioButton).Text);
end;

procedure TForm1.PaletteChange(Sender: TObject);
var
  m: TTMSFNCCustomColorSelectorMode;
begin
  if csLoading in ComponentState then
    Exit;
  if PaletteExtendedRadio.Checked then
    m := csmExtended
  else if PaletteMoreRadio.Checked then
    m := csmExtendedMore
  else if PaletteThemeRadio.Checked then
    m := csmTheme
  else
    m := csmSimple;
  ColorGrid.Mode := m;
  ColorDropDown.Mode := m;
  if (Sender as TTMSFNCRadioButton).Checked then
    ShowLastAction('Palette: ' + (Sender as TTMSFNCRadioButton).Text);
end;

procedure TForm1.DateEditableChange(Sender: TObject);
begin
  DatePicker.Editable := DateEditableCheck.Checked;
  ShowLastAction('Type the date in the picker: ' + OnOff[DateEditableCheck.Checked]);
end;

procedure TForm1.ClockModeChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  if ClockDigitalRadio.Checked then
    DatePicker.TimePickerMode := dtpmDigital
  else
    DatePicker.TimePickerMode := dtpmAnalog;
  if (Sender as TTMSFNCRadioButton).Checked then
    ShowLastAction('Time part: ' + (Sender as TTMSFNCRadioButton).Text);
end;

procedure TForm1.TimePicked(Sender: TObject; ATime: TTime);
begin
  PickedTime.Text := 'Picked time: ' + FormatDateTime(TimeFormatText, ATime);
  ShowLastAction(PickedTime.Text);
end;

procedure TForm1.ClockChanged(Sender: TObject; ATime: TTime);
begin
  ClockTime.Text := 'Clock: ' + FormatDateTime('hh:nn:ss', ATime);
end;

procedure TForm1.FillKindSelected(Sender: TObject; AFillKind: TTMSFNCGraphicsFillKind);
begin
  FillSelector.SelectedFillKind := AFillKind;
  FillPicker.SelectedFillKind := AFillKind;
  PreviewCard.Fill.Kind := AFillKind;
  ShowLastAction('Fill kind picked');
end;

procedure TForm1.StrokeKindSelected(Sender: TObject; AStrokeKind: TTMSFNCGraphicsStrokeKind);
begin
  StrokeSelector.SelectedStrokeKind := AStrokeKind;
  StrokePicker.SelectedStrokeKind := AStrokeKind;
  PreviewCard.Stroke.Kind := AStrokeKind;
  ShowLastAction('Stroke kind picked');
end;

{ the wheel, the picker and the selector share the swatch }
procedure TForm1.ColorSelected(Sender: TObject; AColor: TTMSFNCGraphicsColor);
begin
  Swatch.Fill.Color := AColor;
  SwatchText.Text := 'Selected colour: ' + TTMSFNCGraphics.ColorToHTML(AColor);
  ShowLastAction(SwatchText.Text);
end;

procedure TForm1.ShowDate(ADateTime: TDateTime);
begin
  DateText.Text := FormatDateTime('dddd d mmmm yyyy, hh:nn', ADateTime);
end;

procedure TForm1.DateChanged(Sender: TObject; ADateTime: TDateTime);
begin
  ShowDate(ADateTime);
  ShowLastAction('Date and time: ' + DateText.Text);
end;

{ the sample takes the picked name and the style checks }
procedure TForm1.ShowFont;
var
  s: TFontStyles;
begin
  s := [];
  if BoldCheck.Checked then
    Include(s, {$IFDEF FMX}TFontStyle.{$ENDIF}fsBold);
  if ItalicCheck.Checked then
    Include(s, {$IFDEF FMX}TFontStyle.{$ENDIF}fsItalic);
  if FontPicker.SelectedFontName <> '' then
    FontSample.Font.Name := FontPicker.SelectedFontName;
  FontSample.Font.Style := s;
  FontSample.Invalidate;
end;

procedure TForm1.FontPicked(Sender: TObject; AFontName: string);
begin
  ShowFont;
  ShowLastAction('Font: ' + AFontName);
end;

procedure TForm1.FontStyleChange(Sender: TObject);
begin
  ShowFont;
  ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

procedure TForm1.FontDialogClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  FFontDialog.FontName := FontSample.Font.Name;
  FFontDialog.Execute;
  {$ENDIF}
end;

{$IFNDEF WEBLIB}
procedure TForm1.FontDialogResult(Sender: TObject; AModalResult: TModalResult);
begin
  if AModalResult <> mrOk then
    Exit;
  FontSample.Font.Name := FFontDialog.FontName;
  FontSample.Font.Color := FFontDialog.FontColor;
  BoldCheck.Checked := FFontDialog.BoldSelected;
  ItalicCheck.Checked := FFontDialog.ItalicSelected;
  FontPicker.SelectedFontName := FFontDialog.FontName;
  ShowLastAction('Font dialog: ' + FFontDialog.FontName);
end;
{$ENDIF}

end.
