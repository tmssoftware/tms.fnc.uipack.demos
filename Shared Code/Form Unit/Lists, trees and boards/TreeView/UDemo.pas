unit UDemo;

{ TMS FNC UI Pack - TreeView

  demo-colors: Tree (the Price column's own look and the stock bars drawn in OnAfterDrawNodeText are the subject)

  A birthday shopping list in a tree view with six columns: HTML descriptions, check boxes and radio buttons on the
  nodes, images from a bitmap container, an amount edited inline and a delivery method picked from a combo box. The
  stock column draws a bar per node in OnAfterDrawNodeText; OnNodeCompare sorts the prices and the stock as numbers.
  The settings expand the nodes, show the description column and switch the Price column's own look, sorting,
  filtering and clipboard support. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Types, System.Math, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCBitmapContainer, VCL.TMSFNCTreeViewBase,
  VCL.TMSFNCTreeViewData, VCL.TMSFNCCustomTreeView, VCL.TMSFNCTreeView,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox,
  FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCBitmapContainer, FMX.TMSFNCTreeViewBase,
  FMX.TMSFNCTreeViewData, FMX.TMSFNCCustomTreeView, FMX.TMSFNCTreeView,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    NodesCaption: TTMSFNCHTMLText;
    ExpandCheck: TTMSFNCCheckBox;
    ColumnsCaption: TTMSFNCHTMLText;
    DescriptionCheck: TTMSFNCCheckBox;
    PriceCheck: TTMSFNCCheckBox;
    SortCheck: TTMSFNCCheckBox;
    FilterCheck: TTMSFNCCheckBox;
    EditCaption: TTMSFNCHTMLText;
    ClipboardCheck: TTMSFNCCheckBox;
    EditNote: TTMSFNCHTMLText;
    Tree: TTMSFNCTreeView;
    Images: TTMSFNCBitmapContainer;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure TreeNodeCompare(Sender: TObject; Node1, Node2: TTMSFNCTreeViewNode; AColumn: Integer;
      var ACompareResult: Integer);
    procedure TreeAfterDrawNodeText(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF; AColumn: Integer;
      ANode: TTMSFNCTreeViewVirtualNode; AText: string);
  private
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

procedure TForm1.FormCreate(Sender: TObject);
var
  pn, n, subn: TTMSFNCTreeViewNode;
  c: TTMSFNCTreeViewColumn;
  I: Integer;
begin
  Tree.BeginUpdate;
  Tree.ClearNodeList;
  Tree.ClearColumns;
  Tree.ClearNodes;

  Tree.NodesAppearance.HeightMode := tnhmVariable;

  Tree.NodesAppearance.SelectionArea := tsaFromText;
  Tree.ColumnsAppearance.Stretch := True;
  Tree.ColumnsAppearance.StretchAll := False;
  Tree.ColumnsAppearance.StretchColumn := 1;

  c := Tree.Columns.Add;
  c.Text := 'Item';
  c.Width := Tree.ScalePaintValue(110);

  c := Tree.Columns.Add;
  c.Text := 'Description';
  c.WordWrapping := True;
  c.Width := Tree.ScalePaintValue(275);

  c := Tree.Columns.Add;
  c.Text := 'Price';
  c.HorizontalTextAlign := gtaTrailing;
  c.Width := Tree.ScalePaintValue(60);
  c.Fill.Color := gcSlategray;
  c.Font.Color := gcWhite;
  c.TopFill.Color := gcSlateGray;
  c.TopFill.Kind := gfkSolid;
  c.TopFont.Color := gcWhite;
  c.TopFont.Size := 14;
  c.Font.Size := 14;

  c := Tree.Columns.Add;
  c.Text := 'Stock';
  c.Width := Tree.ScalePaintValue(100);

  c := Tree.Columns.Add;
  c.Text := 'Amount';
  c.EditorType := tcetEdit;
  c.Width := Tree.ScalePaintValue(70);

  c := Tree.Columns.Add;
  c.Text := 'Delivery method';
  c.EditorType := tcetComboBox;
  c.EditorItems.Add('Standard (5-10 business days)');
  c.EditorItems.Add('Pro (2-3 business days, + $5)');
  c.EditorItems.Add('Exclusive (1 business day, + $10)');
  c.Width := Tree.ScalePaintValue(150);

  pn := Tree.AddNode;
  pn.Text[0] := 'Cakes';
  pn.Extended := True;


  n := Tree.AddNode(pn);
  n.Text[0] := 'Decoration';
  n.DataBoolean := True;

  subn := Tree.AddNode(n);
  subn.CollapsedIconNames[0, False] := 'deco1.png';
  subn.ExpandedIconNames[0, False] := 'deco1.png';
  subn.Text[2] := Format('%m', [RandomRange(100, 1000) / RandomRange(1, 250)]);
  subn.Text[1] := 'A candle is wax with an <font color="#FF6700"><u>ignitable wick</ul></font> embedded that provides <ul><li>light<li>fragrance</ul> <br/>It can also be used to provide heat, or as a method of keeping time.';
  subn.Text[4] := IntToStr(RandomRange(5, 1000));
  subn.Text[5] := Tree.Columns[5].EditorItems[Random(Tree.Columns[5].EditorItems.Count)];

  subn := Tree.AddNode(n);
  subn.CollapsedIconNames[0, False] := 'balloon.png';
  subn.ExpandedIconNames[0, False] := 'balloon.png';
  subn.Text[2] := Format('%m', [RandomRange(100, 1000) / RandomRange(1, 250)]);
  subn.Text[1] := 'A balloon is a <font bgcolor"#67FF00">flexible</font> <font bgcolor"#67FF00">bag</font> that can be inflated with a gas, such as helium, hydrogen, nitrous oxide, oxygen, or air.';


  n := Tree.AddNode(pn);
  n.Text[0] := 'Types';
  n.DataBoolean := True;

  for I := 1 to 8 do
  begin
    subn := Tree.AddNode(n);
    subn.CheckTypes[0] := tvntCheckBox;
    subn.Checked[0] := Boolean(Random(2));
    subn.CollapsedIconNames[0, False] := 'cake'+inttostr(I)+'.png';
    subn.ExpandedIconNames[0, False] := 'cake'+inttostr(I)+'.png';
    subn.Text[2] := Format('%m', [RandomRange(100, 1000) / RandomRange(1, 250)]);
    if Odd(I) then
    begin
      subn.Text[5] := Tree.Columns[5].EditorItems[Random(Tree.Columns[5].EditorItems.Count)];
      subn.Text[4] := IntToStr(RandomRange(5, 1000));
    end;

    case I of
      1: subn.Text[1] := 'Cake is a form of <font color="#FF0000"><i>sweet</i></font> dessert that is <font size="14" bgcolor="#FF6633" color="#FFFFFF" face="Verdana">typically</font> baked.';
      2: subn.Text[1] := 'In its oldest forms, cakes were modifications of breads but now cover a wide range of preparations.';
      3: subn.Text[1] := 'Typical cake <a href="https://en.wikipedia.org/wiki/Ingredient">ingredients</a> are flour, sugar, eggs, and butter or oil.';
      5: subn.Text[1] := 'Cake is often served as a <font bgcolor="#666666" color="#FFFFFF">celebratory</font> dish on ceremonial occasions, for example <i>weddings</i>, <u>anniversaries</u>, and birthdays.';
      7: subn.Text[1] := 'There are countless cake recipes; some are bread-like, some rich and elaborate, and many are centuries old.';
    end;
  end;

  pn := Tree.AddNode;
  pn.Text[0] := 'Biscuits';
  pn.Extended := True;

  for I := 1 to 1 do
  begin
    subn := Tree.AddNode(pn);
    subn.CollapsedIconNames[0, False] := 'biscuit'+inttostr(I)+'.png';
    subn.ExpandedIconNames[0, False] := 'biscuit'+inttostr(I)+'.png';
    subn.Text[2] := Format('%m', [RandomRange(100, 1000) / RandomRange(1, 250)]);
  end;

  pn := Tree.AddNode;
  pn.Text[0] := 'Pastries';
  pn.Extended := True;

  for I := 1 to 6 do
  begin
    subn := Tree.AddNode(pn);
    subn.CheckTypes[0] := tvntRadioButton;
    subn.CollapsedIconNames[0, False] := 'pastry'+inttostr(I)+'.png';
    subn.ExpandedIconNames[0, False] := 'pastry'+inttostr(I)+'.png';
    subn.Text[2] := Format('%m', [RandomRange(100, 1000) / RandomRange(1, 250)]);

    case I of
      1: subn.Text[1] := 'Pastry is a <font color="#EE3C54">major</font> type of bakers'' <b>confectionery</b>. It includes many of the various kinds of baked products made from ingredients such as flour, sugar, milk, butter, shortening, baking powder, and eggs.';
      2: subn.Text[1] := 'Small tarts and other sweet baked products are called pastries. Common pastry dishes include pies, tarts, quiches and pasties.';
      3: subn.Text[1] := 'Pastry can also refer to the pastry dough,[3] from which such baked products are made.';
      5: subn.Text[1] := 'Pastry is differentiated from bread by having a higher fat content, which contributes to a flaky or crumbly texture.';
    end;
  end;

  Tree.EndUpdate;
  ApplySettings;
end;

procedure TForm1.TreeAfterDrawNodeText(Sender: TObject;
  AGraphics: TTMSFNCGraphics; ARect: TRectF; AColumn: Integer;
  ANode: TTMSFNCTreeViewVirtualNode; AText: string);
var
  r, rs: TRectF;
  fs, fst: Integer;
  t: String;
begin
  if (AColumn = 3) and Assigned(ANode.Node) then
  begin
    t := ANode.Node.Text[AColumn + 1];
    if TryStrToInt(t, fs) then
    begin
      fst := 1000;
      fs := Max(0, Min(fst, fst - fs));
      r := ARect;
      r.Top :=  r.Top + (r.Height - 20) / 2;
      r.Height := 20;
      InflateRect(r, 0, -2);
      r.Width := r.Width - 2;
      r := RectF(Int(r.Left) + 0.5, Int(r.Top) + 0.5, Int(r.Right) - 0.5, Int(r.Bottom) - 0.5);
      rs := r;
      rs.Width := rs.Width * fs / fst;

      AGraphics.Stroke.Color := gcNull;
      AGraphics.Stroke.Kind := gskSolid;
      AGraphics.Fill.Color := gcWhite;
      AGraphics.DrawRectangle(r);
      AGraphics.Fill.Color := gcSteelblue;
      AGraphics.DrawRectangle(rs);
      AGraphics.Fill.Color := gcNull;
      if Tree.IsNodeSelected(ANode.Node) then
        AGraphics.Stroke.Color := gcWhite
      else
        AGraphics.Stroke.Color := gcDarkgray;
      AGraphics.DrawRectangle(r);
    end;
  end;
end;

procedure TForm1.TreeNodeCompare(Sender: TObject; Node1,
  Node2: TTMSFNCTreeViewNode; AColumn: Integer; var ACompareResult: Integer);
var
  i1, i2: Integer;
  v1, v2: Double;
  n1, n2: string;
begin
  if AColumn = 2 then
  begin
    v1 := 0;
    v2 := 0;
    n1 := StringReplace(Node1.Text[AColumn], FormatSettings.CurrencyString, '', [rfReplaceAll]);
    n2 := StringReplace(Node2.Text[AColumn], FormatSettings.CurrencyString, '', [rfReplaceAll]);

    TryStrToFloat(n1, v1);
    TryStrToFloat(n2, v2);
    ACompareResult := CompareValue(v1, v2);
    case Tree.SortMode of
      nsmDescending: ACompareResult := ACompareResult * -1;
    end;
  end
  else if AColumn = 3 then
  begin
    i1 := 0;
    i2 := 0;
    n1 := Node1.Text[AColumn];
    n2 := Node2.Text[AColumn];

    TryStrToInt(n1, i1);
    TryStrToInt(n2, i2);
    ACompareResult := CompareValue(i1, i2);
    case Tree.SortMode of
      nsmDescending: ACompareResult := ACompareResult * -1;
    end;
  end;
end;

{ the settings panel into the tree view }
procedure TForm1.ApplySettings;
var
  I: Integer;
begin
  Tree.BeginUpdate;
  try
    if ExpandCheck.Checked then
      Tree.ExpandAll
    else
      Tree.CollapseAll;
    Tree.Columns[1].Visible := DescriptionCheck.Checked;
    Tree.ColumnsAppearance.StretchAll := not DescriptionCheck.Checked;
    Tree.Columns[2].UseDefaultAppearance := not PriceCheck.Checked;
    for I := 0 to Tree.Columns.Count - 1 do
    begin
      if SortCheck.Checked then
        Tree.Columns[I].Sorting := tcsRecursive
      else
        Tree.Columns[I].Sorting := tcsNone;
      Tree.Columns[I].Filtering.Enabled := FilterCheck.Checked;
    end;
    { the filter button takes the room of right-aligned text }
    if FilterCheck.Checked then
      Tree.Columns[2].HorizontalTextAlign := gtaLeading
    else
      Tree.Columns[2].HorizontalTextAlign := gtaTrailing;
    if ClipboardCheck.Checked then
      Tree.Interaction.ClipboardMode := tcmFull
    else
      Tree.Interaction.ClipboardMode := tcmNone;
  finally
    Tree.EndUpdate;
  end;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ApplySettings;
  ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

end.
