unit UDemo;

{ TMS FNC UI Pack - CardPanel

  Cards group related content: a header with a title and a description, a body that holds any controls and a
  footer for a status or an action. An accent bar at the top or the left marks the card, elevation gives it a
  shadow that rises when the mouse is over a clickable card. Click a card, its header or its footer to see which
  part was hit. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCCardPanel, VCL.TMSFNCStackPanel,
  VCL.TMSFNCProgressBar,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCCardPanel, FMX.TMSFNCStackPanel,
  FMX.TMSFNCProgressBar,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton,
  WEBLib.TMSFNCCardPanel, WEBLib.TMSFNCStackPanel, WEBLib.TMSFNCProgressBar,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    AccentCaption: TTMSFNCHTMLText;
    NoAccentRadio: TTMSFNCRadioButton;
    LeftAccentRadio: TTMSFNCRadioButton;
    TopAccentRadio: TTMSFNCRadioButton;
    ElevationCaption: TTMSFNCHTMLText;
    FlatRadio: TTMSFNCRadioButton;
    RaisedRadio: TTMSFNCRadioButton;
    PartsCaption: TTMSFNCHTMLText;
    DividerCheck: TTMSFNCCheckBox;
    FooterCheck: TTMSFNCCheckBox;
    ClickableCheck: TTMSFNCCheckBox;
    CardsRow: TTMSFNCStackPanel;
    StorageCard: TTMSFNCCardPanel;
    StorageStack: TTMSFNCStackPanel;
    PhotosCheck: TTMSFNCCheckBox;
    DocumentsCheck: TTMSFNCCheckBox;
    MusicCheck: TTMSFNCCheckBox;
    BuildCard: TTMSFNCCardPanel;
    BuildStack: TTMSFNCStackPanel;
    BuildText: TTMSFNCHTMLText;
    BuildProgress: TTMSFNCProgressBar;
    ReportCard: TTMSFNCCardPanel;
    ReportText: TTMSFNCHTMLText;
    CardsNote: TTMSFNCHTMLText;
    procedure SettingChange(Sender: TObject);
    procedure CardPartClick(Sender: TObject; APart: TTMSFNCCardPanelPart);
  private
    procedure ApplySettings(ACard: TTMSFNCCardPanel);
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
  { the shadow of a raised card, at rest and under the mouse }
  RaisedElevation = 2;
  RaisedHoverElevation = 4;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ApplySettings(StorageCard);
  ApplySettings(BuildCard);
  ApplySettings(ReportCard);
end;

procedure TForm1.ApplySettings(ACard: TTMSFNCCardPanel);
begin
  ACard.BeginUpdate;
  if LeftAccentRadio.Checked then
    ACard.Appearance.AccentPosition := capLeft
  else if TopAccentRadio.Checked then
    ACard.Appearance.AccentPosition := capTop
  else
    ACard.Appearance.AccentPosition := capNone;
  if RaisedRadio.Checked then
  begin
    ACard.Appearance.Elevation := RaisedElevation;
    ACard.Appearance.HoverElevation := RaisedHoverElevation;
  end
  else
  begin
    ACard.Appearance.Elevation := 0;
    ACard.Appearance.HoverElevation := 0;
  end;
  ACard.Header.ShowDivider := DividerCheck.Checked;
  ACard.Footer.Visible := FooterCheck.Checked;
  ACard.AllowClick := ClickableCheck.Checked;
  ACard.EndUpdate;
end;

procedure TForm1.CardPartClick(Sender: TObject; APart: TTMSFNCCardPanelPart);
const
  PartNames: array[TTMSFNCCardPanelPart] of string = ('nowhere', 'the header', 'the body', 'the footer',
    'the accent bar', 'the picture');
begin
  ShowLastAction(TTMSFNCCardPanel(Sender).Header.Text + ': ' + PartNames[APart]);
end;

end.
