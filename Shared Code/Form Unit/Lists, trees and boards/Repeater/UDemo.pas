unit UDemo;

{ TMS FNC UI Pack - Repeater

  A repeater repeats one template of controls for every item: the controls placed on the list are drawn once
  per item, and OnBeforeDrawItem fills them with the data of that item. The contacts list shows an avatar, a name,
  an e-mail address and a switch per row; the grid layout shows the same template as tiles. The item count is a
  number, not a collection, so a list of thousands of items costs nothing. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCRepeater,
  VCL.TMSFNCAvatar, VCL.TMSFNCSwitch, VCL.TMSFNCDataTools,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCRepeater,
  FMX.TMSFNCAvatar, FMX.TMSFNCSwitch, FMX.TMSFNCDataTools,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox,
  WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCRepeater, WEBLib.TMSFNCAvatar, WEBLib.TMSFNCSwitch,
  WEBLib.TMSFNCDataTools,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    LayoutCaption: TTMSFNCHTMLText;
    ListRadio: TTMSFNCRadioButton;
    GridRadio: TTMSFNCRadioButton;
    BehaviourCaption: TTMSFNCHTMLText;
    HoverCheck: TTMSFNCCheckBox;
    SmoothCheck: TTMSFNCCheckBox;
    BorderCheck: TTMSFNCCheckBox;
    MoreButton: TTMSFNCButton;
    SettingsNote: TTMSFNCHTMLText;
    ContactsList: TTMSFNCRepeater;
    ContactAvatar: TTMSFNCAvatar;
    ContactName: TTMSFNCHTMLText;
    ContactMail: TTMSFNCHTMLText;
    ContactSwitch: TTMSFNCSwitch;
    procedure SettingChange(Sender: TObject);
    procedure MoreClick(Sender: TObject);
    procedure ItemDraw(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF; AIndex: Integer;
      var AAllow: Boolean; var ADefaultDraw: Boolean);
    procedure ItemClick(Sender: TObject; AIndex: Integer; AControl: TControl);
    procedure ItemIndexChange(Sender: TObject);
  protected
    procedure DoShow; override;
  private
    FNames: TArray<string>;
    FActive: array of Boolean;
    procedure AddItems(ACount: Integer);
    function PersonName(AIndex: Integer): string;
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
  { every third contact starts inactive }
  InactiveEvery = 3;
  ItemsPerBatch = 500;

procedure TForm1.DoShow;
begin
  inherited;
  FNames := TTMSFNCSampleData.People;
  AddItems(ItemsPerBatch);
  ContactsList.ItemIndex := 1;
  SettingChange(nil);
end;

procedure TForm1.AddItems(ACount: Integer);
var
  I, n: Integer;
begin
  n := Length(FActive);
  SetLength(FActive, n + ACount);
  for I := n to High(FActive) do
    FActive[I] := I mod InactiveEvery <> 1;
  ContactsList.ItemCount := Length(FActive);
end;

function TForm1.PersonName(AIndex: Integer): string;
begin
  Result := FNames[AIndex mod Length(FNames)];
  if AIndex >= Length(FNames) then
    Result := Result + ' ' + IntToStr(AIndex div Length(FNames) + 1);
end;

{ the list takes the layout and behaviour settings; Sender is nil when the form shows }
procedure TForm1.SettingChange(Sender: TObject);
begin
  ContactsList.BeginUpdate;
  if GridRadio.Checked then
  begin
    ContactsList.Layout := rlGrid;
    ContactsList.ItemWidth := 360;
  end
  else
    ContactsList.Layout := rlSingleColumn;
  ContactsList.ShowHover := HoverCheck.Checked;
  ContactsList.SmoothScrolling := SmoothCheck.Checked;
  if BorderCheck.Checked then
  begin
    ContactsList.Appearance.ItemStroke.Kind := gskSolid;
    ContactsList.Appearance.ItemMargin := 4;
    ContactsList.Appearance.ItemRounding := 8;
  end
  else
  begin
    ContactsList.Appearance.ItemStroke.Kind := gskNone;
    ContactsList.Appearance.ItemMargin := 0;
    ContactsList.Appearance.ItemRounding := 0;
  end;
  ContactsList.EndUpdate;
end;

procedure TForm1.MoreClick(Sender: TObject);
begin
  AddItems(ItemsPerBatch);
  ShowLastAction(IntToStr(ContactsList.ItemCount) + ' items');
end;

{ the template controls take the values of the item about to be drawn }
procedure TForm1.ItemDraw(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF; AIndex: Integer;
  var AAllow: Boolean; var ADefaultDraw: Boolean);
var
  n: string;
begin
  n := PersonName(AIndex);
  ContactAvatar.Text := n;
  ContactName.Text := '<b>' + n + '</b>';
  ContactMail.Text := LowerCase(StringReplace(n, ' ', '.', [rfReplaceAll])) + '@example.com';
  ContactSwitch.Checked := FActive[AIndex];
end;

procedure TForm1.ItemClick(Sender: TObject; AIndex: Integer; AControl: TControl);
const
  StateText: array[Boolean] of string = ('inactive', 'active');
begin
  if AControl = ContactSwitch then
  begin
    FActive[AIndex] := not FActive[AIndex];
    ContactsList.Invalidate;
  end;
  ShowLastAction(PersonName(AIndex) + ' is ' + StateText[FActive[AIndex]]);
end;

procedure TForm1.ItemIndexChange(Sender: TObject);
begin
  if ContactsList.ItemIndex >= 0 then
    ShowLastAction('Item ' + IntToStr(ContactsList.ItemIndex) + ': ' + PersonName(ContactsList.ItemIndex));
end;

end.
