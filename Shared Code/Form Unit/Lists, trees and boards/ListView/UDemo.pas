unit UDemo;

{ TMS FNC UI Pack - ListView

  Files and folders in a list view: the report view with sortable columns, groups that collapse, check boxes
  and multi-selection; large icons, small icons and the list view of the same items; rename in place with F2
  or a second click. The second list is virtual: a million rows supplied by OnGetItemData as they come into
  view. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText,
  VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCListView,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText,
  FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCListView,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCPanel,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton,
  WEBLib.TMSFNCListView,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ViewCaption: TTMSFNCHTMLText;
    IconRadio: TTMSFNCRadioButton;
    SmallIconRadio: TTMSFNCRadioButton;
    ListRadio: TTMSFNCRadioButton;
    ReportRadio: TTMSFNCRadioButton;
    FilesCaption: TTMSFNCHTMLText;
    GroupsCheck: TTMSFNCCheckBox;
    ChecksCheck: TTMSFNCCheckBox;
    MultiCheck: TTMSFNCCheckBox;
    RenameCheck: TTMSFNCCheckBox;
    GridCheck: TTMSFNCCheckBox;
    SortButton: TTMSFNCButton;
    AddButton: TTMSFNCButton;
    FilesTitle: TTMSFNCHTMLText;
    FilesList: TTMSFNCListView;
    OrdersTitle: TTMSFNCHTMLText;
    OrdersList: TTMSFNCListView;
    procedure SettingChange(Sender: TObject);
    procedure FilesSelectionChange(Sender: TObject);
    procedure FilesCheckChange(Sender: TObject; AIndex: Integer);
    procedure FilesBeforeUpdate(Sender: TObject; AItemIndex: Integer; var AText: string; var ACanUpdate: Boolean);
    procedure OrdersData(Sender: TObject; AIndex: Integer; AItem: TTMSFNCListViewItem);
    procedure OrdersItemIndexChange(Sender: TObject);
    procedure SortSizeClick(Sender: TObject);
    procedure AddFileClick(Sender: TObject);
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

const
  Cities: array[0..5] of string = ('Brussels', 'Ghent', 'Antwerp', 'Leuven', 'Bruges', 'Namur');
  { the files that are named in the last action line }
  SelectedNamed = 3;
  SizeColumn = 2;
  OrderBase = 100001;

procedure TForm1.DoShow;
begin
  inherited;
  SettingChange(nil);
end;

{ the files list takes the view and the options; Sender is nil when the form shows }
procedure TForm1.SettingChange(Sender: TObject);
begin
  FilesList.BeginUpdate;
  if IconRadio.Checked then
    FilesList.ViewStyle := lvvsIcon
  else if SmallIconRadio.Checked then
    FilesList.ViewStyle := lvvsSmallIcon
  else if ListRadio.Checked then
    FilesList.ViewStyle := lvvsList
  else
    FilesList.ViewStyle := lvvsReport;
  FilesList.ShowGroups := GroupsCheck.Checked;
  FilesList.ShowCheckBoxes := ChecksCheck.Checked;
  FilesList.MultiSelect := MultiCheck.Checked;
  FilesList.AllowRename := RenameCheck.Checked;
  FilesList.Appearance.ShowGridLines := GridCheck.Checked;
  FilesList.EndUpdate;
  OrdersList.Appearance.ShowGridLines := GridCheck.Checked;
end;

procedure TForm1.FilesSelectionChange(Sender: TObject);
var
  I, n: Integer;
  s: string;
begin
  n := 0;
  s := '';
  for I := 0 to FilesList.Items.Count - 1 do
    if FilesList.Items[I].Selected then
    begin
      Inc(n);
      if n <= SelectedNamed then
      begin
        if s <> '' then
          s := s + ', ';
        s := s + FilesList.Items[I].Text;
      end;
    end;
  if n > SelectedNamed then
    s := s + ' and ' + IntToStr(n - SelectedNamed) + ' more';
  ShowLastAction(IntToStr(n) + ' selected: ' + s);
end;

procedure TForm1.FilesCheckChange(Sender: TObject; AIndex: Integer);
const
  StateText: array[Boolean] of string = ('unchecked', 'checked');
begin
  ShowLastAction(FilesList.Items[AIndex].Text + ' ' + StateText[FilesList.Items[AIndex].Checked]);
end;

procedure TForm1.FilesBeforeUpdate(Sender: TObject; AItemIndex: Integer; var AText: string; var ACanUpdate: Boolean);
begin
  { an empty name is refused; the item keeps its old text }
  ACanUpdate := Trim(AText) <> '';
  if ACanUpdate then
    ShowLastAction('Renamed to ' + AText)
  else
    ShowLastAction('An empty name is not accepted');
end;

{ the row is filled when it scrolls into view; nothing is stored for the million rows }
procedure TForm1.OrdersData(Sender: TObject; AIndex: Integer; AItem: TTMSFNCListViewItem);
begin
  AItem.Text := 'Order ' + IntToStr(OrderBase + AIndex);
  AItem.IconName := 'Document';
  AItem.SubItems.Add(Cities[AIndex mod Length(Cities)]);
  AItem.SubItems.Add(FormatFloat('#,##0.00', (Int64(AIndex) * 7919) mod 100000 / 100));
  AItem.SubItems.Add(IntToStr(1 + AIndex mod 28) + '/11/2026');
end;

procedure TForm1.OrdersItemIndexChange(Sender: TObject);
begin
  if OrdersList.ItemIndex >= 0 then
    ShowLastAction('Order ' + IntToStr(OrderBase + OrdersList.ItemIndex) + ', row ' + IntToStr(OrdersList.ItemIndex + 1) +
      ' of ' + IntToStr(OrdersList.VirtualItemCount));
end;

procedure TForm1.SortSizeClick(Sender: TObject);
begin
  FilesList.SortItems(SizeColumn, lvsdDescending);
end;

procedure TForm1.AddFileClick(Sender: TObject);
begin
  FilesList.Items.Add('New document ' + IntToStr(FilesList.Items.Count + 1) + '.docx', ['Document', '1 KB', '09/11/2026'],
    'Document', 1);
end;

end.
