unit UDemo;

{ TMS FNC UI Pack - StackPanel and FlowPanel

  Layout without pixel positions: a stack panel puts its controls in a column or a row with a gap, aligns them
  across the axis and justifies them along it; a flow panel lets them flow like words and wrap to the next line.
  Both can size themselves to their content. Resize the window and watch the chips reflow. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCEdit,
  VCL.TMSFNCToolBar, VCL.TMSFNCStackPanel,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCEdit,
  FMX.TMSFNCToolBar, FMX.TMSFNCStackPanel,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox,
  WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCEdit, WEBLib.TMSFNCToolBar, WEBLib.TMSFNCStackPanel,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    AlignCaption: TTMSFNCHTMLText;
    AlignStretchRadio: TTMSFNCRadioButton;
    AlignStartRadio: TTMSFNCRadioButton;
    AlignCenterRadio: TTMSFNCRadioButton;
    AlignEndRadio: TTMSFNCRadioButton;
    JustifyCaption: TTMSFNCHTMLText;
    JustifyStartRadio: TTMSFNCRadioButton;
    JustifyCenterRadio: TTMSFNCRadioButton;
    JustifyEndRadio: TTMSFNCRadioButton;
    JustifySpaceRadio: TTMSFNCRadioButton;
    PanelsCaption: TTMSFNCHTMLText;
    GapCheck: TTMSFNCCheckBox;
    FrameCheck: TTMSFNCCheckBox;
    AddChipButton: TTMSFNCButton;
    RemoveChipButton: TTMSFNCButton;
    CountText: TTMSFNCHTMLText;
    FormColumn: TTMSFNCPanel;
    ColumnCaption: TTMSFNCHTMLText;
    FormStack: TTMSFNCStackPanel;
    NameEdit: TTMSFNCEdit;
    MailEdit: TTMSFNCEdit;
    PhoneEdit: TTMSFNCEdit;
    NewsletterCheck: TTMSFNCCheckBox;
    VerifyCheck: TTMSFNCCheckBox;
    SaveButton: TTMSFNCButton;
    ChipsColumn: TTMSFNCPanel;
    RowCaption: TTMSFNCHTMLText;
    ChipRow: TTMSFNCStackPanel;
    DraftChip: TTMSFNCToolBarButton;
    ReviewChip: TTMSFNCToolBarButton;
    ApprovedChip: TTMSFNCToolBarButton;
    PublishedChip: TTMSFNCToolBarButton;
    FlowCaption: TTMSFNCHTMLText;
    ChipFlow: TTMSFNCFlowPanel;
    DelphiChip: TTMSFNCToolBarButton;
    FMXChip: TTMSFNCToolBarButton;
    VCLChip: TTMSFNCToolBarButton;
    WEBCoreChip: TTMSFNCToolBarButton;
    CrossplatformChip: TTMSFNCToolBarButton;
    ThemesChip: TTMSFNCToolBarButton;
    ModernChip: TTMSFNCToolBarButton;
    HighDPIChip: TTMSFNCToolBarButton;
    DarkmodeChip: TTMSFNCToolBarButton;
    AccessibilityChip: TTMSFNCToolBarButton;
    TouchChip: TTMSFNCToolBarButton;
    KeyboardChip: TTMSFNCToolBarButton;
    DatabindingChip: TTMSFNCToolBarButton;
    LayoutChip: TTMSFNCToolBarButton;
    procedure SettingChange(Sender: TObject);
    procedure AddChipClick(Sender: TObject);
    procedure RemoveChipClick(Sender: TObject);
  private
    function Scaled(AValue: Integer): Integer;
    function ChipCount: Integer;
    procedure AddChip(const AText: string);
    procedure UpdateCount;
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
  { the chips the Add button cycles through }
  Tags: array[0..13] of string = ('Delphi', 'FMX', 'VCL', 'WEB Core', 'Cross-platform', 'Themes', 'Modern',
    'High DPI', 'Dark mode', 'Accessibility', 'Touch', 'Keyboard', 'Data binding', 'Layout');
  NarrowGap = 6;
  WideGap = 16;
  ChipHeight = 28;

function TForm1.Scaled(AValue: Integer): Integer;
begin
  {$IFDEF VCL}
  Result := Round(AValue * CurrentPPI / 96);
  {$ELSE}
  Result := AValue;
  {$ENDIF}
end;

procedure TForm1.SettingChange(Sender: TObject);
var
  Align: TTMSFNCLayoutPanelAlignment;
  Justify: TTMSFNCLayoutPanelJustify;
  Gap: Integer;
begin
  if csLoading in ComponentState then
    Exit;
  if AlignStartRadio.Checked then
    Align := lpaStart
  else if AlignCenterRadio.Checked then
    Align := lpaCenter
  else if AlignEndRadio.Checked then
    Align := lpaEnd
  else
    Align := lpaStretch;
  if JustifyCenterRadio.Checked then
    Justify := lpjCenter
  else if JustifyEndRadio.Checked then
    Justify := lpjEnd
  else if JustifySpaceRadio.Checked then
    Justify := lpjSpaceBetween
  else
    Justify := lpjStart;
  if GapCheck.Checked then
    Gap := WideGap
  else
    Gap := NarrowGap;
  FormStack.BeginUpdate;
  ChipRow.BeginUpdate;
  ChipFlow.BeginUpdate;
  FormStack.Alignment := Align;
  ChipRow.Alignment := Align;
  ChipFlow.ItemAlignment := Align;
  FormStack.Justify := Justify;
  ChipRow.Justify := Justify;
  ChipFlow.Justify := Justify;
  FormStack.Gap := Gap;
  ChipRow.Gap := Gap;
  ChipFlow.HorizontalGap := Gap;
  ChipFlow.VerticalGap := Gap;
  if FrameCheck.Checked then
  begin
    FormStack.Appearance.Stroke.Kind := gskSolid;
    ChipRow.Appearance.Stroke.Kind := gskSolid;
    ChipFlow.Appearance.Stroke.Kind := gskDash;
  end
  else
  begin
    FormStack.Appearance.Stroke.Kind := gskNone;
    ChipRow.Appearance.Stroke.Kind := gskNone;
    ChipFlow.Appearance.Stroke.Kind := gskNone;
  end;
  FormStack.EndUpdate;
  ChipRow.EndUpdate;
  ChipFlow.EndUpdate;
end;

function TForm1.ChipCount: Integer;
begin
  Result := ChipFlow.{$IFDEF FMX}ControlsCount{$ELSE}ControlCount{$ENDIF};
end;

procedure TForm1.UpdateCount;
begin
  CountText.Text := IntToStr(ChipCount) + ' chips in the flow panel';
end;

procedure TForm1.AddChip(const AText: string);
var
  Chip: TTMSFNCToolBarButton;
begin
  Chip := TTMSFNCToolBarButton.Create(Self);
  Chip.Parent := ChipFlow;
  Chip.Text := AText;
  Chip.Width := Scaled(24 + 7 * Length(AText));
  Chip.Height := Scaled(ChipHeight);
end;

procedure TForm1.AddChipClick(Sender: TObject);
var
  Text: string;
begin
  Text := Tags[ChipCount mod Length(Tags)] + ' ' + IntToStr(ChipCount + 1);
  AddChip(Text);
  UpdateCount;
  ShowLastAction('Chip added: ' + Text);
end;

procedure TForm1.RemoveChipClick(Sender: TObject);
var
  Chip: TControl;
begin
  if ChipCount > 0 then
  begin
    Chip := ChipFlow.Controls[ChipCount - 1];
    Chip.Free;
    ShowLastAction('Last chip removed');
  end;
  UpdateCount;
end;

end.
