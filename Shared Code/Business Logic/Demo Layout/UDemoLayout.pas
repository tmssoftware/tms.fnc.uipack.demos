unit UDemoLayout;

{ Layout helpers shared by the demos that build their settings panel and content in code, the same code for FMX,
  VCL and WEB: controls aligned top or left with margins on the 8 px grid of the demo guidelines, section captions,
  secondary text, check boxes and buttons, and the in-memory datasets of the data demos. }

interface

uses
  {$IFDEF VCL}
  Winapi.Windows, System.SysUtils, System.Classes, System.Types, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls,
  Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton,
  VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCStackPanel;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton,
  FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCStackPanel;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, Types, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, DB, WEBLib.DB, WEBLib.CDS,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText,
  WEBLib.TMSFNCButton,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCStackPanel;
  {$ENDIF}

type
  {$IFDEF WEBLIB}
  TDemoDataSet = TWebClientDataSet;
  TDemoForm = TWebForm;
  TDemoParent = TControl;
  {$ENDIF}
  {$IFNDEF WEBLIB}
  TDemoDataSet = TFDMemTable;
  TDemoForm = TForm;
  {$IFDEF FMX}
  TDemoParent = TFmxObject;
  {$ELSE}
  TDemoParent = TWinControl;
  {$ENDIF}
  {$ENDIF}

  TDemoAlign = (daTop, daLeft, daRight, daBottom, daClient);

  TDemoLayout = class
  private
    FOwner: TDemoForm;
    FPlaceOrder: Integer;
    {$IFNDEF FMX}
    procedure PlaceBeyond(AControl: TControl; AAlign: TDemoAlign);
    {$ENDIF}
    function InnerWidth(AParent: TDemoParent): Integer;
    procedure FitCaption(AControl: TControl; AParent: TDemoParent; AFont: TPersistent; const AText: string);
  public
    constructor Create(AOwner: TDemoForm);
    { a size in pixels at 96 DPI for the form's DPI (VCL: the form is scaled when it loads, controls made in code
      are not); FMX and WEB work in device independent pixels }
    function Size(AValue: Integer): Integer;
    { aligns a control after the controls aligned before it, with margins }
    procedure Place(AControl: TControl; AAlign: TDemoAlign; ASize, ALeft, ATop, ARight, ABottom: Integer);
    { a section caption: 13 px semibold }
    function AddCaption(AParent: TDemoParent; const AText: string; ATop: Integer = 16): TTMSFNCHTMLText;
    { a block of secondary text that wraps; its height follows the text, AHeight is the height while it is empty }
    function AddText(AParent: TDemoParent; const AText: string; AHeight: Integer): TTMSFNCHTMLText;
    { a check box or radio button; a caption too long for one line wraps to two }
    function AddCheck(AParent: TDemoParent; const AText: string; AChecked: Boolean; AOnChange: TNotifyEvent): TTMSFNCCheckBox;
    function AddRadio(AParent: TDemoParent; const AText, AGroup: string; AChecked: Boolean; AOnChange: TNotifyEvent): TTMSFNCRadioButton;
    function AddButton(AParent: TDemoParent; const AText: string; AOnClick: TNotifyEvent): TTMSFNCButton;
    { a plain panel without header, aligned with margins }
    function AddPanel(AParent: TDemoParent; AAlign: TDemoAlign; ASize, ALeft, ATop, ARight, ABottom: Integer): TTMSFNCPanel;
    { the settings panel on the left (260 wide) and the content area (Align Client, no fill or stroke) }
    function AddSettingsPanel(AParent: TDemoParent; AWidth: Integer = 260): TTMSFNCPanel;
    function AddContentPanel(AParent: TDemoParent): TTMSFNCPanel;
    { in-memory datasets: TFDMemTable on FMX and VCL, TWebClientDataSet on WEB }
    function NewDataSet: TDemoDataSet;
    procedure OpenDataSet(ADataSet: TDemoDataSet);
    function NewSource(ADataSet: TDataSet): TDataSource;
    property Owner: TDemoForm read FOwner;
  end;

implementation

{$IFDEF VCL}
type
  TDemoEditAccess = class(TCustomEdit);
{$ENDIF}

constructor TDemoLayout.Create(AOwner: TDemoForm);
begin
  inherited Create;
  FOwner := AOwner;
end;

function TDemoLayout.Size(AValue: Integer): Integer;
begin
  {$IFDEF VCL}
  Result := MulDiv(AValue, FOwner.CurrentPPI, 96);
  {$ELSE}
  Result := AValue;
  {$ENDIF}
end;

function TDemoLayout.InnerWidth(AParent: TDemoParent): Integer;
begin
  { the width a top aligned control gets between the 16 px margins; the parent's width is known before it is shown }
  Result := Round(TControl(AParent).Width) - Size(32);
end;

procedure TDemoLayout.FitCaption(AControl: TControl; AParent: TDemoParent; AFont: TPersistent; const AText: string);
var
  g: TTMSFNCGraphics;
  w: Single;
begin
  { inside a stack or flow panel the demo gives the control its own width }
  if AParent is TTMSFNCCustomLayoutPanel then
    Exit;

  w := 0;
  g := TTMSFNCGraphics.CreateBitmapCanvas;
  try
    if g.BeginScene then
    begin
      g.Font.AssignSource(AFont);
      w := g.CalculateTextWidth(AText);
      g.EndScene;
    end;
  finally
    g.Free;
  end;

  { the glyph and its gap take 28 px of the line }
  if w > InnerWidth(AParent) - Size(28) then
    AControl.Height := Size(48);
end;

procedure TDemoLayout.Place(AControl: TControl; AAlign: TDemoAlign; ASize, ALeft, ATop, ARight, ABottom: Integer);
var
  stacked: Boolean;
begin
  { a stack or flow panel arranges its children itself, in order of creation and with their margins, and skips
    an aligned child: inside one only the size is set }
  stacked := AControl.Parent is TTMSFNCCustomLayoutPanel;

  { a position beyond every control aligned earlier (VCL and WEB order controls of the same alignment by their
    position less their margin, so the steps are larger than any margin) }
  Inc(FPlaceOrder);
  {$IFDEF FMX}
  if not stacked then
  begin
    { a control already aligned goes back to its aligned place when it is moved: free it first }
    AControl.Align := TAlignLayout.None;
    AControl.Position.Y := 100000 + FPlaceOrder * 1000;
    AControl.Position.X := 100000 + FPlaceOrder * 1000;
    case AAlign of
      daTop: AControl.Align := TAlignLayout.Top;
      daLeft: AControl.Align := TAlignLayout.Left;
      daRight: AControl.Align := TAlignLayout.Right;
      daBottom: AControl.Align := TAlignLayout.Bottom;
      daClient: AControl.Align := TAlignLayout.Client;
    end;
    { FMX orders right aligned controls by their current X, which the first alignment has already changed: a new
      one gets an X left of every one placed before, so the first one placed stays furthest right (as in VCL) }
    if AAlign = daRight then
      AControl.Position.X := -FPlaceOrder * 1000;
  end;
  case AAlign of
    daTop, daBottom: AControl.Height := ASize;
    daLeft, daRight: AControl.Width := ASize;
  end;
  AControl.Margins.Rect := RectF(ALeft, ATop, ARight, ABottom);
  {$ELSE}
  if not stacked then
  begin
    { FMX gives the right edge to the right aligned control with the smallest X, VCL and WEB to the one with the
      largest Left: here right aligned controls count down, so the first one placed sits furthest right in every
      framework (the primary button, then Back / Cancel / Later to its left) }
    PlaceBeyond(AControl, AAlign);
    case AAlign of
      daTop: AControl.Align := alTop;
      daLeft: AControl.Align := alLeft;
      daRight: AControl.Align := alRight;
      daBottom: AControl.Align := alBottom;
      daClient: AControl.Align := alClient;
    end;
  end;
  {$IFDEF VCL}
  { an edit made in code keeps the height it is given at every DPI (AutoSize shrank it to the font at 96 DPI only:
    the first scale change switches AutoSize off, as for an edit dropped on a form) }
  if AControl is TCustomEdit then
    TDemoEditAccess(AControl).AutoSize := False;
  {$ENDIF}
  case AAlign of
    daTop, daBottom: AControl.Height := Size(ASize);
    daLeft, daRight: AControl.Width := Size(ASize);
  end;
  AControl.AlignWithMargins := True;
  AControl.Margins.Left := Size(ALeft);
  AControl.Margins.Top := Size(ATop);
  AControl.Margins.Right := Size(ARight);
  AControl.Margins.Bottom := Size(ABottom);
  {$ENDIF}
end;

{$IFNDEF FMX}
{ a position past the controls of the same alignment placed before it in the same parent }
procedure TDemoLayout.PlaceBeyond(AControl: TControl; AAlign: TDemoAlign);
const
  Aligns: array[TDemoAlign] of TAlign = (alTop, alLeft, alRight, alBottom, alClient);
var
  I, edge: Integer;
  c: TControl;
begin
  { next to its siblings: Windows keeps a child window within 32767 pixels of its parent, so a control in a panel
    whose windows are made later (one shown later) would lose its place in the order at a larger position. VCL
    orders each alignment on its own and on one axis (top and bottom by Top, left and right by Left): only those
    siblings and that axis count, or every row of a long settings column would push the next left aligned control
    past that limit again }
  edge := 0;
  for I := 0 to AControl.Parent.ControlCount - 1 do
  begin
    c := AControl.Parent.Controls[I];
    if (c = AControl) or (c.Align <> Aligns[AAlign]) then
      Continue;
    case AAlign of
      daTop, daBottom:
        if c.Top + c.Height > edge then
          edge := c.Top + c.Height;
      daLeft:
        if c.Left + c.Width > edge then
          edge := c.Left + c.Width;
      daRight:
        if c.Left < edge then
          edge := c.Left;
    end;
  end;
  {$IFDEF VCL}
  case AAlign of
    daTop, daBottom: AControl.Top := edge + 100;
    daLeft: AControl.Left := edge + 100;
    { a right aligned one: its right edge left of every other, at any width below 1000 }
    daRight: AControl.Left := edge - 1000;
  end;
  {$ELSE}
  { WEB orders by the position a control was given last, not by where it is aligned, and an auto sized text gives
    its aligned top again at every text change (SetBounds): a top aligned control starts at the bottom of those above
    it, never below its aligned place, so a text that takes its aligned top keeps its row }
  if AAlign = daTop then
    AControl.Top := edge
  else
    AControl.Top := 100000 + FPlaceOrder * 1000;
  if AAlign = daRight then
    AControl.Left := 100000 - FPlaceOrder * 1000
  else
    AControl.Left := 100000 + FPlaceOrder * 1000;
  {$ENDIF}
end;
{$ENDIF}

function TDemoLayout.AddCaption(AParent: TDemoParent; const AText: string; ATop: Integer): TTMSFNCHTMLText;
begin
  Result := TTMSFNCHTMLText.Create(FOwner);
  Result.Parent := AParent;
  Place(Result, daTop, 24, 16, ATop, 16, 4);
  Result.Text := AText;
  Result.HorizontalTextAlign := gtaLeading;
  Result.Fill.Kind := gfkNone;
  Result.Stroke.Kind := gskNone;
  {$IFDEF FMX}
  Result.Font.Size := 13;
  Result.Font.Style := [TFontStyle.fsBold];
  {$ELSE}
  Result.Font.Height := -Size(13);
  Result.Font.Style := [fsBold];
  {$ENDIF}
end;

function TDemoLayout.AddText(AParent: TDemoParent; const AText: string; AHeight: Integer): TTMSFNCHTMLText;
begin
  Result := TTMSFNCHTMLText.Create(FOwner);
  Result.Parent := AParent;
  Place(Result, daTop, AHeight, 16, 4, 16, 4);
  Result.Width := InnerWidth(AParent);
  Result.TextRole := gtrSecondary;
  Result.HorizontalTextAlign := gtaLeading;
  Result.VerticalTextAlign := gtaLeading;
  Result.WordWrapping := True;
  Result.Fill.Kind := gfkNone;
  Result.Stroke.Kind := gskNone;

  { the height follows the wrapped text, also after a text or font change; the width is the aligned one }
  Result.AutoWidth := False;
  Result.AutoSizeSpacing := 2;
  Result.AutoSize := True;
  Result.Text := AText;
end;

function TDemoLayout.AddCheck(AParent: TDemoParent; const AText: string; AChecked: Boolean; AOnChange: TNotifyEvent): TTMSFNCCheckBox;
begin
  Result := TTMSFNCCheckBox.Create(FOwner);
  Result.Parent := AParent;
  Place(Result, daTop, 32, 16, 0, 16, 0);
  Result.Text := AText;
  Result.WordWrapping := True;
  FitCaption(Result, AParent, Result.Font, AText);
  Result.Checked := AChecked;
  Result.OnChange := AOnChange;
end;

function TDemoLayout.AddRadio(AParent: TDemoParent; const AText, AGroup: string; AChecked: Boolean; AOnChange: TNotifyEvent): TTMSFNCRadioButton;
begin
  Result := TTMSFNCRadioButton.Create(FOwner);
  Result.Parent := AParent;
  Place(Result, daTop, 32, 16, 0, 16, 0);
  Result.Text := AText;
  Result.WordWrapping := True;
  FitCaption(Result, AParent, Result.Font, AText);
  Result.GroupName := AGroup;
  Result.Checked := AChecked;
  Result.OnChange := AOnChange;
end;

function TDemoLayout.AddButton(AParent: TDemoParent; const AText: string; AOnClick: TNotifyEvent): TTMSFNCButton;
begin
  Result := TTMSFNCButton.Create(FOwner);
  Result.Parent := AParent;
  Place(Result, daTop, 32, 16, 8, 16, 0);
  Result.Text := AText;
  Result.OnClick := AOnClick;
end;

function TDemoLayout.AddPanel(AParent: TDemoParent; AAlign: TDemoAlign; ASize, ALeft, ATop, ARight, ABottom: Integer): TTMSFNCPanel;
begin
  Result := TTMSFNCPanel.Create(FOwner);
  Result.Parent := AParent;
  Place(Result, AAlign, ASize, ALeft, ATop, ARight, ABottom);
  Result.Header.Visible := False;
end;

function TDemoLayout.AddSettingsPanel(AParent: TDemoParent; AWidth: Integer): TTMSFNCPanel;
begin
  Result := AddPanel(AParent, daLeft, AWidth, 16, 0, 0, 16);
end;

function TDemoLayout.AddContentPanel(AParent: TDemoParent): TTMSFNCPanel;
begin
  Result := AddPanel(AParent, daClient, 0, 16, 0, 16, 16);
  Result.Fill.Kind := gfkNone;
  Result.Stroke.Kind := gskNone;
end;

function TDemoLayout.NewDataSet: TDemoDataSet;
begin
  Result := TDemoDataSet.Create(FOwner);
end;

procedure TDemoLayout.OpenDataSet(ADataSet: TDemoDataSet);
begin
  { an empty in-memory dataset with the field definitions (WEB: opening it creates it) }
  {$IFDEF WEBLIB}
  ADataSet.Active := True;
  {$ELSE}
  ADataSet.CreateDataSet;
  ADataSet.LogChanges := False;
  {$ENDIF}
end;

function TDemoLayout.NewSource(ADataSet: TDataSet): TDataSource;
begin
  {$IFDEF WEBLIB}
  Result := TWebDataSource.Create(FOwner);
  {$ELSE}
  Result := TDataSource.Create(FOwner);
  {$ENDIF}
  Result.DataSet := ADataSet;
end;

end.
