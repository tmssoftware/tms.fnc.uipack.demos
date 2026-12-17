unit UDemo;

{ TMS FNC UI Pack - ListEditor

  Two list editors. The first edits a list of words inline: type and press Enter to add one, move with the cursor keys,
  Delete removes one; "Get values" copies the words into the list box next to it. The second is read-only: its items
  carry an image and a value, and a click on an item shows that value. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCButton,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomScrollControl, VCL.TMSFNCListBox, VCL.TMSFNCListEditor,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCButton,
  FMX.TMSFNCCustomControl, FMX.TMSFNCCustomScrollControl, FMX.TMSFNCListBox, FMX.TMSFNCListEditor,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    EditCaption: TTMSFNCHTMLText;
    EditNote: TTMSFNCHTMLText;
    GetValuesButton: TTMSFNCButton;
    ReadOnlyCaption: TTMSFNCHTMLText;
    ReadOnlyNote: TTMSFNCHTMLText;
    EditTitle: TTMSFNCHTMLText;
    EditList: TTMSFNCListEditor;
    ValuesList: TTMSFNCListBox;
    ReadOnlyTitle: TTMSFNCHTMLText;
    ReadOnlyList: TTMSFNCListEditor;
    DetailText: TTMSFNCHTMLText;
    procedure FormCreate(Sender: TObject);
    procedure GetValuesButtonClick(Sender: TObject);
    procedure ReadOnlyListItemClick(Sender: TObject; AItemIndex: Integer);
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
  ReadOnlyList.SelectedItemIndex := 0;
  DetailText.Text := ReadOnlyList.Items[0].Value;
end;

procedure TForm1.GetValuesButtonClick(Sender: TObject);
var
  I: Integer;
begin
  ValuesList.Items.Clear;
  for I := 0 to EditList.Items.Count - 1 do
    ValuesList.Items.Add.Text := EditList.Items[I].Text;
  ShowLastAction(Format('%d values copied to the list box', [EditList.Items.Count]));
end;

procedure TForm1.ReadOnlyListItemClick(Sender: TObject; AItemIndex: Integer);
begin
  DetailText.Text := ReadOnlyList.Items[AItemIndex].Value;
  ShowLastAction('Item clicked: ' + ReadOnlyList.Items[AItemIndex].Text);
end;

end.
