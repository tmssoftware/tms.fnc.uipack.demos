unit UDemo;

{ TMS FNC UI Pack - TagEdit

  Tags as chips in an edit field: type a tag and press Enter or a comma, pick one from the suggestions that
  appear while typing, remove one with its cross or with Backspace. Uniform or automatic colours per tag, a
  maximum number of tags with a counter, a clear button, a single line that scrolls instead of wrapping, and
  OnBeforeAddTag to refuse or correct what is typed. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCTagEdit,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCTagEdit,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox,
  WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCTagEdit,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ColourCaption: TTMSFNCHTMLText;
    UniformRadio: TTMSFNCRadioButton;
    AutoRadio: TTMSFNCRadioButton;
    OptionsCaption: TTMSFNCHTMLText;
    WrapCheck: TTMSFNCCheckBox;
    ClearCheck: TTMSFNCCheckBox;
    CounterCheck: TTMSFNCCheckBox;
    DuplicatesCheck: TTMSFNCCheckBox;
    ValuesButton: TTMSFNCButton;
    EventsCaption: TTMSFNCHTMLText;
    LogText: TTMSFNCHTMLText;
    TagsCard: TTMSFNCPanel;
    SkillsCaption: TTMSFNCHTMLText;
    SkillsEdit: TTMSFNCTagEdit;
    RecipientsCaption: TTMSFNCHTMLText;
    RecipientsEdit: TTMSFNCTagEdit;
    LabelsCaption: TTMSFNCHTMLText;
    LabelsEdit: TTMSFNCTagEdit;
    ReadOnlyCaption: TTMSFNCHTMLText;
    ReadOnlyEdit: TTMSFNCTagEdit;
    procedure SettingChange(Sender: TObject);
    procedure TagAdded(Sender: TObject; AItem: TTMSFNCTagEditItem);
    procedure TagRemoved(Sender: TObject; const AText: string);
    procedure TagClick(Sender: TObject; AItem: TTMSFNCTagEditItem);
    procedure RecipientBeforeAdd(Sender: TObject; var AText: string; var AAllow: Boolean);
    procedure ValuesButtonClick(Sender: TObject);
  private
    procedure Log(const AText: string);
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

{ the colours of three labels are the application's own choice }
procedure TForm1.DoShow;
begin
  inherited;
  LabelsEdit.Tags[0].Color := gcCrimson;
  LabelsEdit.Tags[1].Color := gcSeagreen;
  LabelsEdit.Tags[4].Color := gcDarkorange;
  LabelsEdit.Tags[0].Removable := False;
end;

{ every tag edit of the form takes the settings }
procedure TForm1.SettingChange(Sender: TObject);
var
  I: Integer;
  te: TTMSFNCTagEdit;
begin
  if csLoading in ComponentState then
    Exit;
  for I := 0 to ComponentCount - 1 do
  begin
    if not (Components[I] is TTMSFNCTagEdit) then
      Continue;
    te := TTMSFNCTagEdit(Components[I]);
    te.BeginUpdate;
    if AutoRadio.Checked then
      te.ColorMode := tecmAuto
    else
      te.ColorMode := tecmUniform;
    te.Wrap := WrapCheck.Checked;
    te.ShowClearButton := ClearCheck.Checked and not te.ReadOnly;
    te.AllowDuplicates := DuplicatesCheck.Checked;
    te.EndUpdate;
  end;
  SkillsEdit.ShowCounter := CounterCheck.Checked;
end;

procedure TForm1.Log(const AText: string);
begin
  LogText.Text := AText + '<br>' + LogText.Text;
  ShowLastAction(AText);
end;

procedure TForm1.TagAdded(Sender: TObject; AItem: TTMSFNCTagEditItem);
begin
  Log('Added <b>' + AItem.Text + '</b>');
end;

procedure TForm1.TagRemoved(Sender: TObject; const AText: string);
begin
  Log('Removed <b>' + AText + '</b>');
end;

procedure TForm1.TagClick(Sender: TObject; AItem: TTMSFNCTagEditItem);
begin
  Log('Clicked <b>' + AItem.Text + '</b>');
end;

procedure TForm1.RecipientBeforeAdd(Sender: TObject; var AText: string; var AAllow: Boolean);
begin
  AText := LowerCase(Trim(AText));
  AAllow := (Pos('@', AText) > 1) and (Pos('.', AText) > Pos('@', AText));
  if not AAllow then
    Log('Refused <b>' + AText + '</b>: not an address');
end;

procedure TForm1.ValuesButtonClick(Sender: TObject);
begin
  { Text joins the tags with the first delimiter, as an application stores them }
  Log('Skills: ' + SkillsEdit.Text + '<br>Recipients: ' + RecipientsEdit.Text);
end;

end.
