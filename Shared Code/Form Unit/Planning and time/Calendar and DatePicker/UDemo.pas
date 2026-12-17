unit UDemo;

{ TMS FNC UI Pack - Calendar and DatePicker

  demo-colors: LookCalendar, LookPicker (the own green look and the yellow meeting badges are the subject)

  Two calendars, each with a date picker below it. The left calendar and its picker follow each other through their
  events (a selected date, a month or a year changed in one moves the other); with "Select several dates" the
  selected dates list fills. The settings choose what the header arrows move by, including a custom step of ten years
  (OnCustomNavigation). The right calendar and picker carry event badges with a hint, an own look (OnCustomArrowDraw
  for the custom drawn arrows) and an editable picker field. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.DateUtils, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText,
  VCL.TMSFNCCheckBox, VCL.TMSFNCComboBox, VCL.TMSFNCPanel, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent,
  VCL.TMSFNCBitmapContainer, VCL.TMSFNCCustomScrollControl, VCL.TMSFNCListBox, VCL.TMSFNCCalendar,
  VCL.TMSFNCDatePicker,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.DateUtils, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText,
  FMX.TMSFNCCheckBox, FMX.TMSFNCComboBox, FMX.TMSFNCPanel, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent,
  FMX.TMSFNCBitmapContainer, FMX.TMSFNCCustomScrollControl, FMX.TMSFNCListBox, FMX.TMSFNCCalendar,
  FMX.TMSFNCDatePicker,
  {$ENDIF}
  UDemoFrame;

type
  { the parts of a calendar's look }
  TLookParts = record
    Header: TTMSFNCCalendarHeader;
    Footer: TTMSFNCCalendarFooter;
    Weeks: TTMSFNCCalendarWeekNumberAppearance;
    DayNames: TTMSFNCCalendarDayNameAppearance;
    Dates: TTMSFNCCalendarDateAppearance;
    Lines: TTMSFNCCalendarLineAppearance;
    Fill: TTMSFNCGraphicsFill;
    Stroke: TTMSFNCGraphicsStroke;
  end;

  TForm1 = class(TDemoFrameForm)
    SyncSettingsCaption: TTMSFNCHTMLText;
    MultiSelectCheck: TTMSFNCCheckBox;
    SwipeCheck: TTMSFNCCheckBox;
    NavigationLabel: TTMSFNCHTMLText;
    NavigationCombo: TTMSFNCComboBox;
    LookSettingsCaption: TTMSFNCHTMLText;
    ColorsCheck: TTMSFNCCheckBox;
    EditableCheck: TTMSFNCCheckBox;
    ArrowLabel: TTMSFNCHTMLText;
    ArrowCombo: TTMSFNCComboBox;
    SyncColumn: TTMSFNCPanel;
    SyncCaption: TTMSFNCHTMLText;
    SyncCalendar: TTMSFNCCalendar;
    SyncPicker: TTMSFNCDatePicker;
    SelectedCaption: TTMSFNCHTMLText;
    SelectedList: TTMSFNCListBox;
    LookColumn: TTMSFNCPanel;
    LookCaption: TTMSFNCHTMLText;
    LookCalendar: TTMSFNCCalendar;
    LookPicker: TTMSFNCDatePicker;
    BadgeNote: TTMSFNCHTMLText;
    Images: TTMSFNCBitmapContainer;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure SyncCalendarSelectDate(Sender: TObject; ADate: TDate);
    procedure SyncCalendarSelectMultiDate(Sender: TObject; AStartDate, AEndDate: TDate);
    procedure SyncCalendarYearChanged(Sender: TObject; AYear: Integer);
    procedure SyncCalendarMonthChanged(Sender: TObject; AMonth: Integer);
    procedure SyncCalendarCustomNavigation(Sender: TObject; ADate, AFocusedDate: TDate; ADirection: Boolean);
    procedure SyncPickerDateSelected(Sender: TObject; ADate: TDate);
    procedure SyncPickerYearChanged(Sender: TObject; AYear: Integer);
    procedure SyncPickerMonthChanged(Sender: TObject; AMonth: Integer);
    procedure SyncPickerCustomNavigation(Sender: TObject; ADate, AFocusedDate: TDate; ADirection: Boolean);
    procedure LookArrowDraw(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF; ADirection: Boolean);
  private
    procedure AddEvents(AEvents: TTMSFNCCalendarEvents);
    procedure ApplySettings;
    procedure ApplyLook;
    function CalendarParts(ACalendar: TTMSFNCCalendar): TLookParts;
    function PickerParts(APicker: TTMSFNCDatePicker): TLookParts;
    procedure ShowSelectedDates;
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

const
  OnOff: array[Boolean] of string = ('off', 'on');
  { the items of NavigationCombo and ArrowCombo }
  NavigationModes: array[0..3] of TTMSFNCCalendarNavigationMode = (nmFocusedDate, nmMonth, nmYear, nmCustom);
  ArrowTypes: array[0..3] of TTMSFNCCalendarArrowType = (atArrow, atTriangle, atBitmap, atCustom);
  { the custom navigation step }
  CustomYears = 10;

procedure TForm1.FormCreate(Sender: TObject);
begin
  SyncCalendar.Date := Date;
  LookCalendar.Date := Date;
  SyncPicker.SelectedDate := SyncCalendar.Date;
  LookPicker.SelectedDate := LookCalendar.Date;
  LookPicker.BadgeSize := 10;
  AddEvents(LookCalendar.Events);
  AddEvents(LookPicker.Events);
  ShowSelectedDates;
  ApplySettings;
end;

{ badges with a hint in the current month: birthdays red (the default badge), meetings yellow }
procedure TForm1.AddEvents(AEvents: TTMSFNCCalendarEvents);

  procedure Add(ADay, ABadge: Integer; const AHint: string; AMeeting: Boolean);
  var
    ev: TTMSFNCCalendarEventItem;
  begin
    ev := AEvents.Add;
    ev.Date := EncodeDate(YearOf(Date), MonthOf(Date), ADay);
    ev.BadgeValue := ABadge;
    ev.Hint := AHint;
    if AMeeting then
    begin
      ev.BadgeColor := gcYellow;
      ev.BadgeFontColor := gcBlack;
    end;
  end;

begin
  Add(3, 1, 'Linda''s birthday', False);
  Add(14, 2, 'Tom''s birthday' + sLineBreak + 'Jerry''s birthday', False);
  Add(26, 1, 'Wendy''s birthday', False);
  Add(12, 1, 'Meeting with a customer', True);
  Add(25, 1, 'Meeting with the staff', True);
end;

{ the settings panel into the calendars and pickers }
procedure TForm1.ApplySettings;
begin
  SyncCalendar.Interaction.MultiSelect := MultiSelectCheck.Checked;
  SyncCalendar.Interaction.SwipeOnHeader := SwipeCheck.Checked;
  SyncPicker.Interaction.SwipeOnHeader := SwipeCheck.Checked;
  SyncCalendar.Interaction.NavigationMode := NavigationModes[NavigationCombo.ItemIndex];
  SyncPicker.Interaction.NavigationMode := NavigationModes[NavigationCombo.ItemIndex];
  LookPicker.Editable := EditableCheck.Checked;
  LookCalendar.Header.Arrow.ArrowLeftType := ArrowTypes[ArrowCombo.ItemIndex];
  LookCalendar.Header.Arrow.ArrowRightType := ArrowTypes[ArrowCombo.ItemIndex];
  LookPicker.Header.Arrow.ArrowLeftType := ArrowTypes[ArrowCombo.ItemIndex];
  LookPicker.Header.Arrow.ArrowRightType := ArrowTypes[ArrowCombo.ItemIndex];
  ApplyLook;
end;

{ the parts of a calendar and of a date picker's calendar that make their look }
function LookParts(AHeader: TTMSFNCCalendarHeader; AFooter: TTMSFNCCalendarFooter;
  AWeeks: TTMSFNCCalendarWeekNumberAppearance; ADayNames: TTMSFNCCalendarDayNameAppearance;
  ADates: TTMSFNCCalendarDateAppearance; ALines: TTMSFNCCalendarLineAppearance; AFill: TTMSFNCGraphicsFill;
  AStroke: TTMSFNCGraphicsStroke): TLookParts;
begin
  Result.Header := AHeader;
  Result.Footer := AFooter;
  Result.Weeks := AWeeks;
  Result.DayNames := ADayNames;
  Result.Dates := ADates;
  Result.Lines := ALines;
  Result.Fill := AFill;
  Result.Stroke := AStroke;
end;

{ the own green look with week numbers and the days of the months around, or the theme's look of ASource }
procedure SetLook(const AParts, ASource: TLookParts; AOwn: Boolean);
begin
  AParts.Weeks.Visible := AOwn;
  AParts.Dates.ShowDaysBefore := AOwn;
  AParts.Dates.ShowDaysAfter := AOwn;
  if AOwn then
  begin
    AParts.Header.Fill.Color := gcSeagreen;
    AParts.Header.Stroke.Color := gcDarkgreen;
    AParts.Header.Font.Color := gcWhite;
    AParts.Header.Arrow.Color := gcWhite;
    AParts.Footer.Fill.Color := gcSeagreen;
    AParts.Footer.Stroke.Color := gcDarkgreen;
    AParts.Footer.Font.Color := gcWhite;
    AParts.Weeks.Fill.Color := gcMoneyGreen;
    AParts.Weeks.Font.Color := gcDarkgreen;
    AParts.DayNames.Fill.Color := gcMoneyGreen;
    AParts.DayNames.Font.Color := gcDarkgreen;
    AParts.Dates.Fill.Color := gcMoneyGreen;
    AParts.Dates.DateBeforeFill.Color := gcMoneyGreen;
    AParts.Dates.DateAfterFill.Color := gcMoneyGreen;
    AParts.Dates.Font.Color := gcBlack;
    AParts.Dates.DateBeforeFont.Color := gcDimgray;
    AParts.Dates.DateAfterFont.Color := gcDimgray;
    AParts.Dates.SelectedFill.Color := gcLimegreen;
    AParts.Dates.SelectedStroke.Color := gcLimegreen;
    AParts.Lines.Stroke.Color := gcDarkgreen;
    AParts.Fill.Color := gcMoneyGreen;
    AParts.Stroke.Color := gcDarkgreen;
  end
  else
  begin
    AParts.Header.Fill.Assign(ASource.Header.Fill);
    AParts.Header.Stroke.Assign(ASource.Header.Stroke);
    AParts.Header.Font.Assign(ASource.Header.Font);
    AParts.Header.Arrow.Color := ASource.Header.Arrow.Color;
    AParts.Footer.Fill.Assign(ASource.Footer.Fill);
    AParts.Footer.Stroke.Assign(ASource.Footer.Stroke);
    AParts.Footer.Font.Assign(ASource.Footer.Font);
    AParts.Weeks.Fill.Assign(ASource.Weeks.Fill);
    AParts.Weeks.Font.Assign(ASource.Weeks.Font);
    AParts.DayNames.Fill.Assign(ASource.DayNames.Fill);
    AParts.DayNames.Font.Assign(ASource.DayNames.Font);
    AParts.Dates.Fill.Assign(ASource.Dates.Fill);
    AParts.Dates.DateBeforeFill.Assign(ASource.Dates.DateBeforeFill);
    AParts.Dates.DateAfterFill.Assign(ASource.Dates.DateAfterFill);
    AParts.Dates.Font.Assign(ASource.Dates.Font);
    AParts.Dates.DateBeforeFont.Assign(ASource.Dates.DateBeforeFont);
    AParts.Dates.DateAfterFont.Assign(ASource.Dates.DateAfterFont);
    AParts.Dates.SelectedFill.Assign(ASource.Dates.SelectedFill);
    AParts.Dates.SelectedStroke.Assign(ASource.Dates.SelectedStroke);
    AParts.Lines.Stroke.Assign(ASource.Lines.Stroke);
    AParts.Fill.Assign(ASource.Fill);
    AParts.Stroke.Assign(ASource.Stroke);
  end;
end;

{ the right calendar and picker: the own look, or the theme's look as the left ones have it }
procedure TForm1.ApplyLook;
begin
  SetLook(CalendarParts(LookCalendar), CalendarParts(SyncCalendar), ColorsCheck.Checked);
  SetLook(PickerParts(LookPicker), PickerParts(SyncPicker), ColorsCheck.Checked);
end;

function TForm1.CalendarParts(ACalendar: TTMSFNCCalendar): TLookParts;
begin
  Result := LookParts(ACalendar.Header, ACalendar.Footer, ACalendar.WeekNumberAppearance, ACalendar.DayNameAppearance,
    ACalendar.DateAppearance, ACalendar.LineAppearance, ACalendar.Fill, ACalendar.Stroke);
end;

function TForm1.PickerParts(APicker: TTMSFNCDatePicker): TLookParts;
begin
  Result := LookParts(APicker.Header, APicker.Footer, APicker.WeekNumberAppearance, APicker.DayNameAppearance,
    APicker.DateAppearance, APicker.LineAppearance, APicker.CalendarFill, APicker.CalendarStroke);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ApplySettings;
  if Sender = NavigationCombo then
    ShowLastAction('The arrows move by: ' + NavigationCombo.Text)
  else if Sender = ArrowCombo then
    ShowLastAction('Header arrows: ' + ArrowCombo.Text)
  else
    ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

procedure TForm1.ShowSelectedDates;
var
  I: Integer;
begin
  SelectedList.BeginUpdate;
  try
    SelectedList.Items.Clear;
    for I := 0 to SyncCalendar.SelectedDates.Count - 1 do
      SelectedList.AddItem(DateToStr(SyncCalendar.SelectedDates.Items[I].Date));
  finally
    SelectedList.EndUpdate;
  end;
end;

procedure TForm1.SyncCalendarSelectDate(Sender: TObject; ADate: TDate);
begin
  ShowSelectedDates;
  SyncPicker.SelectedDate := ADate;
  ShowLastAction('Calendar: ' + DateToStr(ADate));
end;

procedure TForm1.SyncCalendarSelectMultiDate(Sender: TObject; AStartDate, AEndDate: TDate);
begin
  ShowSelectedDates;
  ShowLastAction('Calendar: ' + DateToStr(AStartDate) + ' to ' + DateToStr(AEndDate));
end;

procedure TForm1.SyncCalendarYearChanged(Sender: TObject; AYear: Integer);
begin
  SyncPicker.Year := SyncCalendar.Year;
end;

procedure TForm1.SyncCalendarMonthChanged(Sender: TObject; AMonth: Integer);
begin
  SyncPicker.Month := SyncCalendar.Month;
end;

procedure TForm1.SyncCalendarCustomNavigation(Sender: TObject; ADate, AFocusedDate: TDate; ADirection: Boolean);
begin
  if ADirection then
    SyncCalendar.Year := SyncCalendar.Year - CustomYears
  else
    SyncCalendar.Year := SyncCalendar.Year + CustomYears;
end;

procedure TForm1.SyncPickerDateSelected(Sender: TObject; ADate: TDate);
begin
  SyncCalendar.SelectADate(SyncPicker.SelectedDate);
  ShowSelectedDates;
  ShowLastAction('Date picker: ' + DateToStr(SyncPicker.SelectedDate));
end;

procedure TForm1.SyncPickerYearChanged(Sender: TObject; AYear: Integer);
begin
  SyncCalendar.Year := SyncPicker.Year;
end;

procedure TForm1.SyncPickerMonthChanged(Sender: TObject; AMonth: Integer);
begin
  SyncCalendar.Month := SyncPicker.Month;
end;

procedure TForm1.SyncPickerCustomNavigation(Sender: TObject; ADate, AFocusedDate: TDate; ADirection: Boolean);
begin
  if ADirection then
    SyncPicker.Year := SyncPicker.Year - CustomYears
  else
    SyncPicker.Year := SyncPicker.Year + CustomYears;
end;

{ the custom drawn header arrows of LookCalendar and LookPicker: a line with an arrow head }
procedure TForm1.LookArrowDraw(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF; ADirection: Boolean);
var
  pl, pr: TPointF;
  m: Single;
begin
  pl := PointF(ARect.Left, ARect.Top + ARect.Height / 2);
  pr := PointF(ARect.Right, ARect.Top + ARect.Height / 2);
  m := ARect.Left + ARect.Width / 2;
  AGraphics.Stroke.Width := 2;
  AGraphics.DrawLine(pl, pr);
  if ADirection then
  begin
    AGraphics.DrawLine(PointF(m, ARect.Top), pl);
    AGraphics.DrawLine(pl, PointF(m, ARect.Bottom));
  end
  else
  begin
    AGraphics.DrawLine(PointF(m, ARect.Top), pr);
    AGraphics.DrawLine(PointF(m, ARect.Bottom), pr);
  end;
end;

end.
