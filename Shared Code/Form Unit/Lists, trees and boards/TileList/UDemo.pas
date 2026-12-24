unit UDemo;

{ TMS FNC UI Pack - TileList

  Fourteen app tiles, two of them two columns wide, in a tile list that shows them a page at a time or in one
  scrolling strip, horizontal or vertical. In pages the list can show a header and a footer with the page indicator
  and arrows. With dragging on, a tile dragged onto another swaps places with it. A click on a tile reports it as
  the last action. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomScrollControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCBitmapContainer,
  VCL.TMSFNCTileList,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton,
  FMX.TMSFNCCustomControl, FMX.TMSFNCCustomScrollControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCBitmapContainer,
  FMX.TMSFNCTileList,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox,
  WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomScrollControl,
  WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCBitmapContainer, WEBLib.TMSFNCTileList,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    NavigationCaption: TTMSFNCHTMLText;
    PagingRadio: TTMSFNCRadioButton;
    ScrollingRadio: TTMSFNCRadioButton;
    OrientationCaption: TTMSFNCHTMLText;
    HorizontalRadio: TTMSFNCRadioButton;
    VerticalRadio: TTMSFNCRadioButton;
    OptionsCaption: TTMSFNCHTMLText;
    HeaderCheck: TTMSFNCCheckBox;
    FooterCheck: TTMSFNCCheckBox;
    ArrowsCheck: TTMSFNCCheckBox;
    ReorderCaption: TTMSFNCHTMLText;
    DragCheck: TTMSFNCCheckBox;
    DragNote: TTMSFNCHTMLText;
    TileList: TTMSFNCTileList;
    Images: TTMSFNCBitmapContainer;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure TileListItemClick(Sender: TObject; AItemIndex: Integer);
  private
    procedure ApplySettings;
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
  Tiles: array[0..13] of string = ('Account', 'Alarm', 'Browser', 'Calendar', 'Contacts', 'Documents', 'Games', 'Map',
    'Media', 'Messages', 'Notes', 'Search', 'Settings', 'Store');

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
  it: TTMSFNCTileListItem;
begin
  TileList.BeginUpdate;
  try
    TileList.Items.Clear;
    for I := Low(Tiles) to High(Tiles) do
    begin
      it := TileList.Items.Add;
      it.Title := ' ';
      it.Description := Tiles[I];
      it.ImagePosition := tipTop;
      it.ImageHeight := 75;
      it.ImageName := LowerCase(Tiles[I]) + '.svg';
      { Calendar and Messages take two columns }
      if (I = 3) or (I = 9) then
        it.ColumnSpan := 2;
    end;
  finally
    TileList.EndUpdate;
  end;
  ApplySettings;
end;

{ the settings panel into the tile list; header, footer and arrows belong to the pages }
procedure TForm1.ApplySettings;
var
  paged: Boolean;
begin
  paged := PagingRadio.Checked;
  TileList.BeginUpdate;
  try
    if paged then
      TileList.NavigationMode := tlnmPage
    else
      TileList.NavigationMode := tlnmScroll;
    if HorizontalRadio.Checked then
      TileList.Orientation := tloHorizontal
    else
      TileList.Orientation := tloVertical;
    TileList.Header.Visible := paged and HeaderCheck.Checked;
    TileList.Footer.Visible := paged and FooterCheck.Checked;
    TileList.Header.ArrowLeft.Visible := ArrowsCheck.Checked;
    TileList.Header.ArrowRight.Visible := ArrowsCheck.Checked;
    TileList.Footer.ArrowLeft.Visible := ArrowsCheck.Checked;
    TileList.Footer.ArrowRight.Visible := ArrowsCheck.Checked;
    if DragCheck.Checked then
      TileList.ReorderMode := rmSwap
    else
      TileList.ReorderMode := rmNone;
  finally
    TileList.EndUpdate;
  end;
  HeaderCheck.Enabled := paged;
  FooterCheck.Enabled := paged;
  ArrowsCheck.Enabled := paged;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  { a radio button that is switched off reports the change too: only the one switched on applies }
  if (Sender is TTMSFNCRadioButton) and not TTMSFNCRadioButton(Sender).Checked then
    Exit;
  ApplySettings;
  if Sender is TTMSFNCRadioButton then
    ShowLastAction(TTMSFNCRadioButton(Sender).Text)
  else
    ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

procedure TForm1.TileListItemClick(Sender: TObject; AItemIndex: Integer);
begin
  ShowLastAction('Tile opened: ' + TileList.Items[AItemIndex].Description);
end;

end.
