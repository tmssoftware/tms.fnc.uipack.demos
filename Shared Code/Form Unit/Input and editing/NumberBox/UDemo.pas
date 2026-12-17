unit UDemo;

{ TMS FNC UI Pack - NumberBox

  Numeric input done right: integers, decimals, currency and percentages with spin buttons in three styles,
  a minimum and a maximum, a prefix or a suffix as the unit, an optional empty value and a placeholder. Type
  an expression such as 12*3+4 and the box shows the result before Enter confirms it; a value out of range or
  an invalid expression shows the error state. OnValidate adds the application's own rules. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCNumberBox,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCNumberBox,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton,
  WEBLib.TMSFNCNumberBox,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    SpinCaption: TTMSFNCHTMLText;
    NoneRadio: TTMSFNCRadioButton;
    InlineRadio: TTMSFNCRadioButton;
    StackedRadio: TTMSFNCRadioButton;
    SidesRadio: TTMSFNCRadioButton;
    ClearCheck: TTMSFNCCheckBox;
    SpinNote: TTMSFNCHTMLText;
    OrderCaption: TTMSFNCHTMLText;
    OrderText: TTMSFNCHTMLText;
    BoxesCard: TTMSFNCPanel;
    OrderColumn: TTMSFNCPanel;
    QuantityCaption: TTMSFNCHTMLText;
    QuantityBox: TTMSFNCNumberBox;
    PriceCaption: TTMSFNCHTMLText;
    PriceBox: TTMSFNCNumberBox;
    DiscountCaption: TTMSFNCHTMLText;
    DiscountBox: TTMSFNCNumberBox;
    TotalCaption: TTMSFNCHTMLText;
    TotalBox: TTMSFNCNumberBox;
    UnitColumn: TTMSFNCPanel;
    WeightCaption: TTMSFNCHTMLText;
    WeightBox: TTMSFNCNumberBox;
    TemperatureCaption: TTMSFNCHTMLText;
    TemperatureBox: TTMSFNCNumberBox;
    OptionalCaption: TTMSFNCHTMLText;
    OptionalBox: TTMSFNCNumberBox;
    DisabledCaption: TTMSFNCHTMLText;
    DisabledBox: TTMSFNCNumberBox;
    procedure SettingChange(Sender: TObject);
    procedure BoxChange(Sender: TObject);
    procedure TemperatureValidate(Sender: TObject; AValue: Double; var AState: TTMSFNCValidationState);
  private
    FShown: Boolean;
    procedure UpdateTotal;
  protected
    procedure DoShow; override;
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

{ Empty is not a published property; the last action only reports what the user does }
procedure TForm1.DoShow;
begin
  inherited;
  OptionalBox.Empty := True;
  UpdateTotal;
  FShown := True;
end;

{ every box takes the settings except the read only total, which has no spin buttons }
procedure TForm1.SettingChange(Sender: TObject);
var
  I: Integer;
  b: TTMSFNCNumberBox;
  sb: TTMSFNCNumberBoxSpinButtons;
begin
  if csLoading in ComponentState then
    Exit;
  sb := nbsbInline;
  if NoneRadio.Checked then
    sb := nbsbNone
  else if StackedRadio.Checked then
    sb := nbsbStacked
  else if SidesRadio.Checked then
    sb := nbsbSides;
  for I := 0 to ComponentCount - 1 do
  begin
    if not (Components[I] is TTMSFNCNumberBox) or (Components[I] = TotalBox) then
      Continue;
    b := TTMSFNCNumberBox(Components[I]);
    b.SpinButtons := sb;
    b.ShowClearButton := ClearCheck.Checked;
  end;
  if Sender = ClearCheck then
    ShowLastAction('Clear button: ' + OnOff[ClearCheck.Checked])
  else if (Sender as TTMSFNCRadioButton).Checked then
    ShowLastAction('Spin buttons: ' + (Sender as TTMSFNCRadioButton).Text);
end;

procedure TForm1.BoxChange(Sender: TObject);
begin
  UpdateTotal;
  if FShown and (Sender <> TotalBox) then
    ShowLastAction('Value changed: ' + FormatFloat('0.##', (Sender as TTMSFNCNumberBox).Value));
end;

procedure TForm1.TemperatureValidate(Sender: TObject; AValue: Double; var AState: TTMSFNCValidationState);
begin
  if AValue >= 38 then
    AState := vlsWarning
  else if AValue < 35 then
    AState := vlsError
  else
    AState := vlsValid;
end;

procedure TForm1.UpdateTotal;
var
  t: Double;
begin
  { OnChange also fires while the form loads, before the last box exists }
  if (csLoading in ComponentState) or not Assigned(TotalBox) then
    Exit;

  t := QuantityBox.Value * PriceBox.Value * (1 - DiscountBox.Value / 100);
  TotalBox.Value := t;
  OrderText.Text := FormatFloat('0', QuantityBox.Value) + ' x ' + FormatFloat('0.00', PriceBox.Value) + ' EUR, ' +
    FormatFloat('0.0', DiscountBox.Value) + '% off<br><b>' + FormatFloat('#,##0.00', t) + ' EUR</b>';
end;

end.
