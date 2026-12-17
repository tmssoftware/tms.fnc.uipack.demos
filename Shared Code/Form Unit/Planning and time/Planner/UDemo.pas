unit UDemo;

{ TMS FNC UI Pack - Planner

  demo-colors: Planner (today and the weekend drawn in their own colours in the OnBeforeDraw events are the subject)

  A planner with three resources (logos from a bitmap container) and items of the coming days with status colours.
  The settings switch the view between a day, a week and months, with or without the resources as groups, the time
  unit and the orientation. Double-click an empty slot to add an item and an item to edit it; drag to move, drag the
  edges to resize; a selected item shows the planner's tool bar. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.Math, System.DateUtils, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText,
  VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCComboBox, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent,
  VCL.TMSFNCBitmapContainer, VCL.TMSFNCPlannerBase, VCL.TMSFNCPlannerData, VCL.TMSFNCPlanner,
  VCL.TMSFNCPlannerToolBarPopup,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.Math, System.DateUtils, FMX.Types, FMX.Controls,
  FMX.Forms, FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText,
  FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCComboBox, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent,
  FMX.TMSFNCBitmapContainer, FMX.TMSFNCPlannerBase, FMX.TMSFNCPlannerData, FMX.TMSFNCPlanner,
  FMX.TMSFNCPlannerToolBarPopup,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ViewCaption: TTMSFNCHTMLText;
    DayRadio: TTMSFNCRadioButton;
    WeekRadio: TTMSFNCRadioButton;
    MonthRadio: TTMSFNCRadioButton;
    ResourceCheck: TTMSFNCCheckBox;
    LayoutCaption: TTMSFNCHTMLText;
    TimeUnitLabel: TTMSFNCHTMLText;
    TimeUnitCombo: TTMSFNCComboBox;
    OrientationLabel: TTMSFNCHTMLText;
    OrientationCombo: TTMSFNCComboBox;
    TodayCaption: TTMSFNCHTMLText;
    TodayText: TTMSFNCHTMLText;
    HintText: TTMSFNCHTMLText;
    Planner: TTMSFNCPlanner;
    Images: TTMSFNCBitmapContainer;
    procedure FormCreate(Sender: TObject);
    procedure ModeChange(Sender: TObject);
    procedure TimeUnitComboChange(Sender: TObject);
    procedure OrientationComboChange(Sender: TObject);
    procedure PlannerItemAnchorClick(Sender: TObject; AItem: TTMSFNCPlannerItem; AAnchor: string);
    procedure PlannerBeforeDrawPosition(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF; APosition: Integer;
      AKind: TTMSFNCPlannerCacheItemKind; var AAllow, ADefaultDraw: Boolean);
    procedure PlannerBeforeDrawTimeText(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF; AValue: Double;
      ARow: Integer; ASubUnit: Boolean; AKind: TTMSFNCPlannerCacheItemKind; AText: string; var AAllow: Boolean);
    procedure PlannerBeforeDrawPositionText(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF;
      APosition: Integer; AKind: TTMSFNCPlannerCacheItemKind; AText: string; var AAllow: Boolean);
    procedure PlannerBeforeDrawGroupText(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF; AGroup,
      AStartPosition, AEndPosition: Integer; AKind: TTMSFNCPlannerCacheItemKind; AText: string; var AAllow: Boolean);
  private
    FToolBarPopup: TTMSFNCPlannerToolBarPopup;
    procedure ChangeMode;
    procedure ChangeDisplayUnit;
    procedure AddItems;
    procedure DrawCustomPositionText(AGraphics: TTMSFNCGraphics; APosition: Integer);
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
  { the same visual size: FMX sizes are device independent pixels, VCL sizes points }
  {$IFDEF FMX}
  TimeFontSize = 18;
  SubUnitFontSize = 12;
  HeaderFontSize = 16;
  {$ELSE}
  TimeFontSize = 14;
  SubUnitFontSize = 8;
  HeaderFontSize = 12;
  {$ENDIF}

procedure TForm1.FormCreate(Sender: TObject);
var
  dt: TDateTime;
  I: Integer;
begin
  dt := Now;
  Planner.Stroke.Kind := gskNone;
  Planner.BeginUpdate;

  Planner.Interaction.KeyboardInsertMode := pkimSelection;
  Planner.Interaction.MouseInsertMode := pmimDialogAfterSelection;
  Planner.Interaction.UpdateMode := pumInplace;
  FToolBarPopup := TTMSFNCPlannerToolBarPopup.Create(Self);
  FToolBarPopup.Planner := Planner;
  Planner.ModeSettings.StartTime := dt;

  Planner.TimeLineAppearance.LeftFont.Style := [TFontStyle.fsBold];
  Planner.TimeLineAppearance.LeftFont.Size := TimeFontSize;
  Planner.TimeLineAppearance.LeftSubUnitFontSize := SubUnitFontSize;

  Planner.Positions.Count := 7;
  Planner.Positions.Format := 'dddd d';
  Planner.PositionsAppearance.TopFont.Size := HeaderFontSize;

  Planner.GroupsAppearance.TopFont.Size := HeaderFontSize;

  Planner.GridCellAppearance.Fill.Kind := gfkSolid;
  Planner.StretchScrollBars := False;

  TodayText.Text := FormatDateTime('d mmmm yyyy', dt) + ', week ' + IntToStr(WeekOf(dt));

  for I := 0 to Planner.Resources.Count - 1 do
  begin
    Planner.Resources[I].Name := Planner.Resources[I].Text;
    Planner.Resources[I].Text := '<img src="'+Planner.Resources[I].Text+'" height="45"/>';
  end;

  ChangeMode;
  Planner.EndUpdate;
  Planner.TimeLine.ViewStart := Int(Now) + EncodeTime(5, 0, 0, 0);
  AddItems;
end;

procedure TForm1.AddItems;
var
  dt: TDateTime;
  it: TTMSFNCPlannerItem;
  c: Double;
  I: Integer;
begin
  Planner.BeginUpdate;

  dt := Now;
  Planner.Items.Clear;
  c := 0;
  if (Planner.Mode = pmMultiDay) then
    c := 2;

  it := Planner.AddOrUpdateItem(Int(dt) + EncodeTime(6, 30, 0, 0), Int(dt) + EncodeTime(13, 0, 0, 0), 'Meeting with John',
    '<u>Necessities</u><br><ul><li>Notebook<li>Digital lineout<li>Model artwork</ul>');
  it.StatusKind := tskWarning;

  it := Planner.AddOrUpdateItem(Int(dt) + c + EncodeTime(13, 30, 0, 0), Int(dt) + c + EncodeTime(16, 30, 0, 0), 'Presentation', 'The new A3');
  it.Resource := 2;
  it.StatusKind := tskInfo;

  it := Planner.AddOrUpdateItem(Int(dt) + c + 1 + EncodeTime(20, 30, 0, 0), Int(dt) + c + 1 + EncodeTime(21, 30, 0, 0), 'Audi Conditions', '<ul><li>Update iOS application<li>Change Audi packs<li>Change online terms</ul>');
  it.Resource := 2;
  it.StatusKind := tskInfo;

  it := Planner.AddOrUpdateItem(Int(dt) + c + 1 + EncodeTime(9, 30, 0, 0), Int(dt) + c + 1 + EncodeTime(12, 45, 0, 0), 'Audi - Mercedes fusion', 'Meeting with Bruno Fierens for approval<br><a href="http://www.tmssoftware.com">http://www.tmssoftware.com</a>');
  it.Resource := 2;
  it.StatusKind := tskInfo;

  it := Planner.AddOrUpdateItem(Int(dt) + 1 + C + EncodeTime(5, 45, 0, 0), Int(dt) + 1 + c + EncodeTime(7, 35, 0, 0), 'Test drive',
    'Test drive of the new BMW i8');
  it.StatusKind := tskWarning;

  it := Planner.AddOrUpdateItem(Int(dt) + 1 + C + EncodeTime(9, 30, 0, 0), Int(dt) + 1 + c + EncodeTime(11, 35, 0, 0), 'Reminder',
    'Trip to Brussels to present the future of BMW');
  it.StatusKind := tskWarning;

  c := 0;
  if Planner.Mode = pmMultiResDay then
    c := -5;

  it := Planner.AddOrUpdateItem(Int(dt) + c + 6 + EncodeTime(12, 35, 0, 0), Int(dt) + c + 6 + EncodeTime(16, 50, 0, 0), 'Exposition', 'Mercedes exposition on the AMG GT Coupé');
  it.Resource := 1;
  it.StatusKind := tskSuccess;

  it := Planner.AddOrUpdateItem(Int(dt) + c + 5 + EncodeTime(8, 35, 0, 0), Int(dt) + c + 5 + EncodeTime(10, 50, 0, 0), 'Meeting', 'Meeting with sponsors for 2015');
  it.Resource := 1;
  it.StatusKind := tskSuccess;

  for I := 0 to Planner.Items.Count - 1 do
  begin
    it := Planner.Items[I];
    if (Planner.Mode = pmMonth) or (Planner.Mode = pmMultiMonth) then
    begin
      if Planner.Mode = pmMultiMonth then
        c := Random(100)
      else
        c := RandomRange(-20, 20);

      it.StartTime := it.StartTime + c;
      it.EndTime := it.EndTime + c + 6;
    end;

    {$IFNDEF IOS}
    it.Hint := it.Title;
    {$ENDIF}
    it.TitleFontColor := it.FontColor;
    it.ActiveColor := it.TitleColor;
    it.ActiveTitleFontColor := it.TitleFontColor;
    it.ActiveFontColor := it.FontColor;
  end;

  Planner.EndUpdate;
end;

procedure TForm1.ChangeDisplayUnit;
begin
  if (Planner.Mode <> pmMonth) and (Planner.Mode <> pmMultiMonth) then
  begin
    Planner.BeginUpdate;
    case TimeUnitCombo.ItemIndex of
      0: Planner.TimeLine.DisplayUnit := 5;
      1: Planner.TimeLine.DisplayUnit := 10;
      2: Planner.TimeLine.DisplayUnit := 12;
      3: Planner.TimeLine.DisplayUnit := 15;
      4: Planner.TimeLine.DisplayUnit := 20;
      5: Planner.TimeLine.DisplayUnit := 30;
      6: Planner.TimeLine.DisplayUnit := 60;
    end;
    Planner.TimeLine.DisplayEnd := 10000;
    Planner.EndUpdate;
  end;
end;

procedure TForm1.ChangeMode;
begin
  Planner.BeginUpdate;
  if ResourceCheck.Checked then
  begin
    if DayRadio.Checked then
    begin
      Planner.Mode := pmMultiResDay;
      Planner.Positions.Count := 3;
      Planner.Positions.Format := 'dddd d';
    end
    else if WeekRadio.Checked then
    begin
      Planner.Mode := pmMultiResDay;
      Planner.Positions.Count := 6;
      Planner.Positions.Format := 'dddd d';
    end
    else if MonthRadio.Checked then
    begin
      Planner.Mode := pmMonth;
      Planner.Positions.Count := 3;
      Planner.Positions.Format := 'mmmm';
    end;
  end
  else
  begin
    if DayRadio.Checked then
    begin
      Planner.Mode := pmMultiDay;
      Planner.Positions.Count := 1;
      Planner.Positions.Format := 'dddd d';
    end
    else if WeekRadio.Checked then
    begin
      Planner.Mode := pmMultiDay;
      Planner.Positions.Count := 7;
      Planner.Positions.Format := 'dddd d';
    end
    else if MonthRadio.Checked then
    begin
      Planner.Mode := pmMultiMonth;
      Planner.Positions.Count := 5;
      Planner.Positions.Format := 'mmmm';
    end;
  end;

  Planner.EndUpdate;
  if not MonthRadio.Checked then
    Planner.TimeLine.ViewStart := Int(Now) + EncodeTime(5, 0, 0, 0);

  ChangeDisplayUnit;
  AddItems;
end;

procedure TForm1.ModeChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ChangeMode;
  if Sender = ResourceCheck then
    ShowLastAction(ResourceCheck.Text + ': ' + OnOff[ResourceCheck.Checked])
  else
    ShowLastAction('View: ' + (Sender as TTMSFNCRadioButton).Text);
end;

procedure TForm1.TimeUnitComboChange(Sender: TObject);
begin
  ChangeDisplayUnit;
  ShowLastAction('Time unit: ' + TimeUnitCombo.Text);
end;

procedure TForm1.OrientationComboChange(Sender: TObject);
begin
  Planner.OrientationMode := TTMSFNCPlannerOrientationMode(OrientationCombo.ItemIndex);
  ShowLastAction('Orientation: ' + OrientationCombo.Text);
end;

procedure TForm1.DrawCustomPositionText(AGraphics: TTMSFNCGraphics; APosition: Integer);
begin
  if Int(Now) = Planner.PositionToDateTime(APosition) then
  begin
    AGraphics.Fill.Color := MakeGraphicsColor(50, 142, 238);
    AGraphics.Font.Style := [TFontStyle.fsBold];
  end
  else if DayOfTheWeek(Planner.PositionToDateTime(APosition)) in [6, 7] then
    AGraphics.Fill.Color := MakeGraphicsColor(203, 64, 64);
end;

procedure TForm1.PlannerBeforeDrawGroupText(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF; AGroup, AStartPosition,
  AEndPosition: Integer; AKind: TTMSFNCPlannerCacheItemKind; AText: string;
  var AAllow: Boolean);
begin
  if Planner.Mode = pmMultiResDay then
    DrawCustomPositionText(AGraphics, AStartPosition);
end;

procedure TForm1.PlannerBeforeDrawPosition(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF; APosition: Integer;
  AKind: TTMSFNCPlannerCacheItemKind; var AAllow, ADefaultDraw: Boolean);
begin
  if Planner.Mode = pmMultiResDay then
  begin
    AGraphics.Stroke.Kind := gskSolid;
    AGraphics.Stroke.Color := Planner.GridCellAppearance.VerticalStroke.Color;
    ADefaultDraw := False;
    AGraphics.DrawLine(PointF(ARect.Left, ARect.Top + 1), PointF(ARect.Right, ARect.Top + 1));
  end;
end;

procedure TForm1.PlannerBeforeDrawPositionText(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF; APosition: Integer;
  AKind: TTMSFNCPlannerCacheItemKind; AText: string; var AAllow: Boolean);
begin
  if (Planner.Mode = pmMultiDay) or (Planner.Mode = pmDay) then
    DrawCustomPositionText(AGraphics, APosition);
end;

procedure TForm1.PlannerBeforeDrawTimeText(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF; AValue: Double; ARow: Integer;
  ASubUnit: Boolean; AKind: TTMSFNCPlannerCacheItemKind; AText: string;
  var AAllow: Boolean);
begin
  if ASubUnit then
    AGraphics.Font.Style := [];

  if (Planner.Mode = pmMonth) then
  begin
    if Int(Now) = AValue then
    begin
      AGraphics.Fill.Color := MakeGraphicsColor(50, 142, 238);
      AGraphics.Font.Style := [TFontStyle.fsBold];
    end
    else if DayOfTheWeek(AValue) in [6, 7] then
      AGraphics.Fill.Color := MakeGraphicsColor(203, 64, 64);
  end;
end;

procedure TForm1.PlannerItemAnchorClick(Sender: TObject; AItem: TTMSFNCPlannerItem; AAnchor: string);
begin
  ShowLastAction('Link: ' + AAnchor);
end;

end.
