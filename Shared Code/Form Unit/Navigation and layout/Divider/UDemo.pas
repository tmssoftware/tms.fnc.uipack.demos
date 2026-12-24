unit UDemo;

{ TMS FNC UI Pack - Divider

  Dividers separate sections of a page: horizontal between blocks of content, vertical between columns, with or
  without a text at the start, the centre or the end, a solid or dashed line, indents and ends that fade out.
  The settings change every divider on the page. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCDivider,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCDivider,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton,
  WEBLib.TMSFNCDivider,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    TextCaption: TTMSFNCHTMLText;
    TextCheck: TTMSFNCCheckBox;
    StartRadio: TTMSFNCRadioButton;
    CenterRadio: TTMSFNCRadioButton;
    EndRadio: TTMSFNCRadioButton;
    LineCaption: TTMSFNCHTMLText;
    DashCheck: TTMSFNCCheckBox;
    FadeCheck: TTMSFNCCheckBox;
    IndentCheck: TTMSFNCCheckBox;
    SettingsNote: TTMSFNCHTMLText;
    ReleaseText: TTMSFNCHTMLText;
    NewDivider: TTMSFNCDivider;
    ControlsText: TTMSFNCHTMLText;
    DataDivider: TTMSFNCDivider;
    DataText: TTMSFNCHTMLText;
    PlainDivider: TTMSFNCDivider;
    ColumnsPanel: TTMSFNCPanel;
    DesktopPanel: TTMSFNCPanel;
    DesktopText: TTMSFNCHTMLText;
    OrDivider: TTMSFNCDivider;
    WebPanel: TTMSFNCPanel;
    WebText: TTMSFNCHTMLText;
    procedure SettingChange(Sender: TObject);
  private
    procedure ApplyDivider(ADivider: TTMSFNCDivider; const AText: string);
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
  { the line indent of an indented divider, in pixels }
  DividerIndent = 24;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ApplyDivider(NewDivider, 'New controls');
  ApplyDivider(DataDivider, 'Data');
  ApplyDivider(PlainDivider, '');
  ApplyDivider(OrDivider, 'or');
end;

procedure TForm1.ApplyDivider(ADivider: TTMSFNCDivider; const AText: string);
begin
  ADivider.BeginUpdate;
  if StartRadio.Checked then
    ADivider.TextPosition := dtpStart
  else if EndRadio.Checked then
    ADivider.TextPosition := dtpEnd
  else
    ADivider.TextPosition := dtpCenter;
  if TextCheck.Checked then
    ADivider.Text := AText
  else
    ADivider.Text := '';
  if DashCheck.Checked then
    ADivider.Appearance.Stroke.Kind := gskDash
  else
    ADivider.Appearance.Stroke.Kind := gskSolid;
  ADivider.Appearance.FadeEnds := FadeCheck.Checked;
  if IndentCheck.Checked then
  begin
    ADivider.Appearance.StartIndent := DividerIndent;
    ADivider.Appearance.EndIndent := DividerIndent;
  end
  else
  begin
    ADivider.Appearance.StartIndent := 0;
    ADivider.Appearance.EndIndent := 0;
  end;
  ADivider.EndUpdate;
end;

end.
