unit USLDemo;

{ demo-colors: the highlight text colours (green, and the colour chosen with the swatch) are the subject of this demo }

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, VCL.TMSFNCCustomControl,
  VCL.TMSFNCSearchEdit, VCL.TMSFNCScrollControl, VCL.TMSFNCSearchList,
  Vcl.ExtCtrls, Vcl.StdCtrls, VCL.TMSFNCCheckedListBox, VCL.TMSFNCSpinEdit, VCL.TMSFNCListBox, VCL.TMSFNCTypes,
  VCL.TMSFNCCheckBox, VCL.TMSFNCEdit, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCPanel, VCL.TMSFNCTheme, VCL.TMSFNCThemeSelector, VCL.TMSFNCUtils;

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    DemoHeader: TTMSFNCPanel;
    DemoTitle: TTMSFNCHTMLText;
    DemoDescription: TTMSFNCHTMLText;
    DemoThemeSelector: TTMSFNCThemeSelector;
    GroupBox1: TTMSFNCPanel;
    Edit1: TTMSFNCEdit;
    ckSearchLimit: TTMSFNCCheckBox;
    SpinEdit1: TTMSFNCSpinEdit;
    GroupBox2: TTMSFNCPanel;
    Edit2: TTMSFNCEdit;
    ckDescr: TTMSFNCCheckBox;
    Panel1: TTMSFNCPanel;
    Shape1: TShape;
    ColorDialog1: TColorDialog;
    TMSFNCSearchList1: TTMSFNCSearchList;
    TMSFNCSearchList2: TTMSFNCSearchList;
    TMSFNCSearchEdit1: TTMSFNCSearchEdit;
    TMSFNCSearchEdit2: TTMSFNCSearchEdit;
    CheckListBox1: TTMSFNCCheckedListBox;
    procedure FormCreate(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure Edit2Change(Sender: TObject);
    procedure ckDescrClick(Sender: TObject);
    procedure Panel1Click(Sender: TObject);
    procedure CheckListBox1ItemCheckChanged(Sender: TObject; AItem: TTMSFNCCheckedListBoxItem);
    procedure ckSearchLimitClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure InitDictionaryList;
    procedure InitCarList;
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

// the data files sit in the project folder; a build in a platform subfolder (Win32\Debug) finds them two levels up
function DataFile(const AName: string): string;
begin
  if FileExists('.\' + AName) then
    Result := '.\' + AName
  else
    Result := '.\..\..\' + AName;
end;

procedure TForm1.CheckListBox1ItemCheckChanged(Sender: TObject; AItem: TTMSFNCCheckedListBoxItem);
var
  i: integer;
begin
  for i := 0 to CheckListBox1.Items.Count - 1 do
    begin
      TMSFNCSearchList2.Categories[i].Filter := not CheckListBox1.Checked[i];
    end;

  TMSFNCSearchList2.UpdateFilter;
end;

procedure TForm1.ckDescrClick(Sender: TObject);
begin
  if ckDescr.Checked then
    TMSFNCSearchList2.FilterCondition.FilterData := fdAll
  else
    TMSFNCSearchList2.FilterCondition.FilterData := fdText;
end;

procedure TForm1.ckSearchLimitClick(Sender: TObject);
begin
  if ckSearchLimit.Checked then
    TMSFNCSearchList1.FilterCondition.MaxCategoryItems := Round(SpinEdit1.Value)
  else
    TMSFNCSearchList1.FilterCondition.MaxCategoryItems := 0;
end;

procedure TForm1.Edit1Change(Sender: TObject);
begin
  TMSFNCSearchList1.FilterCondition.Text := Edit1.Text;
  TMSFNCSearchList1.UpdateFilter;
end;

procedure TForm1.Edit2Change(Sender: TObject);
begin
  TMSFNCSearchList2.FilterCondition.Text := Edit2.Text;
  TMSFNCSearchList2.UpdateFilter;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  InitCarList;
  InitDictionaryList;
end;

procedure TForm1.InitCarList;
var
  i,cat: integer;
  sli: TSearchListItem;
  sl,cols: TStringList;
begin
  sl := TStringList.Create;
  cols := TStringList.Create;
  cols.Delimiter := ',';
  cols.StrictDelimiter := true;

  sl.LoadFromFile(DataFile('carlist.txt'));

  TMSFNCSearchList2.ItemHeight := 70;
  TMSFNCSearchList2.Categories.Clear;
  TMSFNCSearchList2.Categories.Add('Ashcombe',0);
  TMSFNCSearchList2.Categories.Add('Arvena',1);
  TMSFNCSearchList2.Categories.Add('Brenmark',2);
  TMSFNCSearchList2.Categories.Add('Ferrova',3);
  TMSFNCSearchList2.Categories.Add('Marlowe',4);
  TMSFNCSearchList2.Categories.Add('Meridian',5);
  TMSFNCSearchList2.Categories.Add('Portavia',6);

  TMSFNCSearchList2.Columns.Clear;
  TMSFNCSearchList2.Columns.Add;
  TMSFNCSearchList2.Columns.Add;
  TMSFNCSearchList2.Columns[1].ControlFont := true;
  TMSFNCSearchList2.Appearance.DescriptionControlFont := false;
  TMSFNCSearchList2.Appearance.DescriptionFont.Style := [fsItalic];
  TMSFNCSearchList2.FilterCondition.Categories := true;
  TMSFNCSearchList2.FilterCondition.CategoryItems := true;
  TMSFNCSearchList2.FilterCondition.Column := 1;

  cat := -1;

  for i := 0 to sl.Count - 1 do
  begin
    cols.CommaText := sl.Strings[i];

    if StrToInt(cols[3]) <> cat then
    begin
      cat := StrToInt(cols[3]);
      sli := TMSFNCSearchList2.Items.Add;
      sli.ItemType := itCategory;
      sli.CategoryID := cat;
      sli.Captions[0] := TMSFNCSearchList2.Categories[cat].Caption;
    end;

    sli := TMSFNCSearchList2.Items.Add;

    sli.Captions[1] := cols[0];
    sli.Descriptions[1] := cols[1];
    sli.CategoryID := StrToInt(cols[3]);

    sli.Columns[0].Picture.LoadFromFile(DataFile(cols[2]));
  end;

  TMSFNCSearchList2.Items.Sort(1, sdUp, false);

  TMSFNCSearchList2.UpdateFilter;

  for i := 0 to TMSFNCSearchList2.Categories.Count - 1 do
  begin
    CheckListBox1.AddItem(TMSFNCSearchList2.Categories[i].Caption);
    CheckListBox1.Checked[i] := true;
  end;

  TMSFNCSearchList2.Appearance.HighlightFontStyle := [fsBold];

  TMSFNCSearchEdit2.FilterCondition.Column := 1;
  TMSFNCSearchEdit2.Columns.Assign(TMSFNCSearchList2.Columns);
  TMSFNCSearchEdit2.Categories.Assign(TMSFNCSearchList2.Categories);
  TMSFNCSearchEdit2.Items.Assign(TMSFNCSearchList2.Items);
  TMSFNCSearchEdit2.ItemHeight := 70;

end;

procedure TForm1.InitDictionaryList;
var
  i: integer;
  sli: TSearchListItem;
  sl: TStringList;
  prevc: char;
  s: string;
  catid: integer;
begin
  sl := TStringList.Create;
  sl.LoadFromFile(DataFile('dictionary.txt'));

  TMSFNCSearchList1.BeginUpdate;

  prevc := #0;
  catid := 0;

  for i := 0 to sl.Count - 1 do
  begin
    s := sl.Strings[i];

    if s[1] <> prevc then
    begin
      inc(catid);
      prevc := s[1];
      sli := TMSFNCSearchList1.Items.Add(Uppercase(prevc));
      sli.ItemType := itCategory;
      sli.CategoryID := catid;
    end;

    sli := TMSFNCSearchList1.Items.Add(sl.Strings[i]);
    sli.CategoryID := catid;
    sli.ImageIndexes[1] := Random(5);
  end;

  TMSFNCSearchList1.EndUpdate;

  sl.Free;

  TMSFNCSearchList1.FilterCondition.FilterType := mStartWord;
  TMSFNCSearchList1.FilterCondition.Column := 0;
  TMSFNCSearchList1.FilterCondition.AutoSelect := true;
  TMSFNCSearchList1.FilterCondition.CategoryItems := true;
  //TMSFNCSearchList1.FilterCondition.MaxCategoryItems := 10;
  TMSFNCSearchList1.FilterCondition.CaseSensitive := false;
  TMSFNCSearchList1.FilterCondition.Categories := true;

  TMSFNCSearchList1.Appearance.Banding := true;
  TMSFNCSearchList1.Appearance.HighlightColor := clNone;
  TMSFNCSearchList1.Appearance.HighlightTextColor := clGreen;
  TMSFNCSearchList1.Appearance.HighlightFontStyle := [fsBold];
  TMSFNCSearchList1.Appearance.FilterCount := fcShow;
  TMSFNCSearchList1.Appearance.FilterCountFont.Size := 7;

  TMSFNCSearchList1.UpdateFilter;

  TMSFNCSearchEdit1.FilterCondition.Assign(TMSFNCSearchList1.FilterCondition);
  TMSFNCSearchEdit1.Appearance.Assign(TMSFNCSearchList1.Appearance);

  TMSFNCSearchEdit1.Items.Assign(TMSFNCSearchList1.Items);

end;

procedure TForm1.Panel1Click(Sender: TObject);
begin
  if ColorDialog1.Execute then
  begin
    Shape1.Brush.Color := ColorDialog1.Color;
    TMSFNCSearchList2.Appearance.HighlightTextColor := ColorDialog1.Color;
    TMSFNCSearchEdit2.Appearance.HighlightTextColor := ColorDialog1.Color;
  end;

end;

end.
