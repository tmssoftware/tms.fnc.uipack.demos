unit UDemo;

{ demo-colors: the more-option colours (FormCreate) and the accessory badge (ItemAppearance.Accessory*) }

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, VCL.TMSFNCCustomComponent,
  VCL.TMSFNCBitmapContainer, VCL.TMSFNCTypes, VCL.TMSFNCUtils,
  VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCTableView, Vcl.ExtCtrls, VCL.TMSFNCImage, VCL.TMSFNCHTMLText,
  Vcl.StdCtrls,
  VCL.TMSFNCPanel, VCL.TMSFNCTheme, VCL.TMSFNCThemeSelector;

type
  TForm5 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    DemoHeader: TTMSFNCPanel;
    DemoTitle: TTMSFNCHTMLText;
    DemoDescription: TTMSFNCHTMLText;
    DemoThemeSelector: TTMSFNCThemeSelector;
    TMSFNCBitmapContainer1: TTMSFNCBitmapContainer;
    TMSFNCBitmapContainer2: TTMSFNCBitmapContainer;
    TMSFNCTableView1: TTMSFNCTableView;
    Panel1: TTMSFNCPanel;
    Label1: TTMSFNCHTMLText;
    Label2: TTMSFNCHTMLText;
    Label3: TTMSFNCHTMLText;
    TMSFNCHTMLText1: TTMSFNCHTMLText;
    TMSFNCImage1: TTMSFNCImage;
    procedure FormCreate(Sender: TObject);
    procedure TMSFNCTableView1BeforeItemShowDetailControl(Sender: TObject;
      AItem: TTMSFNCTableViewItem; ADetailControl: TControl;
      var AAllow: Boolean);
    procedure TMSFNCTableView1ItemSelectionChanged(Sender: TObject);
    procedure TMSFNCTableView1ItemMoreOptionClick(Sender: TObject;
      AItem: TTMSFNCTableViewItem; AMoreOption: TTMSFNCTableViewMoreOption);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form5: TForm5;

implementation

{$R *.dfm}

uses
  Math;

procedure TForm5.FormCreate(Sender: TObject);
var
  I: Integer;
  it: TTMSFNCTableViewItem;
  t: string;
  mo: TTMSFNCTableViewMoreOption;
const
  Names: array[0..18] of string = (
  'Valdoro',
  'Arvena',
  'Brenmark',
  'Calder',
  'Cirelle',
  'Ferrova',
  'Fiorel',
  'Halden',
  'Hoshiro',
  'Hanseo',
  'Inverra',
  'Jasperline',
  'Ridgeway',
  'Solano',
  'Skarven',
  'Suvaro',
  'Takemori',
  'Vellmark',
  'Valdren'
  );
  Descriptions: array[0..18] of string =
  (
  'Valdoro builds light sports saloons and open two-seaters with a long racing history.',
  'Arvena makes premium saloons, estates and coupes with all-wheel drive on most models.',
  'Brenmark is known for rear-wheel-drive saloons, coupes and a range of electric cars.',
  'Calder builds family cars, pick-up trucks and a well-known two-seat sports car.',
  'Cirelle makes comfortable hatchbacks and estates with soft suspension and bold styling.',
  'Ferrova builds mid-engined sports cars and grand tourers in small numbers.',
  'Fiorel makes small city cars and compact family cars for narrow streets.',
  'Halden builds family cars, vans and pick-up trucks in factories on three continents.',
  'Hoshiro makes reliable compact cars, hybrids, motorcycles and small engines.',
  'Hanseo builds compact cars and SUVs with a long warranty as standard.',
  'Inverra is the premium line of a large car group, with saloons and crossovers.',
  'Jasperline builds luxury saloons and sports cars with a distinctive long bonnet.',
  'Ridgeway makes off-road vehicles with four-wheel drive and a short wheelbase.',
  'Solano makes sporty hatchbacks and compact SUVs for younger drivers.',
  'Skarven builds practical hatchbacks and estates with a lot of room for the money.',
  'Suvaro makes estates and crossovers with permanent all-wheel drive and flat engines.',
  'Takemori is a large maker of hybrids, compact cars and commercial vehicles.',
  'Vellmark builds compact cars, family saloons and vans in large numbers.',
  'Valdren makes safe and solid estates, saloons and SUVs with a calm interior.'
  );

  function FindIndexForName(AName: string): Integer;
  var
    I: Integer;
  begin
    Result := -1;
    for I := 0 to Length(Names) - 1 do
    begin
      if Names[I] = AName then
      begin
        Result := I;
        Break;
      end;
    end;
  end;

  function GetDescriptionForIndex(AIndex: Integer): String;
  begin
    Result := '';
    if (AIndex >= 0) and (AIndex <= Length(Descriptions) - 1) then
      Result := Descriptions[AIndex];
  end;

begin
  TMSFNCTableView1.BeginUpdate;
  TMSFNCTableView1.BitmapContainer := TMSFNCBitmapContainer1;
  TMSFNCTableView1.Header.Text := 'Car List';
  TMSFNCTableView1.Header.Font.Size := 18;
  TMSFNCTableView1.Items.Clear;
  TMSFNCTableView1.CategoryType := tvctAlphaBetic;

  TMSFNCTableView1.ItemAppearance.HTMLTemplate := '<b><#NAME></b><br/><br/><font size="14" color="gcGray"><#DESCRIPTION></font>';

  for I := 0 to TMSFNCBitmapContainer1.ItemCount - 1 do
  begin
    it := TMSFNCTableView1.Items.Add;
    it.BitmapName := TMSFNCBitmapContainer1.Items[I].Name;
    t := it.BitmapName.Replace('.png', '');

    it.HTMLTemplateItems.Values['NAME'] := t;
    it.HTMLTemplateItems.Values['DESCRIPTION'] := GetDescriptionForIndex(FindIndexForName(t));
    it.VerticalTextAlign := gtaLeading;
    it.CheckType := tvictCheckBox;
    if I mod (Random(5) + 1) = 0 then
    begin
      it.Accessory := tviaBadge;
      it.AccessoryText := inttostr(RandomRange(4, 9));
    end;
    Randomize;
  end;

  TMSFNCTableView1.Items.Sort;

  mo := TMSFNCTableView1.MoreOptions.Add;
  mo.Text := 'Buy';
  mo.Color := gcLimegreen;
  mo.BorderColor := gcLimeGreen;
  mo := TMSFNCTableView1.MoreOptions.Add;
  mo.Text := 'Delete';
  mo.Color := gcRed;
  mo.BorderColor := gcRed;

  TMSFNCTableView1.Interaction.ShowEditButton := True;
  TMSFNCTableView1.Interaction.ShowFilterButton := True;

  TMSFNCTableView1.DefaultItem.DetailControl := Panel1;
  TMSFNCTableView1.EndUpdate;

  TMSFNCHTMLText1.Color := gcWhite;
  TMSFNCImage1.Color := gcWhite;
end;

procedure TForm5.TMSFNCTableView1BeforeItemShowDetailControl(Sender: TObject;
  AItem: TTMSFNCTableViewItem; ADetailControl: TControl; var AAllow: Boolean);
begin
  Label2.Text := 'Name : ' + AItem.HTMLTemplateItems.Values['NAME'];
  TMSFNCHTMLText1.Text := AItem.HTMLTemplateItems.Values['DESCRIPTION'];
  TMSFNCImage1.Bitmaps.Clear;
  TMSFNCImage1.Bitmaps.Add.BitmapName := AItem.HTMLTemplateItems.Values['NAME'] + '.png';
end;

procedure TForm5.TMSFNCTableView1ItemMoreOptionClick(Sender: TObject;
  AItem: TTMSFNCTableViewItem; AMoreOption: TTMSFNCTableViewMoreOption);
begin
  case AMoreOption.Index of
    0: ShowMessage(AMoreOption.Text + ' clicked !');
    1: TMSFNCTableView1.RemoveItem(AItem);
  end;
end;

procedure TForm5.TMSFNCTableView1ItemSelectionChanged(Sender: TObject);
begin
  TMSFNCTableView1.Footer.Text := IntToStr(TMSFNCTableView1.SelectedItemCount) + ' Items Selected';
end;

end.
