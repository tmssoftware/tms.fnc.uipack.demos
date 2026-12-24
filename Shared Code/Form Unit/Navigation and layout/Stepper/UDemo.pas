unit UDemo;

{ TMS FNC UI Pack - Stepper

  A checkout in five steps: the stepper shows where the customer is, the Back and Next buttons move the active
  step and the page below follows. Steps can be numbered, carry an icon or shrink to dots; a step can be marked
  done, in error or disabled; a vertical stepper suits a side panel. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCStepper,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCStepper,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox,
  WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCStepper,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    MarkerCaption: TTMSFNCHTMLText;
    NumberRadio: TTMSFNCRadioButton;
    IconRadio: TTMSFNCRadioButton;
    DotRadio: TTMSFNCRadioButton;
    LabelCaption: TTMSFNCHTMLText;
    BelowRadio: TTMSFNCRadioButton;
    RightRadio: TTMSFNCRadioButton;
    BehaviourCaption: TTMSFNCHTMLText;
    ClickCheck: TTMSFNCCheckBox;
    AnimateCheck: TTMSFNCCheckBox;
    ErrorCheck: TTMSFNCCheckBox;
    SideNote: TTMSFNCHTMLText;
    SidePanel: TTMSFNCPanel;
    ProgressCaption: TTMSFNCHTMLText;
    SideStepper: TTMSFNCStepper;
    CheckoutStepper: TTMSFNCStepper;
    NavBar: TTMSFNCPanel;
    NextButton: TTMSFNCButton;
    BackButton: TTMSFNCButton;
    PageText: TTMSFNCHTMLText;
    procedure SettingChange(Sender: TObject);
    procedure StepChanged(Sender: TObject);
    procedure BackClick(Sender: TObject);
    procedure NextClick(Sender: TObject);
  private
    procedure ShowPage;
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
  { the page of each step }
  Pages: array[0..4] of string = (
    '<b>Cart</b><br><br>3 items, 247.00 EUR. Change quantities or remove items before you continue.',
    '<b>Account</b><br><br>You are signed in as ada@example.com. The order confirmation goes to this address.',
    '<b>Shipping</b><br><br>Delivery to the address on file in 2 to 3 working days; express delivery is available.',
    '<b>Payment</b><br><br>Card, bank transfer or invoice. Nothing is charged before the order is reviewed.',
    '<b>Review</b><br><br>Everything is in place. Place the order with the button below the stepper.');
  { the step the error setting marks }
  PaymentStep = 3;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  CheckoutStepper.BeginUpdate;
  if IconRadio.Checked then
    CheckoutStepper.MarkerStyle := smsIcon
  else if DotRadio.Checked then
    CheckoutStepper.MarkerStyle := smsDot
  else
    CheckoutStepper.MarkerStyle := smsNumber;
  if RightRadio.Checked then
    CheckoutStepper.LabelPlacement := slpRight
  else
    CheckoutStepper.LabelPlacement := slpBelow;
  if ClickCheck.Checked then
    CheckoutStepper.ClickMode := stcmDone
  else
    CheckoutStepper.ClickMode := stcmNone;
  CheckoutStepper.Animate := AnimateCheck.Checked;
  if ErrorCheck.Checked then
    CheckoutStepper.Steps[PaymentStep].State := sstError
  else
    CheckoutStepper.Steps[PaymentStep].State := sstAuto;
  CheckoutStepper.EndUpdate;
  SideStepper.Animate := AnimateCheck.Checked;
  SideStepper.Steps[PaymentStep].State := CheckoutStepper.Steps[PaymentStep].State;
end;

procedure TForm1.ShowPage;
begin
  PageText.Text := Pages[CheckoutStepper.ActiveStep];
  SideStepper.ActiveStep := CheckoutStepper.ActiveStep;
  BackButton.Enabled := CheckoutStepper.ActiveStep > 0;
  if CheckoutStepper.ActiveStep = High(Pages) then
    NextButton.Text := 'Place order'
  else
    NextButton.Text := 'Next';
  ShowLastAction('Step ' + IntToStr(CheckoutStepper.ActiveStep + 1) + ' of ' + IntToStr(Length(Pages)) + ': ' +
    CheckoutStepper.Steps[CheckoutStepper.ActiveStep].Text);
end;

procedure TForm1.StepChanged(Sender: TObject);
begin
  ShowPage;
end;

procedure TForm1.BackClick(Sender: TObject);
begin
  if CheckoutStepper.ActiveStep > 0 then
    CheckoutStepper.ActiveStep := CheckoutStepper.ActiveStep - 1;
end;

procedure TForm1.NextClick(Sender: TObject);
begin
  if CheckoutStepper.ActiveStep < High(Pages) then
    CheckoutStepper.ActiveStep := CheckoutStepper.ActiveStep + 1
  else
  begin
    PageText.Text := '<b>Thank you</b><br><br>The order is placed. Every step shows as done.';
    ShowLastAction('Order placed');
  end;
end;

end.
