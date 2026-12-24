unit UDemo;

{ TMS FNC UI Pack - SearchList and SearchEdit

  demo-colors: HighlightPicker (the color of the matched text is the user's choice)

  Two search lists with a search edit above each: a dictionary (dictionary.txt) with a category per letter, banding
  and a count of the matches per letter, and a car list (carlist.txt) with a picture and a description per model and
  a category per brand. The filter box filters the list below it; the search edit drops its matches down as you
  type. The settings limit the dictionary results per letter, let the car filter search the descriptions too and pick
  the color of the matched text. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText,
  VCL.TMSFNCCheckBox, VCL.TMSFNCComboBox, VCL.TMSFNCEdit, VCL.TMSFNCPanel, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCToolBar, VCL.TMSFNCSearchList, VCL.TMSFNCSearchEdit,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText,
  FMX.TMSFNCCheckBox, FMX.TMSFNCComboBox, FMX.TMSFNCEdit, FMX.TMSFNCPanel, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCToolBar, FMX.TMSFNCSearchList, FMX.TMSFNCSearchEdit,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    DictionarySettingsCaption: TTMSFNCHTMLText;
    LimitCheck: TTMSFNCCheckBox;
    LimitLabel: TTMSFNCHTMLText;
    LimitCombo: TTMSFNCComboBox;
    CarSettingsCaption: TTMSFNCHTMLText;
    DescriptionCheck: TTMSFNCCheckBox;
    HighlightLabel: TTMSFNCHTMLText;
    HighlightPicker: TTMSFNCToolBarColorPicker;
    SearchNote: TTMSFNCHTMLText;
    DictionaryColumn: TTMSFNCPanel;
    DictionaryCaption: TTMSFNCHTMLText;
    DictionarySearchLabel: TTMSFNCHTMLText;
    DictionarySearch: TTMSFNCSearchEdit;
    DictionaryFilterLabel: TTMSFNCHTMLText;
    DictionaryFilter: TTMSFNCEdit;
    DictionaryList: TTMSFNCSearchList;
    CarColumn: TTMSFNCPanel;
    CarCaption: TTMSFNCHTMLText;
    CarSearchLabel: TTMSFNCHTMLText;
    CarSearch: TTMSFNCSearchEdit;
    CarFilterLabel: TTMSFNCHTMLText;
    CarFilter: TTMSFNCEdit;
    CarList: TTMSFNCSearchList;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure DictionaryFilterChangeTracking(Sender: TObject);
    procedure CarFilterChangeTracking(Sender: TObject);
    procedure HighlightPickerColorSelected(Sender: TObject; AColor: TTMSFNCGraphicsColor);
  private
    procedure InitCarList;
    procedure InitDictionaryList;
    procedure ApplySettings;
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
  OnOff: array[Boolean] of string = ('off', 'on');
  { the items of LimitCombo }
  Limits: array[0..2] of Integer = (5, 10, 20);
  CarBrands: array[0..6] of string = ('Aston Martin', 'Audi', 'BMW', 'Ferrari', 'McLaren', 'Mercedes', 'Porsche');
  { the number of images per dictionary word }
  WordImages = 5;

{ the data files sit in the project folder; a build in a platform subfolder (Win32\Debug) finds them two levels up }
function DataFile(const AName: string): string;
begin
  if FileExists('.\' + AName) then
    Result := '.\' + AName
  else
    Result := '.\..\..\' + AName;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  InitCarList;
  InitDictionaryList;
  ApplySettings;
end;

{ carlist.txt: one model per line, "name,description,picture file,brand index" }
procedure TForm1.InitCarList;
var
  I, cat: Integer;
  sli: TSearchListItem;
  sl, cols: TStringList;
begin
  sl := TStringList.Create;
  cols := TStringList.Create;
  try
    cols.Delimiter := ',';
    cols.StrictDelimiter := True;
    sl.LoadFromFile(DataFile('carlist.txt'));

    CarList.ItemHeight := 70;
    CarList.Categories.Clear;
    for I := Low(CarBrands) to High(CarBrands) do
      CarList.Categories.Add(CarBrands[I], I);

    CarList.Columns.Clear;
    CarList.Columns.Add;
    CarList.Columns.Add;
    CarList.Columns[1].ControlFont := True;
    CarList.Appearance.DescriptionControlFont := False;
    CarList.Appearance.DescriptionFont.Style := [TFontStyle.fsItalic];
    CarList.Appearance.HighlightFontStyle := [TFontStyle.fsBold];
    CarList.FilterCondition.Categories := True;
    CarList.FilterCondition.CategoryItems := True;
    CarList.FilterCondition.Column := 1;

    CarList.BeginUpdate;
    try
      cat := -1;
      for I := 0 to sl.Count - 1 do
      begin
        cols.CommaText := sl[I];
        if StrToInt(cols[3]) <> cat then
        begin
          cat := StrToInt(cols[3]);
          sli := CarList.Items.Add;
          sli.ItemType := itCategory;
          sli.CategoryID := cat;
          sli.Captions[0] := CarList.Categories[cat].Caption;
        end;
        sli := CarList.Items.Add;
        sli.Captions[1] := cols[0];
        sli.Descriptions[1] := cols[1];
        sli.CategoryID := cat;
        sli.Columns[0].Picture.LoadFromFile(DataFile(cols[2]));
      end;
      CarList.Items.Sort(1, sdUp, False);
      CarList.UpdateFilter;
    finally
      CarList.EndUpdate;
    end;
  finally
    cols.Free;
    sl.Free;
  end;

  CarSearch.FilterCondition.Column := 1;
  CarSearch.Columns.Assign(CarList.Columns);
  CarSearch.Categories.Assign(CarList.Categories);
  CarSearch.Items.Assign(CarList.Items);
  CarSearch.ItemHeight := 70;
end;

{ dictionary.txt: one word per line in alphabetic order, a category per first letter }
procedure TForm1.InitDictionaryList;
var
  I, catid: Integer;
  sli: TSearchListItem;
  sl: TStringList;
  prevc: Char;
begin
  sl := TStringList.Create;
  try
    sl.LoadFromFile(DataFile('dictionary.txt'));
    DictionaryList.BeginUpdate;
    try
      prevc := #0;
      catid := 0;
      for I := 0 to sl.Count - 1 do
      begin
        if sl[I][1] <> prevc then
        begin
          Inc(catid);
          prevc := sl[I][1];
          sli := DictionaryList.Items.Add(UpperCase(prevc));
          sli.ItemType := itCategory;
          sli.CategoryID := catid;
        end;
        sli := DictionaryList.Items.Add(sl[I]);
        sli.CategoryID := catid;
        sli.ImageIndexes[1] := I mod WordImages;
      end;
    finally
      DictionaryList.EndUpdate;
    end;
  finally
    sl.Free;
  end;

  DictionaryList.FilterCondition.FilterType := mStartWord;
  DictionaryList.FilterCondition.Column := 0;
  DictionaryList.FilterCondition.AutoSelect := True;
  DictionaryList.FilterCondition.CategoryItems := True;
  DictionaryList.FilterCondition.CaseSensitive := False;
  DictionaryList.FilterCondition.Categories := True;
  DictionaryList.Appearance.Banding := True;
  DictionaryList.Appearance.HighlightColor := gcNull;
  DictionaryList.Appearance.HighlightTextColor := gcGreen;
  DictionaryList.Appearance.HighlightFontStyle := [TFontStyle.fsBold];
  DictionaryList.Appearance.FilterCount := fcShow;
  DictionaryList.Appearance.FilterCountFont.Size := 7;
  DictionaryList.UpdateFilter;

  DictionarySearch.FilterCondition.Assign(DictionaryList.FilterCondition);
  DictionarySearch.Appearance.Assign(DictionaryList.Appearance);
  DictionarySearch.Items.Assign(DictionaryList.Items);
end;

{ the settings panel into the lists }
procedure TForm1.ApplySettings;
const
  FilterData: array[Boolean] of TFilterData = (fdText, fdAll);
begin
  if LimitCheck.Checked then
    DictionaryList.FilterCondition.MaxCategoryItems := Limits[LimitCombo.ItemIndex]
  else
    DictionaryList.FilterCondition.MaxCategoryItems := 0;
  DictionaryList.UpdateFilter;
  CarList.FilterCondition.FilterData := FilterData[DescriptionCheck.Checked];
  CarList.UpdateFilter;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ApplySettings;
  if Sender = LimitCombo then
    ShowLastAction('Results per letter: ' + LimitCombo.Text)
  else
    ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

procedure TForm1.DictionaryFilterChangeTracking(Sender: TObject);
begin
  DictionaryList.FilterCondition.Text := DictionaryFilter.Text;
  DictionaryList.UpdateFilter;
end;

procedure TForm1.CarFilterChangeTracking(Sender: TObject);
begin
  CarList.FilterCondition.Text := CarFilter.Text;
  CarList.UpdateFilter;
end;

procedure TForm1.HighlightPickerColorSelected(Sender: TObject; AColor: TTMSFNCGraphicsColor);
begin
  CarList.Appearance.HighlightTextColor := AColor;
  CarSearch.Appearance.HighlightTextColor := AColor;
  ShowLastAction('Color of the matched text changed');
end;

end.
