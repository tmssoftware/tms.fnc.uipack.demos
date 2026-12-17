unit UDemo;

{ TMS FNC UI Pack - ResponsiveList

  Thirty-odd cars from carlist.txt (name, description, picture), shown as HTML items. The conditions on the list set
  the number of columns from the width: one below 250 pixels, then two, three and four from 750 pixels. Resize the
  window to see the columns follow; the search box hides the cars whose name does not match. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.StrUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCEdit,
  VCL.TMSFNCCustomControl, VCL.TMSFNCResponsiveList,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.StrUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCEdit,
  FMX.TMSFNCCustomControl, FMX.TMSFNCResponsiveList,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ColumnsCaption: TTMSFNCHTMLText;
    ColumnsNote: TTMSFNCHTMLText;
    SearchCaption: TTMSFNCHTMLText;
    SearchEdit: TTMSFNCEdit;
    CountText: TTMSFNCHTMLText;
    CarList: TTMSFNCResponsiveList;
    procedure FormCreate(Sender: TObject);
    procedure SearchEditChange(Sender: TObject);
  private
    FNames: TStringList;
  public
    destructor Destroy; override;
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

const
  CarFile = 'carlist.txt';

{ one car per line: name, description, picture file }
procedure TForm1.FormCreate(Sender: TObject);
var
  lines, col: TStringList;
  I: Integer;
begin
  FNames := TStringList.Create;
  lines := TStringList.Create;
  col := TStringList.Create;
  CarList.BeginUpdate;
  try
    col.StrictDelimiter := True;
    col.Delimiter := ',';
    lines.LoadFromFile(CarFile);
    CarList.Items.Clear;
    for I := 0 to lines.Count - 1 do
    begin
      col.DelimitedText := lines[I];
      FNames.Add(col[0]);
      CarList.Items.Add.Content := '<b>' + col[0] + '</b><br><img src="file://.\' + col[2] + '"><br><br>' + col[1];
    end;
  finally
    CarList.EndUpdate;
    col.Free;
    lines.Free;
  end;
  SearchEditChange(nil);
end;

destructor TForm1.Destroy;
begin
  FNames.Free;
  inherited;
end;

procedure TForm1.SearchEditChange(Sender: TObject);
var
  I, shown: Integer;
begin
  shown := 0;
  CarList.BeginUpdate;
  try
    for I := 0 to CarList.Items.Count - 1 do
    begin
      CarList.Items[I].Visible := ContainsText(FNames[I], SearchEdit.Text);
      if CarList.Items[I].Visible then
        Inc(shown);
    end;
  finally
    CarList.EndUpdate;
  end;
  CountText.Text := Format('%d of %d cars', [shown, CarList.Items.Count]);
  if Assigned(Sender) then
    ShowLastAction(Format('Search "%s": %d cars', [SearchEdit.Text, shown]));
end;

end.
