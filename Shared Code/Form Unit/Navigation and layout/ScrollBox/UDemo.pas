unit UDemo;

{ TMS FNC UI Pack - ScrollBox

  A scroll box with the themed overlay scroll bars: thin indicators that appear while scrolling and grow when
  the mouse comes near, or bars that are always there. Scroll with the wheel, by dragging the content, with
  inertia that keeps it rolling, or with the keyboard; a sticky control stays at the top while the content
  moves under it. The left box holds a long settings form, the right one tiles that scroll both ways. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCHTMLText,
  VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCEdit, VCL.TMSFNCHeaderControl,
  VCL.TMSFNCStackPanel, VCL.TMSFNCCardPanel, VCL.TMSFNCScrollBox,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCHTMLText,
  FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCEdit, FMX.TMSFNCHeaderControl,
  FMX.TMSFNCStackPanel, FMX.TMSFNCCardPanel, FMX.TMSFNCScrollBox,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCEdit,
  WEBLib.TMSFNCHeaderControl, WEBLib.TMSFNCStackPanel, WEBLib.TMSFNCCardPanel, WEBLib.TMSFNCScrollBox,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    BarsCaption: TTMSFNCHTMLText;
    AutoHideRadio: TTMSFNCRadioButton;
    AlwaysRadio: TTMSFNCRadioButton;
    NeverRadio: TTMSFNCRadioButton;
    ScrollingCaption: TTMSFNCHTMLText;
    DragCheck: TTMSFNCCheckBox;
    InertiaCheck: TTMSFNCCheckBox;
    SmoothCheck: TTMSFNCCheckBox;
    StickyCheck: TTMSFNCCheckBox;
    TopButton: TTMSFNCButton;
    LastButton: TTMSFNCButton;
    PositionCaption: TTMSFNCHTMLText;
    PositionText: TTMSFNCHTMLText;
    FormBox: TTMSFNCScrollBox;
    FormHeader: TTMSFNCHeaderControl;
    FormStack: TTMSFNCStackPanel;
    Field1Caption: TTMSFNCHTMLText;
    Field1Edit: TTMSFNCEdit;
    Field2Caption: TTMSFNCHTMLText;
    Field2Edit: TTMSFNCEdit;
    Field3Caption: TTMSFNCHTMLText;
    Field3Edit: TTMSFNCEdit;
    Field4Caption: TTMSFNCHTMLText;
    Field4Edit: TTMSFNCEdit;
    Field5Caption: TTMSFNCHTMLText;
    Field5Edit: TTMSFNCEdit;
    Field6Caption: TTMSFNCHTMLText;
    Field6Edit: TTMSFNCEdit;
    Field7Caption: TTMSFNCHTMLText;
    Field7Edit: TTMSFNCEdit;
    Field8Caption: TTMSFNCHTMLText;
    Field8Edit: TTMSFNCEdit;
    Field9Caption: TTMSFNCHTMLText;
    Field9Edit: TTMSFNCEdit;
    Field10Caption: TTMSFNCHTMLText;
    Field10Edit: TTMSFNCEdit;
    Field11Caption: TTMSFNCHTMLText;
    Field11Edit: TTMSFNCEdit;
    Field12Caption: TTMSFNCHTMLText;
    Field12Edit: TTMSFNCEdit;
    Field13Caption: TTMSFNCHTMLText;
    Field13Edit: TTMSFNCEdit;
    Field14Caption: TTMSFNCHTMLText;
    Field14Edit: TTMSFNCEdit;
    Field15Caption: TTMSFNCHTMLText;
    Field15Edit: TTMSFNCEdit;
    Field16Caption: TTMSFNCHTMLText;
    Field16Edit: TTMSFNCEdit;
    TilesBox: TTMSFNCScrollBox;
    TilesFlow: TTMSFNCFlowPanel;
    Tile1Card: TTMSFNCCardPanel;
    Tile2Card: TTMSFNCCardPanel;
    Tile3Card: TTMSFNCCardPanel;
    Tile4Card: TTMSFNCCardPanel;
    Tile5Card: TTMSFNCCardPanel;
    Tile6Card: TTMSFNCCardPanel;
    Tile7Card: TTMSFNCCardPanel;
    Tile8Card: TTMSFNCCardPanel;
    Tile9Card: TTMSFNCCardPanel;
    Tile10Card: TTMSFNCCardPanel;
    Tile11Card: TTMSFNCCardPanel;
    Tile12Card: TTMSFNCCardPanel;
    Tile13Card: TTMSFNCCardPanel;
    Tile14Card: TTMSFNCCardPanel;
    Tile15Card: TTMSFNCCardPanel;
    Tile16Card: TTMSFNCCardPanel;
    Tile17Card: TTMSFNCCardPanel;
    Tile18Card: TTMSFNCCardPanel;
    Tile19Card: TTMSFNCCardPanel;
    Tile20Card: TTMSFNCCardPanel;
    Tile21Card: TTMSFNCCardPanel;
    Tile22Card: TTMSFNCCardPanel;
    Tile23Card: TTMSFNCCardPanel;
    Tile24Card: TTMSFNCCardPanel;
    procedure SettingChange(Sender: TObject);
    procedure BoxScroll(Sender: TObject);
    procedure TopClick(Sender: TObject);
    procedure LastClick(Sender: TObject);
  private
    procedure ApplySettings(ABox: TTMSFNCScrollBox);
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

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ApplySettings(FormBox);
  ApplySettings(TilesBox);
  if StickyCheck.Checked then
    FormBox.StickyControl := FormHeader
  else
    FormBox.StickyControl := nil;
end;

procedure TForm1.ApplySettings(ABox: TTMSFNCScrollBox);
begin
  ABox.BeginUpdate;
  if AlwaysRadio.Checked then
    ABox.ScrollBarVisibility := sbvAlways
  else if NeverRadio.Checked then
    ABox.ScrollBarVisibility := sbvNever
  else
    ABox.ScrollBarVisibility := sbvAutoHide;
  ABox.DragScrolling := DragCheck.Checked;
  ABox.Inertia := InertiaCheck.Checked;
  ABox.SmoothScrolling := SmoothCheck.Checked;
  ABox.EndUpdate;
end;

procedure TForm1.BoxScroll(Sender: TObject);
begin
  PositionText.Text := 'Form: ' + IntToStr(Round(FormBox.ScrollY)) + ' of ' + IntToStr(Round(FormBox.MaxScrollY)) +
    '<br>Tiles: ' + IntToStr(Round(TilesBox.ScrollX)) + ', ' + IntToStr(Round(TilesBox.ScrollY)) +
    ' of ' + IntToStr(Round(TilesBox.MaxScrollX)) + ', ' + IntToStr(Round(TilesBox.MaxScrollY));
end;

procedure TForm1.TopClick(Sender: TObject);
begin
  FormBox.ScrollTo(0, 0, True);
  ShowLastAction('Form scrolled to the top');
end;

procedure TForm1.LastClick(Sender: TObject);
begin
  FormBox.ScrollInView(Field16Edit, True);
  ShowLastAction('Last field brought into view');
end;

end.
