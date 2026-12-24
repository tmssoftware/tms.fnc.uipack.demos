unit UDemo;

{ TMS FNC UI Pack - DataGrid Filter View (data grid)

  The filter view in the settings panel filters the grid of sample data: a name expression, status buttons in a control
  container and a calendar for the joined date, all in one filter text that the grid applies at every change. }

interface

uses
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCToolBar, FMX.TMSFNCCalendar, FMX.TMSFNCFilterView,
  TMS.TMSFNCFilterBuilder, TMS.TMSFNCFilterStructure, FMX.TMSFNCDataGridCell, FMX.TMSFNCDataGridData,
  FMX.TMSFNCDataGridBase, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid,
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    FilterView: TTMSFNCFilterView;
    NameFilter: TTMSFNCFilterViewExpressionValueEdit;
    StatusLabel: TTMSFNCFilterViewLabel;
    StatusFilter: TTMSFNCFilterViewControlContainer;
    OfficeBtn: TTMSFNCToolBarButton;
    AllBtn: TTMSFNCToolBarButton;
    FlightBtn: TTMSFNCToolBarButton;
    AbroadBtn: TTMSFNCToolBarButton;
    OnLeaveBtn: TTMSFNCToolBarButton;
    JoinedLabel: TTMSFNCFilterViewLabel;
    JoinedCalendar: TTMSFNCCalendar;
    Grid: TTMSFNCDataGrid;
    procedure FormCreate(Sender: TObject);
    procedure FilterViewFilterTextChanged(Sender: TObject; AFilterText: string);
    procedure JoinedCalendarSelectDate(Sender: TObject; ADate: TDate);
    procedure StatusBtnClick(Sender: TObject);
  private
    procedure ApplyFilter;
  end;

var
  Form1: TForm1;

implementation

{$R *.fmx}

procedure TForm1.FormCreate(Sender: TObject);
begin
  Grid.LoadSampleData;
  Grid.Options.Filtering.Advanced := True;
  Grid.Options.Filtering.Actions := [gdfaApplyAppearance];
  FilterView.AddCustomItemControl(JoinedCalendar, JoinedCalendar.SelectedDate, 'Joined', fdtDate, feoSmallerThanOrEqual);
  ApplyFilter;
end;

{ the status buttons: one is down, All (Tag -1) takes the status out of the filter }
procedure TForm1.StatusBtnClick(Sender: TObject);
const
  Statuses: array[0..3] of string = ('Office', 'Flight', 'Abroad', 'On Leave');
var
  idx: Integer;
begin
  idx := (Sender as TComponent).Tag;
  OfficeBtn.DownState := idx = 0;
  FlightBtn.DownState := idx = 1;
  AbroadBtn.DownState := idx = 2;
  OnLeaveBtn.DownState := idx = 3;
  StatusFilter.FilterExpression.AddToFilter := False;
  if idx >= 0 then
  begin
    StatusFilter.FilterExpression.FilterValue := Statuses[idx];
    StatusFilter.FilterExpression.AddToFilter := True;
  end;
end;

procedure TForm1.JoinedCalendarSelectDate(Sender: TObject; ADate: TDate);
begin
  FilterView.UpdateCustomItemControlValue(JoinedCalendar, ADate);
end;

procedure TForm1.FilterViewFilterTextChanged(Sender: TObject; AFilterText: string);
begin
  ApplyFilter;
end;

procedure TForm1.ApplyFilter;
begin
  if not Assigned(Grid) then
    Exit;
  Grid.ClearFilter;
  Grid.FilterBuilder.FilterText := FilterView.FilterText;
  Grid.ApplyFilter;
  ShowLastAction(Format('%d of %d rows shown', [Grid.RowCount - Grid.FixedRowCount - Grid.FilteredRowCount,
    Grid.RowCount - Grid.FixedRowCount]));
end;

end.
