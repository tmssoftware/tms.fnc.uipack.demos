unit UDemo;

{ TMS FNC UI Pack - Object Inspector

  Six controls wait in the preview area; the one picked in the settings shows and the object inspector lists its
  published properties. A value changed in the inspector applies to the control at once. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText,
  VCL.TMSFNCComboBox, VCL.TMSFNCButton, VCL.TMSFNCListBox, VCL.TMSFNCImage, VCL.TMSFNCTreeView, VCL.TMSFNCPlanner,
  VCL.TMSFNCBitmapContainer, VCL.TMSFNCObjectInspector,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText,
  FMX.TMSFNCComboBox, FMX.TMSFNCButton, FMX.TMSFNCListBox, FMX.TMSFNCImage, FMX.TMSFNCTreeView, FMX.TMSFNCPlanner,
  FMX.TMSFNCBitmapContainer, FMX.TMSFNCObjectInspector,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    InspectCaption: TTMSFNCHTMLText;
    ControlCombo: TTMSFNCComboBox;
    InspectNote: TTMSFNCHTMLText;
    Inspector: TTMSFNCObjectInspector;
    Preview: TTMSFNCPanel;
    PreviewButton: TTMSFNCButton;
    PreviewText: TTMSFNCHTMLText;
    PreviewList: TTMSFNCListBox;
    PreviewImage: TTMSFNCImage;
    PreviewTree: TTMSFNCTreeView;
    PreviewPlanner: TTMSFNCPlanner;
    Pictures: TTMSFNCBitmapContainer;
    procedure FormCreate(Sender: TObject);
    procedure ControlComboChange(Sender: TObject);
  private
    FPreviews: array of TControl;
    procedure ShowPreview;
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

procedure TForm1.FormCreate(Sender: TObject);
begin
  { in the order of the items of ControlCombo }
  FPreviews := [PreviewButton, PreviewText, PreviewList, PreviewImage, PreviewTree, PreviewPlanner];
  PreviewTree.InitSample;
  PreviewPlanner.InitSample;
  ShowPreview;
end;

procedure TForm1.ControlComboChange(Sender: TObject);
begin
  ShowPreview;
  ShowLastAction('Inspecting ' + FPreviews[ControlCombo.ItemIndex].ClassName);
end;

procedure TForm1.ShowPreview;
var
  I: Integer;
begin
  for I := 0 to High(FPreviews) do
    FPreviews[I].Visible := I = ControlCombo.ItemIndex;
  if FPreviews[ControlCombo.ItemIndex] = PreviewImage then
    PreviewImage.Bitmap.Assign(Pictures.RandomBitmap);
  Inspector.&Object := FPreviews[ControlCombo.ItemIndex];
end;

end.
