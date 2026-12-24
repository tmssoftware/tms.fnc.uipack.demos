unit UDemo;

{ TMS FNC UI Pack - NavigationPanel

  A navigation panel with three entries: Grid (a button item), Treeview (a badge of the warning kind) and Image. Each
  entry shows its page next to the panel and carries two sections below the items, Appearance (a colour picker, an
  image and a calendar) and Settings (a button and a track bar), built in code. The settings switch the Modern and
  the Classic look, the compact mode and the logo of the theme in the header. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent,
  VCL.TMSFNCCustomScrollControl, VCL.TMSFNCLooks, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton,
  VCL.TMSFNCPanel, VCL.TMSFNCButton, VCL.TMSFNCTrackBar, VCL.TMSFNCImage, VCL.TMSFNCBitmapContainer,
  VCL.TMSFNCColorPicker, VCL.TMSFNCColorSelector, VCL.TMSFNCCalendar, VCL.TMSFNCNavigationPanel,
  VCL.TMSFNCTreeViewBase, VCL.TMSFNCTreeViewData, VCL.TMSFNCCustomTreeView, VCL.TMSFNCTreeView,
  VCL.TMSFNCDataGridCell, VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridBase, VCL.TMSFNCDataGridCore,
  VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent,
  FMX.TMSFNCCustomScrollControl, FMX.TMSFNCLooks, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton,
  FMX.TMSFNCPanel, FMX.TMSFNCButton, FMX.TMSFNCTrackBar, FMX.TMSFNCImage, FMX.TMSFNCBitmapContainer,
  FMX.TMSFNCColorPicker, FMX.TMSFNCColorSelector, FMX.TMSFNCCalendar, FMX.TMSFNCNavigationPanel,
  FMX.TMSFNCTreeViewBase, FMX.TMSFNCTreeViewData, FMX.TMSFNCCustomTreeView, FMX.TMSFNCTreeView,
  FMX.TMSFNCDataGridCell, FMX.TMSFNCDataGridData, FMX.TMSFNCDataGridBase, FMX.TMSFNCDataGridCore,
  FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    LookCaption: TTMSFNCHTMLText;
    ModernRadio: TTMSFNCRadioButton;
    ClassicRadio: TTMSFNCRadioButton;
    PanelCaption: TTMSFNCHTMLText;
    CompactCheck: TTMSFNCCheckBox;
    LogoCheck: TTMSFNCCheckBox;
    PanelNote: TTMSFNCHTMLText;
    NavigationPanel: TTMSFNCNavigationPanel;
    GridPage: TTMSFNCPanel;
    Grid: TTMSFNCDataGrid;
    TreePage: TTMSFNCPanel;
    Tree: TTMSFNCTreeView;
    ImagePage: TTMSFNCPanel;
    PageImage: TTMSFNCImage;
    Images: TTMSFNCBitmapContainer;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure NavigationPanelItemClick(Sender: TObject; AItemIndex: Integer);
    procedure NavigationPanelCompactItemClick(Sender: TObject; AItemIndex: Integer);
  private
    procedure AddSections(AItem: TTMSFNCNavigationPanelItem; const AImage: string);
    procedure ShowPage(AIndex: Integer);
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
  Entries: array[0..2] of string = ('Grid', 'Treeview', 'Image');

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
  it: TTMSFNCNavigationPanelItem;
begin
  Grid.LoadFromCSVData('CARS.CSV');
  for I := Low(Entries) to High(Entries) do
  begin
    it := NavigationPanel.Panels.Add;
    it.Text := Entries[I];
    it.CompactText := Entries[I];
    it.Bitmaps.AddBitmapName(Entries[I]);
    case I of
      0: it.Kind := pikButton;
      1:
      begin
        it.Text := Entries[I] + ' <b>(5 new items)</b>';
        it.Badge := '5';
        it.BadgeKind := tskWarning;
      end;
      2: it.Text := '<i>' + Entries[I] + '</i>';
    end;
    AddSections(it, Entries[I]);
  end;
  SettingChange(nil);
  NavigationPanel.ActivePanelIndex := 0;
  ShowPage(0);
end;

{ the Appearance and Settings sections of an entry, below the items }
procedure TForm1.AddSections(AItem: TTMSFNCNavigationPanelItem; const AImage: string);
var
  pnl: TTMSFNCPanel;
  btn: TTMSFNCButton;
  tr: TTMSFNCTrackBar;
  co: TTMSFNCColorPicker;
  img: TTMSFNCImage;
  cal: TTMSFNCCalendar;
  s: TTMSFNCPanelSection;
  y: {$IFDEF FMX}Single{$ELSE}Integer{$ENDIF};
begin
  s := AItem.Container.Sections.Add;
  s.Text := 'Appearance';
  s.Size := NavigationPanel.ScalePaintValue(250);
  pnl := TTMSFNCPanel.Create(Self);
  pnl.Header.Visible := False;
  co := TTMSFNCColorPicker.Create(pnl);
  co.Mode := csmExtended;
  co.Parent := pnl;
  co.SelectedColor := TMSFNCColorSelectorExtendedColorSet[18];
  img := TTMSFNCImage.Create(pnl);
  img.Parent := pnl;
  img.BitmapContainer := Images;
  img.Bitmaps.AddBitmapName(AImage);
  y := 10 + co.Height + 10;
  img.SetBounds(10, y, 75, 75);
  cal := TTMSFNCCalendar.Create(pnl);
  cal.Parent := pnl;
  cal.SetBounds(10 + img.Width + 10, y, 160, 180);
  co.SetBounds(10, 10, cal.Width + 10 + img.Width, co.Height);
  s.Control := pnl;

  s := AItem.Container.Sections.Add;
  s.Text := 'Settings';
  pnl := TTMSFNCPanel.Create(Self);
  pnl.Header.Visible := False;
  btn := TTMSFNCButton.Create(pnl);
  btn.Parent := pnl;
  btn.SetBounds(10, 10, 150, 30);
  btn.Text := 'Hello World!';
  tr := TTMSFNCTrackBar.Create(pnl);
  tr.Parent := pnl;
  tr.SetBounds(10, 10 + btn.Height + 10, btn.Width, tr.Height);
  tr.Value := 50;
  s.Control := pnl;
end;

procedure TForm1.ShowPage(AIndex: Integer);
begin
  GridPage.Visible := AIndex = 0;
  TreePage.Visible := AIndex = 1;
  ImagePage.Visible := AIndex = 2;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  { a radio button that is switched off reports the change too: only the one switched on applies }
  if (Sender is TTMSFNCRadioButton) and not TTMSFNCRadioButton(Sender).Checked then
    Exit;
  if ModernRadio.Checked then
    NavigationPanel.Look := lkModern
  else
    NavigationPanel.Look := lkClassic;
  NavigationPanel.CompactMode := CompactCheck.Checked;
  NavigationPanel.ShowLogo := LogoCheck.Checked;
  if Sender is TTMSFNCRadioButton then
    ShowLastAction('Look: ' + TTMSFNCRadioButton(Sender).Text)
  else if Sender is TTMSFNCCheckBox then
    ShowLastAction(TTMSFNCCheckBox(Sender).Text + ': ' + OnOff[TTMSFNCCheckBox(Sender).Checked]);
end;

procedure TForm1.NavigationPanelItemClick(Sender: TObject; AItemIndex: Integer);
begin
  ShowPage(AItemIndex);
  ShowLastAction('Entry: ' + Entries[AItemIndex]);
end;

procedure TForm1.NavigationPanelCompactItemClick(Sender: TObject; AItemIndex: Integer);
begin
  CompactCheck.Checked := False;
end;

end.
