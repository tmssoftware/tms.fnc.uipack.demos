unit UDemo;

{ TMS FNC UI Pack - MasterDetailLink

  Three controls follow each other through two TTMSFNCMasterDetailLink components set in the form file, without
  code: MasterDetailLink1 has the customers grid as its master and shows the orders of the current customer in the
  orders grid (template Grid, placement in the target); MasterDetailLink2 has a plain TDataSource as its master, the
  order list the orders grid shows, and shows the current order as a form in a detail view (template Form), hidden
  while there is no current order (HideTarget). The settings switch the placement of the orders to a drill-down in
  place of the customers and turn HideTarget and editing on or off; OnChange of both links reports to the Last
  action line. The data is the order data of the FNC Showcase (UShowcaseData). }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Data.DB,
  VCL.TMSFNCTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox,
  VCL.TMSFNCRadioButton, VCL.TMSFNCDataGrid, VCL.TMSFNCMasterDetail, VCL.TMSFNCDetailView,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, Data.DB,
  FMX.TMSFNCTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox,
  FMX.TMSFNCRadioButton, FMX.TMSFNCDataGrid, FMX.TMSFNCMasterDetail, FMX.TMSFNCDetailView,
  {$ENDIF}
  UShowcaseData, UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    Link1Caption: TTMSFNCHTMLText;
    Link1Note: TTMSFNCHTMLText;
    Link2Caption: TTMSFNCHTMLText;
    Link2Note: TTMSFNCHTMLText;
    PlacementCaption: TTMSFNCHTMLText;
    TargetRadio: TTMSFNCRadioButton;
    DrillRadio: TTMSFNCRadioButton;
    BehaviourCaption: TTMSFNCHTMLText;
    HideCheck: TTMSFNCCheckBox;
    EditCheck: TTMSFNCCheckBox;
    CustomersPanel: TTMSFNCPanel;
    CustomersCaption: TTMSFNCHTMLText;
    CustomersGrid: TTMSFNCDataGrid;
    OrdersPanel: TTMSFNCPanel;
    OrdersCaption: TTMSFNCHTMLText;
    OrdersGrid: TTMSFNCDataGrid;
    OrderCaption: TTMSFNCHTMLText;
    OrderForm: TTMSFNCDetailView;
    MasterDetailLink1: TTMSFNCMasterDetailLink;
    MasterDetailLink2: TTMSFNCMasterDetailLink;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure LinkChange(Sender: TObject; AReason: TTMSFNCMasterChangeReason);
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
  CountColumnWidth = 6;
  ReasonText: array[TTMSFNCMasterChangeReason] of string = ('another record', 'values changed', 'reloaded',
    'settings changed');

procedure TForm1.FormCreate(Sender: TObject);
var
  d: TShowcaseData;
begin
  { the grids show the columns that fit next to each other: the others stay in the data }
  d := ShowcaseData;
  d.CustomersLateAmount.Visible := False;
  d.CustomersRevenue.Visible := False;
  d.OrderListCustomer.Visible := False;
  d.OrderListRegion.Visible := False;
  { the counts need six characters: the width left in the 300 px grid goes to the customer name }
  d.CustomersLate.DisplayWidth := CountColumnWidth;
  d.CustomersOrderCount.DisplayWidth := CountColumnWidth;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  if DrillRadio.Checked then
    MasterDetailLink1.MasterDetail.Placement := mdpDrillDown
  else
    MasterDetailLink1.MasterDetail.Placement := mdpTarget;
  MasterDetailLink2.MasterDetail.HideTarget := HideCheck.Checked;
  MasterDetailLink2.MasterDetail.AllowEdit := EditCheck.Checked;
end;

procedure TForm1.LinkChange(Sender: TObject; AReason: TTMSFNCMasterChangeReason);
var
  current: string;
begin
  if Sender = MasterDetailLink1 then
    current := ShowcaseData.CustomersName.AsString
  else
    current := 'order ' + ShowcaseData.OrderListId.AsString;
  ShowLastAction('OnChange: ' + current + ', ' + ReasonText[AReason]);
end;

end.
