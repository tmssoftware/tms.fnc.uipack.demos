unit UDemo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, VCL.TMSFNCTreeViewBase,
  VCL.TMSFNCTreeViewData, VCL.TMSFNCCustomTreeView, VCL.TMSFNCTreeView,
  VCL.TMSFNCImage, VCL.TMSFNCCustomScrollControl, VCL.TMSFNCDataGridData,
  VCL.TMSFNCCustomGrid, VCL.TMSFNCDataGrid, Vcl.ExtCtrls, VCL.TMSFNCCustomComponent,
  VCL.TMSFNCBitmapContainer, VCL.TMSFNCCustomControl, VCL.TMSFNCLooks, VCL.TMSFNCNavigationPanel, VCL.TMSFNCPanel,
  Vcl.StdCtrls, Vcl.ComCtrls, Vcl.TMSFNCColorPicker, VCL.TMSFNCColorSelector,
  VCL.TMSFNCCalendar, VCL.TMSFNCButton, VCL.TMSFNCTrackBar, VCL.TMSFNCTypes, VCL.TMSFNCUtils,
  VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCDataGridCell,
  System.Rtti, VCL.TMSFNCDataGridBase,
  VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridRenderer,
  VCL.TMSFNCHTMLText, VCL.TMSFNCTheme, VCL.TMSFNCThemeSelector;

type
  TForm5 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    DemoHeader: TTMSFNCPanel;
    DemoTitle: TTMSFNCHTMLText;
    DemoDescription: TTMSFNCHTMLText;
    DemoThemeSelector: TTMSFNCThemeSelector;
    TMSFNCNavigationPanel1: TTMSFNCNavigationPanel;
    TMSFNCBitmapContainer1: TTMSFNCBitmapContainer;
    Panel1: TTMSFNCPanel;
    Panel2: TTMSFNCPanel;
    Panel3: TTMSFNCPanel;
    TMSFNCDataGrid1: TTMSFNCDataGrid;
    TMSFNCTreeView1: TTMSFNCTreeView;
    TMSFNCImage1: TTMSFNCImage;
    procedure FormCreate(Sender: TObject);
    procedure TMSFNCNavigationPanel1CompactItemClick(Sender: TObject;
      AItemIndex: Integer);
    procedure TMSFNCNavigationPanel1ItemClick(Sender: TObject;
      AItemIndex: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form5: TForm5;

implementation

{$R *.dfm}

procedure TForm5.FormCreate(Sender: TObject);
var
  pnl: TTMSFNCPanel;
  btn: TTMSFNCButton;
  tr: TTMSFNCTrackBar;
  co: TTMSFNCColorPicker;
  img: TTMSFNCImage;
  I: Integer;
  cal: TTMSFNCCalendar;
const
  pnls: array[0..2] of string = ('Grid', 'Treeview', 'Image');
begin
  TMSFNCDataGrid1.LoadFromCSVData('CARS.csv');
  { 8.0: pill shaped items of the Modern look and the logo of the theme in the header (a theme generated from
    brand material carries one) }
  TMSFNCNavigationPanel1.Look := lkModern;
  TMSFNCNavigationPanel1.ShowLogo := True;
  for I := 0 to Length(pnls) -  1 do
  begin
    with TMSFNCNavigationPanel1.Panels.Add do
    begin
      Text := pnls[I];
      if I = 2 then
        Text := '<i><font color="gcRed" size="12">'+Text+'</font></i>';
      if I = 1 then
        Text := Text + ' <b><font color="gcGreen" size="12">(5 new items !)</font></b>';

      if I = 0 then
        Kind := pikButton;

      CompactText := pnls[I];
      Bitmaps.AddBitmapName(pnls[I]);
      if I = 1 then
        Badge := '5';
      { 8.0: the badge takes a status kind, coloured by the theme }
      if I = 1 then
        BadgeKind := tskWarning;
      with Container.Sections.Add do
      begin
        Text := 'Appearance';
        Size := TMSFNCNavigationPanel1.ScalePaintValue(250);
        pnl := TTMSFNCPanel.Create(Self);
        pnl.Header.Visible := False;
        co := TTMSFNCColorPicker.Create(pnl);
        co.Mode := csmExtended;
        co.Parent := pnl;
        co.Left := 10;
        co.Top := 10;
        co.SelectedColor := TMSFNCColorSelectorExtendedColorSet[18];
        img := TTMSFNCImage.Create(pnl);
        img.Parent := pnl;
        img.Left := 10;
        img.Top := co.Top + co.Height + 10;
        img.BitmapContainer := TMSFNCBitmapContainer1;
        img.Bitmaps.AddBitmapName(pnls[I]);
        img.Height := 75;
        img.Width := 75;
        cal := TTMSFNCCalendar.Create(pnl);
        cal.Parent := pnl;
        cal.Left := img.Left + img.Width + 10;
        cal.Top := img.Top;
        cal.Width := 150;
        cal.Height := 150;
        co.Width := cal.Width + 10 + img.Width;
        Control := pnl;
      end;
      with Container.Sections.Add do
      begin
        Text := 'Settings';
        pnl := TTMSFNCPanel.Create(Self);
        pnl.Header.Visible := False;
        btn := TTMSFNCButton.Create(pnl);
        btn.Parent := pnl;
        btn.Left := 10;
        btn.Top := 10;
        btn.Width := 150;
        btn.Height := 30;
        btn.Text := 'Hello World !';
        tr := TTMSFNCTrackBar.Create(pnl);
        tr.Parent := pnl;
        tr.Left := btn.Left;
        tr.Top := btn.Top + btn.Height + 10;
        tr.Width := btn.Width;
        tr.Value := 50;
        Control := pnl;
      end;
    end;
  end;

  Panel1.Visible := True;
  TMSFNCNavigationPanel1.ActivePanelIndex := 0;
end;

procedure TForm5.TMSFNCNavigationPanel1CompactItemClick(Sender: TObject;
  AItemIndex: Integer);
begin
  TMSFNCNavigationPanel1.CompactMode := False;
end;

procedure TForm5.TMSFNCNavigationPanel1ItemClick(Sender: TObject;
  AItemIndex: Integer);
begin
  Panel1.Visible := AItemIndex = 0;
  Panel2.Visible := AItemIndex = 1;
  Panel3.Visible := AItemIndex = 2;
end;

end.
