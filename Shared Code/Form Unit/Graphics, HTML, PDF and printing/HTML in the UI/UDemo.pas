unit UDemo;

{ TMS FNC UI Pack - HTML in the UI

  The HTML engine of FNC Core 5.0 renders inside the UI controls: an HTML text with a style sheet, a table and
  a list, list box items with inline markup, badges and text roles, grid cells with bold, colour and links and
  Kanban cards with marked-up text. The HTML editor edits the article with its extended markup.
  Colours written as theme:accent or var(--text-secondary) follow the theme: switch to Dark in the header and
  every piece of markup keeps its contrast. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Winapi.Windows, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText,
  VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCListBox, VCL.TMSFNCDataGrid,
  VCL.TMSFNCDataGridCore, VCL.TMSFNCKanbanBoard, VCL.TMSFNCHTMLEditor, VCL.TMSFNCDataTools,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Forms, FMX.Controls,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText,
  FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCListBox, FMX.TMSFNCDataGrid,
  FMX.TMSFNCDataGridCore, FMX.TMSFNCKanbanBoard, FMX.TMSFNCHTMLEditor, FMX.TMSFNCDataTools,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.Dialogs,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCPanel,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton,
  WEBLib.TMSFNCListBox, WEBLib.TMSFNCDataGrid, WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCKanbanBoard,
  WEBLib.TMSFNCHTMLEditor, WEBLib.TMSFNCDataTools,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    TextCaption: TTMSFNCHTMLText;
    ArticleRadio: TTMSFNCRadioButton;
    TableRadio: TTMSFNCRadioButton;
    ListRadio: TTMSFNCRadioButton;
    ListBoxCaption: TTMSFNCHTMLText;
    BadgesCheck: TTMSFNCCheckBox;
    BadgesNote: TTMSFNCHTMLText;
    EditorCaption: TTMSFNCHTMLText;
    EditButton: TTMSFNCButton;
    EditorNote: TTMSFNCHTMLText;
    LeftColumn: TTMSFNCPanel;
    HtmlTextCaption: TTMSFNCHTMLText;
    ArticleText: TTMSFNCHTMLText;
    ListCaption: TTMSFNCHTMLText;
    TaskList: TTMSFNCListBox;
    RightColumn: TTMSFNCPanel;
    GridCaption: TTMSFNCHTMLText;
    OrdersGrid: TTMSFNCDataGrid;
    BoardCaption: TTMSFNCHTMLText;
    CardBoard: TTMSFNCKanbanBoard;
    HtmlEditor: TTMSFNCHTMLEditor;
    procedure SettingChange(Sender: TObject);
    procedure EditClick(Sender: TObject);
    procedure AnchorClick(Sender: TObject; AAnchor: string);
    procedure CellAnchorClick(Sender: TObject; AColumn, ARow: Integer; AAnchor: string);
  protected
    procedure DoShow; override;
  private
    procedure FillBoard;
    procedure FillList;
    procedure FillGrid;
    procedure EditorDone(AResult: TModalResult);
    function PixelsOf(AValue: Integer): Integer;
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
  Style = '<style>' +
    'h2 { font-size: 16px; margin: 0 0 6px 0; }' +
    'p { margin: 0 0 8px 0; line-height: 1.4; }' +
    '.note { color: var(--text-secondary); font-size: 12px; }' +
    '.accent { color: theme:accent; font-weight: bold; }' +
    'table { border-collapse: collapse; }' +
    'th { text-align: left; padding: 4px 10px 4px 0; border-bottom: 1px solid var(--border); }' +
    'td { padding: 4px 10px 4px 0; }' +
    '.ok { color: var(--success); } .warn { color: var(--warning); } .err { color: var(--error); }' +
    '</style>';

  Article = Style +
    '<h2>Release notes</h2>' +
    '<p>Version <span class="accent">8.0</span> renders HTML with CSS in every control: a <code>&lt;style&gt;</code> ' +
    'block, <code>style</code> attributes, selectors for classes and elements.</p>' +
    '<p>Colours can name the theme: <span style="color:theme:accent">theme:accent</span>, ' +
    '<span style="color:var(--text-secondary)">var(--text-secondary)</span>, ' +
    '<span class="ok">var(--success)</span>, <span class="warn">var(--warning)</span> and ' +
    '<span class="err">var(--error)</span> change with the theme.</p>' +
    '<p class="note">Links are drawn in the accent colour: <a href="docs">documentation</a>, ' +
    '<a href="support">support</a>.</p>';

  Table = Style +
    '<h2>Quarter at a glance</h2>' +
    '<table><tr><th>Region</th><th>Revenue</th><th>Change</th></tr>' +
    '<tr><td>Europe</td><td>142,900</td><td class="ok">+8.2%</td></tr>' +
    '<tr><td>Americas</td><td>121,800</td><td class="ok">+4.7%</td></tr>' +
    '<tr><td>Asia Pacific</td><td>83,600</td><td class="warn">-1.1%</td></tr>' +
    '<tr><td><b>Total</b></td><td><b>348,300</b></td><td class="ok"><b>+5.1%</b></td></tr></table>' +
    '<p class="note">A table with a header row, padding and a bottom border from the style sheet.</p>';

  List = Style +
    '<h2>Before the release</h2>' +
    '<ul><li>Run the <span class="accent">gate</span> on both compilers</li>' +
    '<li>Update the version history</li>' +
    '<li>Build the demos for FMX, VCL and WEB</li></ul>' +
    '<ol><li>Tag the release</li><li>Publish the packages</li><li>Announce it</li></ol>' +
    '<p class="note">Unordered and ordered lists with the theme''s text colour for the markers.</p>';

{ a size in pixels at the DPI of the form (the FMX and WEB forms scale by themselves) }
function TForm1.PixelsOf(AValue: Integer): Integer;
begin
  {$IFDEF VCL}
  Result := MulDiv(AValue, CurrentPPI, 96);
  {$ELSE}
  Result := AValue;
  {$ENDIF}
end;

procedure TForm1.DoShow;
begin
  inherited;
  FillBoard;
  FillList;
  FillGrid;
  SettingChange(nil);
end;

{ the text shows the checked sample, the list box items the badges; Sender is nil when the form shows }
procedure TForm1.SettingChange(Sender: TObject);
var
  I: Integer;
begin
  if TableRadio.Checked then
    ArticleText.Text := Table
  else if ListRadio.Checked then
    ArticleText.Text := List
  else
    ArticleText.Text := Article;
  TaskList.ItemsAppearance.FixedHeight := PixelsOf(54);
  TaskList.BeginUpdate;
  for I := 0 to TaskList.Items.Count - 1 do
    if BadgesCheck.Checked then
      TaskList.Items[I].Badge := TTMSFNCSampleData.Tasks[I].Badge
    else
      TaskList.Items[I].Badge := '';
  TaskList.EndUpdate;
end;

procedure TForm1.FillBoard;
var
  c: TTMSFNCKanbanBoardColumn;
  it: TTMSFNCKanbanBoardItem;
begin
  { the card text is HTML: a bold title, a secondary line and a theme colour that follows the theme }
  CardBoard.BeginUpdate;
  CardBoard.Columns.Clear;
  c := CardBoard.Columns.Add;
  c.HeaderText := 'To do';
  it := c.AddItem('<b>Theme the demos</b><br><font color="var(--text-secondary)">22 of 57 done</font>');
  it.StatusKind := tskInfo;
  c.AddItem('<b>Write the release notes</b><br><span style="color:var(--text-secondary)">docs, 2 days</span>');
  c := CardBoard.Columns.Add;
  c.HeaderText := 'Doing';
  it := c.AddItem('<b>HTML engine in the grid</b><br><span style="color:theme:accent">in review</span>');
  it.StatusKind := tskWarning;
  c := CardBoard.Columns.Add;
  c.HeaderText := 'Done';
  it := c.AddItem('<b>Kanban DataSource</b><br><span style="color:var(--success)">merged</span>');
  it.StatusKind := tskSuccess;
  CardBoard.EndUpdate;
end;

procedure TForm1.EditClick(Sender: TObject);
begin
  HtmlEditor.Text := ArticleText.Text;
  {$IFDEF WEBLIB}
  HtmlEditor.Execute(@EditorDone);
  {$ELSE}
  EditorDone(HtmlEditor.Execute);
  {$ENDIF}
end;

procedure TForm1.EditorDone(AResult: TModalResult);
begin
  if AResult = mrOk then
  begin
    ArticleText.Text := HtmlEditor.Text;
    ShowLastAction('The text was edited in the HTML editor');
  end;
end;

procedure TForm1.FillList;
var
  tasks: TArray<TTMSFNCSampleTask>;
  I: Integer;
  it: TTMSFNCListBoxItem;
begin
  tasks := TTMSFNCSampleData.Tasks;
  TaskList.BeginUpdate;
  TaskList.Items.Clear;
  for I := 0 to High(tasks) do
  begin
    it := TaskList.Items.Add;
    it.Text := '<b>' + tasks[I].Text + '</b><br><span style="color:var(--text-secondary)">Task ' +
      TTMSFNCSampleData.FormatID(I + 1) + '</span>';
    it.Badge := tasks[I].Badge;
    it.BadgeKind := tasks[I].Kind;
  end;
  TaskList.EndUpdate;
end;

procedure TForm1.FillGrid;
var
  orders: TArray<TTMSFNCSampleOrder>;
  I: Integer;
  cls: string;
begin
  orders := TTMSFNCSampleData.Orders;
  OrdersGrid.BeginUpdate;
  OrdersGrid.Clear;
  OrdersGrid.ColumnCount := 3;
  OrdersGrid.RowCount := Length(orders) + 1;
  OrdersGrid.FixedRowCount := 1;
  OrdersGrid.Cells[0, 0] := 'Order';
  OrdersGrid.Cells[1, 0] := 'Customer';
  OrdersGrid.Cells[2, 0] := 'Status';
  OrdersGrid.ColumnWidths[0] := PixelsOf(72);
  OrdersGrid.ColumnWidths[2] := PixelsOf(84);
  { the customer column takes the rest of the width (with a total column as well it cut every name) }
  OrdersGrid.Options.Column.Stretching.Enabled := True;
  OrdersGrid.Options.Column.Stretching.Mode := gstmIndex;
  OrdersGrid.Options.Column.Stretching.Index := 1;
  for I := 0 to High(orders) do
  begin
    { a link per order, a bold customer and a status in the theme's status colour }
    OrdersGrid.Cells[0, I + 1] := '<a href="' + orders[I].Number + '">' + orders[I].Number + '</a>';
    OrdersGrid.Cells[1, I + 1] := '<b>' + orders[I].Customer + '</b>';
    case orders[I].Kind of
      tskSuccess: cls := 'var(--success)';
      tskWarning: cls := 'var(--warning)';
      tskError: cls := 'var(--error)';
    else
      cls := 'var(--text-secondary)';
    end;
    OrdersGrid.Cells[2, I + 1] := '<span style="color:' + cls + '">' + orders[I].Status + '</span>';
  end;
  OrdersGrid.EndUpdate;
end;

procedure TForm1.AnchorClick(Sender: TObject; AAnchor: string);
begin
  ShowLastAction('Link ' + AAnchor + ' clicked');
end;

procedure TForm1.CellAnchorClick(Sender: TObject; AColumn, ARow: Integer; AAnchor: string);
begin
  ShowLastAction('Order ' + AAnchor + ' in row ' + IntToStr(ARow));
end;

end.
