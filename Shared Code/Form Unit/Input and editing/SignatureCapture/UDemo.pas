unit UDemo;

{ TMS FNC UI Pack - Signature Capture

  Sign with the mouse, a pen or a finger. The pen colour and width are settings; the signature saves to and loads
  from a file with its strokes, or saves as an image. The clear button sits in the corner of the capture area. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCEdit,
  VCL.TMSFNCTrackBar, VCL.TMSFNCColorPicker, VCL.TMSFNCSignatureCapture,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCEdit,
  FMX.TMSFNCTrackBar, FMX.TMSFNCColorPicker, FMX.TMSFNCSignatureCapture,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    PenCaption: TTMSFNCHTMLText;
    PenColorLabel: TTMSFNCHTMLText;
    PenColorPicker: TTMSFNCColorPicker;
    PenWidthLabel: TTMSFNCHTMLText;
    PenWidthTrackBar: TTMSFNCTrackBar;
    FilesCaption: TTMSFNCHTMLText;
    SigFileLabel: TTMSFNCHTMLText;
    SigFileEdit: TTMSFNCEdit;
    SaveButton: TTMSFNCButton;
    LoadButton: TTMSFNCButton;
    ImageFileLabel: TTMSFNCHTMLText;
    ImageFileEdit: TTMSFNCEdit;
    SaveImageButton: TTMSFNCButton;
    Signature: TTMSFNCSignatureCapture;
    procedure PenColorPickerColorSelected(Sender: TObject; AColor: TTMSFNCGraphicsColor);
    procedure PenWidthTrackBarValueChanged(Sender: TObject; AValue: Single);
    procedure SaveButtonClick(Sender: TObject);
    procedure LoadButtonClick(Sender: TObject);
    procedure SaveImageButtonClick(Sender: TObject);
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

{ demo-colors: PenColorPicker (the pen colour palette), Signature.Pen.Color (the teal pen is the demo's starting colour, in sync with the picker) }

procedure TForm1.PenColorPickerColorSelected(Sender: TObject; AColor: TTMSFNCGraphicsColor);
begin
  Signature.Pen.Color := PenColorPicker.SelectedColor;
  ShowLastAction('Pen color changed');
end;

procedure TForm1.PenWidthTrackBarValueChanged(Sender: TObject; AValue: Single);
begin
  Signature.Pen.Width := AValue;
  ShowLastAction(Format('Pen width: %.0f', [AValue]));
end;

{ the files are written next to the application }
procedure TForm1.SaveButtonClick(Sender: TObject);
begin
  Signature.SaveToFile(SigFileEdit.Text);
  ShowLastAction('Signature saved to ' + SigFileEdit.Text);
end;

procedure TForm1.LoadButtonClick(Sender: TObject);
begin
  try
    Signature.LoadFromFile(SigFileEdit.Text);
    ShowLastAction('Signature loaded from ' + SigFileEdit.Text);
  except
    on E: Exception do
      ShowLastAction('Could not load ' + SigFileEdit.Text + ': ' + E.Message);
  end;
end;

procedure TForm1.SaveImageButtonClick(Sender: TObject);
begin
  Signature.SaveToImageFile(ImageFileEdit.Text);
  ShowLastAction('Signature saved as ' + ImageFileEdit.Text);
end;

end.
