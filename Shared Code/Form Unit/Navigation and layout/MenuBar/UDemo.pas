unit UDemo;

{ TMS FNC UI Pack - MenuBar

  A menu bar for an editor: File, Edit, View and Help with drop-down menus, accelerator keys (Alt+F opens File),
  arrow keys to move between menus and items, Enter or Escape. The drop-downs are built in code from standard
  menu items: the themed FNC popup menu on FMX and VCL, a TMS WEB Core popup menu shown in the bar's own
  themed drop-down on WEB. Clicked items and events appear in the Last action line. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.Menus,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCPopupMenu, VCL.TMSFNCMenuBar,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.Menus,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCPopupMenu, FMX.TMSFNCMenuBar,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.Menus,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton,
  WEBLib.TMSFNCMenuBar,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    AcceleratorCaption: TTMSFNCHTMLText;
    DefaultRadio: TTMSFNCRadioButton;
    AltRadio: TTMSFNCRadioButton;
    ItemsCaption: TTMSFNCHTMLText;
    ViewEnabledCheck: TTMSFNCCheckBox;
    FocusCheck: TTMSFNCCheckBox;
    KeyboardNote: TTMSFNCHTMLText;
    DocumentCard: TTMSFNCPanel;
    EditorMenuBar: TTMSFNCMenuBar;
    DocumentText: TTMSFNCHTMLText;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure BarItemClick(Sender: TObject; AItem: TTMSFNCMenuBarItem);
  private
    FWordWrapItem: TMenuItem;
    function NewMenu(const AItems: array of string): TTMSFNCMenuBarPopupMenu;
    procedure MenuItemClick(Sender: TObject);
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
  { the drop-down menus are sample data: a '-' is a separator, a trailing '*' marks the item that stays checked }
  FileMenu: array[0..7] of string = ('&New', '&Open...', '&Save', 'Save &as...', '-', '&Print...', '-', 'E&xit');
  EditMenu: array[0..7] of string = ('&Undo', '&Redo', '-', 'Cu&t', '&Copy', '&Paste', '-', 'Select &all');
  ViewMenu: array[0..4] of string = ('&Word wrap*', '&Line numbers', '-', 'Zoom &in', 'Zoom &out');
  HelpMenu: array[0..3] of string = ('&Documentation', '&Support', '-', '&About');

procedure TForm1.FormCreate(Sender: TObject);
begin
  EditorMenuBar.Items[0].PopupMenu := NewMenu(FileMenu);
  EditorMenuBar.Items[1].PopupMenu := NewMenu(EditMenu);
  EditorMenuBar.Items[2].PopupMenu := NewMenu(ViewMenu);
  EditorMenuBar.Items[3].PopupMenu := NewMenu(HelpMenu);
end;

function TForm1.NewMenu(const AItems: array of string): TTMSFNCMenuBarPopupMenu;
var
  I: Integer;
  mi: TMenuItem;
begin
  Result := TTMSFNCMenuBarPopupMenu.Create(Self);
  for I := 0 to High(AItems) do
  begin
    mi := TMenuItem.Create(Result);
    if AItems[I] = '-' then
      {$IFDEF FMX}mi.Text{$ELSE}mi.Caption{$ENDIF} := '-'
    else
    begin
      {$IFDEF FMX}mi.Text{$ELSE}mi.Caption{$ENDIF} := StringReplace(AItems[I], '*', '', []);
      mi.OnClick := {$IFDEF WEBLIB}@{$ENDIF}MenuItemClick;
      if Pos('*', AItems[I]) > 0 then
      begin
        {$IFDEF FMX}mi.IsChecked{$ELSE}mi.Checked{$ENDIF} := True;
        FWordWrapItem := mi;
      end;
    end;
    {$IFDEF FMX}
    Result.AddObject(mi);
    {$ELSE}
    { the standard items of the menu (Items of the FNC menu are its own items) }
    TPopupMenu(Result).Items.Add(mi);
    {$ENDIF}
  end;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  if AltRadio.Checked then
    EditorMenuBar.AcceleratorKeys := mbakAlt
  else
    EditorMenuBar.AcceleratorKeys := mbakDefault;
  EditorMenuBar.Items[2].Enabled := ViewEnabledCheck.Checked;
  EditorMenuBar.Appearance.ShowFocus := FocusCheck.Checked;
end;

procedure TForm1.MenuItemClick(Sender: TObject);
var
  mi: TMenuItem;
begin
  mi := TMenuItem(Sender);
  if mi = FWordWrapItem then
  begin
    DocumentText.WordWrapping := not DocumentText.WordWrapping;
    {$IFDEF FMX}mi.IsChecked{$ELSE}mi.Checked{$ENDIF} := DocumentText.WordWrapping;
  end;
  ShowLastAction('Item ' + StringReplace({$IFDEF FMX}mi.Text{$ELSE}mi.Caption{$ENDIF}, '&', '', [rfReplaceAll]));
end;

procedure TForm1.BarItemClick(Sender: TObject; AItem: TTMSFNCMenuBarItem);
begin
  ShowLastAction('Menu ' + StringReplace(AItem.Text, '&', '', [rfReplaceAll]) + ' opened');
end;

end.
