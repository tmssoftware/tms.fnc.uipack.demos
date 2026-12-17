unit UDemo;

{ TMS FNC UI Pack - Styles

  Standard controls and TMS FNC controls side by side under a platform style: VCL styles (TStyleManager) on VCL,
  style books (Windows modern, Windows modern dark, Aqua graphite, loaded from the resources) on FMX. The FNC check
  box, combo box, tree view and grid (VCL: the button too) use AdaptToStyle. A dark application theme picks a dark
  style; a light theme picks the light style chosen before.

  --self-check [--output <folder>] [--ppi <n>] (styles_check.py of the harness): shows every style and then a dark
  and a light application theme, saves a picture of each and ends. }

interface

uses
  System.SysUtils, System.Classes, System.Types, System.IOUtils,
  {$IFDEF VCL}
  Winapi.Windows, Vcl.Forms, Vcl.Controls, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Graphics, Vcl.Imaging.pngimage,
  Vcl.Themes, Vcl.Styles,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCStyles, VCL.TMSFNCTheme, VCL.TMSFNCEdit, VCL.TMSFNCButton, VCL.TMSFNCCheckBox,
  VCL.TMSFNCCustomPicker, VCL.TMSFNCComboBox, VCL.TMSFNCGrid, VCL.TMSFNCTreeViewBase, VCL.TMSFNCTreeViewData,
  VCL.TMSFNCCustomTreeView, VCL.TMSFNCTreeView,
  {$ENDIF}
  {$IFDEF FMX}
  System.UITypes, FMX.Forms, FMX.Types, FMX.Controls, FMX.StdCtrls, FMX.Edit, FMX.ListBox, FMX.Graphics,
  FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCStyles, FMX.TMSFNCTheme, FMX.TMSFNCEdit, FMX.TMSFNCButton, FMX.TMSFNCCheckBox,
  FMX.TMSFNCCustomPicker, FMX.TMSFNCComboBox, FMX.TMSFNCGrid, FMX.TMSFNCTreeViewBase, FMX.TMSFNCTreeViewData,
  FMX.TMSFNCCustomTreeView, FMX.TMSFNCTreeView,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    StyleCaption: TTMSFNCHTMLText;
    StylePicker: TTMSFNCComboBox;
    StyleNote: TTMSFNCHTMLText;
    AdaptCaption: TTMSFNCHTMLText;
    AdaptNote: TTMSFNCHTMLText;
    NativeColumn: TTMSFNCPanel;
    NativeCaption: TTMSFNCHTMLText;
    NativeEdit: TEdit;
    NativeButton: TButton;
    NativeCheck: TCheckBox;
    NativeCombo: TComboBox;
    NativeList: TListBox;
    FNCColumn: TTMSFNCPanel;
    FNCCaption: TTMSFNCHTMLText;
    FNCEdit: TTMSFNCEdit;
    FNCButton: TTMSFNCButton;
    FNCCheck: TTMSFNCCheckBox;
    FNCCombo: TTMSFNCComboBox;
    FNCTree: TTMSFNCTreeView;
    FNCGrid: TTMSFNCGrid;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure StylePickerChange(Sender: TObject);
  private
    FLightIndex: Integer;
    FThemeDark: Boolean; // the application theme was in dark mode at the last change
    FTimer: TTimer;
    FStep: Integer;
    FThemeStep: Integer;
    FOutput: string;
    {$IFDEF VCL}
    FCheckPPI: Integer;
    {$ENDIF}
    {$IFDEF FMX}
    FBooks: array[0..2] of TStyleBook;
    {$ENDIF}
    procedure FillControls;
    procedure FillStyles;
    function IsDarkStyle(AIndex: Integer): Boolean;
    procedure PickStyle(AIndex: Integer);
    procedure StyleChanged;
    procedure ThemeChanged(Sender: TObject);
    procedure StartSelfCheck;
    procedure CheckStep(Sender: TObject);
    procedure ApplicationException(Sender: TObject; E: Exception);
    procedure SaveImage(const AFileName: string);
  public
    destructor Destroy; override;
  end;

var
  Form1: TForm1;

implementation

{$IFDEF VCL}
{$R *.dfm}
{$ENDIF}
{$IFDEF FMX}
{$R *.fmx}
{$ENDIF}

const
  Milestones: array[0..4] of string = ('Design system', 'Components', 'Accessibility', 'Style review', 'Release');
  Pages: array[0..3] of string = ('Overview', 'Design system', 'Components', 'Release checklist');
  Phases: array[0..2] of string = ('Design', 'Development', 'Delivery');

procedure TForm1.FillControls;
var
  I: Integer;
  root: TTMSFNCTreeViewNode;
begin
  { the same content in the standard and the FNC controls }
  for I := 0 to Length(Phases) - 1 do
  begin
    NativeCombo.Items.Add(Phases[I]);
    FNCCombo.Items.Add(Phases[I]);
  end;
  NativeCombo.ItemIndex := 0;
  FNCCombo.ItemIndex := 0;
  for I := 0 to Length(Pages) - 1 do
    NativeList.Items.Add(Pages[I]);
  NativeList.ItemIndex := 1;
  {$IFDEF VCL}
  NativeCombo.Style := Vcl.StdCtrls.csDropDownList;
  FNCButton.AdaptToStyle := True;
  {$ENDIF}

  FNCTree.Columns.Clear;
  FNCTree.Columns.Add.Text := 'Workspace';
  root := FNCTree.AddNode;
  root.Text[0] := 'Design workspace';
  for I := 0 to Length(Pages) - 1 do
    FNCTree.AddNode(root).Text[0] := Pages[I];
  FNCTree.ExpandAll;

  { the grid's style-derived appearance for all columns }
  FNCGrid.UseColumns := False;
  FNCGrid.ColumnCount := 3;
  FNCGrid.RowCount := Length(Milestones) + 1;
  FNCGrid.Cells[0, 0] := 'Milestone';
  FNCGrid.Cells[1, 0] := 'Owner';
  FNCGrid.Cells[2, 0] := 'Status';
  for I := 0 to Length(Milestones) - 1 do
  begin
    FNCGrid.Cells[0, I + 1] := Milestones[I];
    FNCGrid.Cells[1, I + 1] := 'Team ' + IntToStr(I + 1);
    FNCGrid.Cells[2, I + 1] := 'In progress';
  end;
end;

procedure TForm1.FillStyles;
{$IFDEF VCL}
var
  s: string;
begin
  for s in TStyleManager.StyleNames do
    StylePicker.Items.Add(s);
  StylePicker.ItemIndex := StylePicker.Items.IndexOf(TStyleManager.ActiveStyle.Name);
end;
{$ENDIF}
{$IFDEF FMX}
const
  Books: array[0..3] of string = ('Platform default', 'Windows modern', 'Windows modern dark', 'Aqua graphite');
var
  I: Integer;
  stream: TResourceStream;
begin
  { the style books are resources STYLE0..STYLE2 of the project (RCDATA) }
  for I := 0 to Length(Books) - 1 do
    StylePicker.Items.Add(Books[I]);
  for I := 0 to High(FBooks) do
  begin
    FBooks[I] := TStyleBook.Create(Self);
    stream := TResourceStream.Create(HInstance, 'STYLE' + IntToStr(I), PChar(10));
    try
      FBooks[I].LoadFromStream(stream);
    finally
      stream.Free;
    end;
  end;
  StylePicker.ItemIndex := 0;
end;
{$ENDIF}

procedure TForm1.FormCreate(Sender: TObject);
begin
  FillControls;
  FillStyles;
  if StylePicker.ItemIndex > 0 then
    FLightIndex := StylePicker.ItemIndex;
  FormResize(Self);
  TTMSFNCTheme.AddChangeListener(ThemeChanged);
  ThemeChanged(Self);
  if FindCmdLineSwitch('self-check') or FindCmdLineSwitch('-self-check') then
    StartSelfCheck;
end;

destructor TForm1.Destroy;
begin
  TTMSFNCTheme.RemoveChangeListener(ThemeChanged);
  inherited;
end;

procedure TForm1.FormResize(Sender: TObject);
var
  w: Single;
begin
  { the tree's column and the grid's columns fill their width }
  if not Assigned(FNCGrid) or (FNCTree.Columns.Count = 0) then
    Exit;
  FNCTree.Columns[0].Width := FNCTree.Width - 4;
  w := FNCGrid.Width - 4;
  FNCGrid.BeginUpdate;
  try
    FNCGrid.ColumnWidths[0] := w * 0.44;
    FNCGrid.ColumnWidths[1] := w * 0.23;
    FNCGrid.ColumnWidths[2] := w * 0.33;
  finally
    FNCGrid.EndUpdate;
  end;
end;

{ a style of the list with a dark window: "... Dark", and the FMX Aqua graphite style }
function TForm1.IsDarkStyle(AIndex: Integer): Boolean;
begin
  Result := (AIndex >= 0) and (StylePicker.Items[AIndex].ToLower.Contains('dark')
    or StylePicker.Items[AIndex].ToLower.Contains('graphite'));
end;

procedure TForm1.PickStyle(AIndex: Integer);
begin
  StylePicker.OnChange := nil;
  try
    StylePicker.ItemIndex := AIndex;
  finally
    StylePicker.OnChange := StylePickerChange;
  end;
  StyleChanged;
end;

{ An application theme in dark mode over a light platform style leaves the standard controls light on a dark form:
  the demo then picks the dark style of the list, and the light one picked before when the theme turns light again
  or goes. Only a flip of the theme's mode changes the style: another theme of the same mode, or an accent, keeps
  the style the user picked. }
procedure TForm1.ThemeChanged(Sender: TObject);
var
  theme: TTMSFNCThemeDefinition;
  dark: Boolean;
  I: Integer;
begin
  dark := False;
  if TTMSFNCTheme.Current <> '' then
  begin
    theme := TTMSFNCTheme.FindTheme(TTMSFNCTheme.Current);
    if Assigned(theme) and (theme.Mode = tmHighContrast) then
      Exit;
    dark := Assigned(theme) and (theme.Mode = tmDark);
  end;
  if dark = FThemeDark then
    Exit;
  FThemeDark := dark;
  if dark = IsDarkStyle(StylePicker.ItemIndex) then
    Exit;
  if not dark then
  begin
    PickStyle(FLightIndex);
    Exit;
  end;
  for I := 0 to StylePicker.Items.Count - 1 do
    if IsDarkStyle(I) then
    begin
      PickStyle(I);
      Exit;
    end;
end;

procedure TForm1.StyleChanged;
begin
  if StylePicker.ItemIndex < 0 then
    Exit;
  if not IsDarkStyle(StylePicker.ItemIndex) then
    FLightIndex := StylePicker.ItemIndex;
  {$IFDEF VCL}
  TStyleManager.SetStyle(StylePicker.Items[StylePicker.ItemIndex]);
  {$ENDIF}
  {$IFDEF FMX}
  if StylePicker.ItemIndex = 0 then
    StyleBook := nil
  else
    StyleBook := FBooks[StylePicker.ItemIndex - 1];
  {$ENDIF}
  FormResize(Self);
end;

procedure TForm1.StylePickerChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  StyleChanged;
  ShowLastAction('Style: ' + StylePicker.Items[StylePicker.ItemIndex]);
end;

{ the self-check of the harness }

procedure TForm1.StartSelfCheck;
var
  I: Integer;
begin
  FOutput := TPath.Combine(ExtractFilePath(ParamStr(0)), 'output');
  for I := 1 to ParamCount - 1 do
    if ParamStr(I) = '--output' then
      FOutput := ExpandFileName(ParamStr(I + 1));
  ForceDirectories(FOutput);
  Application.OnException := ApplicationException;
  {$IFDEF VCL}
  for I := 1 to ParamCount - 1 do
    if ParamStr(I) = '--ppi' then
      FCheckPPI := StrToInt(ParamStr(I + 1));
  {$ENDIF}
  FStep := -1;
  FTimer := TTimer.Create(Self);
  FTimer.Interval := 1200;
  FTimer.OnTimer := CheckStep;
  FTimer.Enabled := True;
end;

procedure TForm1.SaveImage(const AFileName: string);
var
  B: TBitmap;
  {$IFDEF VCL}
  P: TPngImage;
  DC: HDC;
  {$ELSE}
  Scale: Single;
  {$ENDIF}
begin
  {$IFDEF VCL}
  B := TBitmap.Create;
  try
    B.SetSize(ClientWidth, ClientHeight);
    RedrawWindow(Handle, nil, 0, RDW_INVALIDATE or RDW_ERASE or RDW_ALLCHILDREN or RDW_UPDATENOW);
    GdiFlush;
    DC := GetDC(Handle);
    try
      BitBlt(B.Canvas.Handle, 0, 0, ClientWidth, ClientHeight, DC, 0, 0, SRCCOPY);
    finally
      ReleaseDC(Handle, DC);
    end;
    P := TPngImage.Create;
    try
      P.Assign(B);
      P.SaveToFile(AFileName);
    finally
      P.Free;
    end;
  finally
    B.Free;
  end;
  {$ELSE}
  Scale := (Self as IScene).GetSceneScale;
  B := TBitmap.Create(Round(ClientWidth * Scale), Round(ClientHeight * Scale));
  try
    B.BitmapScale := Scale;
    PaintTo(B.Canvas);
    B.SaveToFile(AFileName);
  finally
    B.Free;
  end;
  {$ENDIF}
end;

procedure TForm1.CheckStep(Sender: TObject);
var
  Name: string;
  C: Char;
begin
  FTimer.Enabled := False;
  {$IFDEF VCL}
  if (FStep = -1) and (FCheckPPI > 0) then
  begin
    ScaleForPPI(FCheckPPI);
    ClientWidth := MulDiv(1000, FCheckPPI, 96);
    ClientHeight := MulDiv(620, FCheckPPI, 96);
    FormResize(Self);
  end;
  {$ENDIF}
  if (FStep >= 0) and (FThemeStep = 0) then
  begin
    Name := StylePicker.Items[StylePicker.ItemIndex];
    for C in TPath.GetInvalidFileNameChars do
      Name := Name.Replace(C, '_');
    SaveImage(TPath.Combine(FOutput, Format('%.2d-%s.png', [FStep, Name])));
  end;
  Inc(FStep);
  if FStep = StylePicker.Items.Count then
  begin
    { then an application theme in dark and in light mode: the demo follows with the dark style and back }
    case FThemeStep of
      0: TTMSFNCTheme.Apply('Fluent Dark');
      1:
        begin
          SaveImage(TPath.Combine(FOutput, 'theme-dark.png'));
          TTMSFNCTheme.Apply('Fluent Light');
        end;
    else
      SaveImage(TPath.Combine(FOutput, 'theme-light.png'));
      TTMSFNCTheme.Apply('');
      TFile.WriteAllText(TPath.Combine(FOutput, 'success.txt'),
        IntToStr(FStep) + ' styles captured');
      Application.Terminate;
      Exit;
    end;
    Inc(FThemeStep);
    Dec(FStep);
    FTimer.Enabled := True;
    Exit;
  end;
  StylePicker.ItemIndex := FStep;
  StyleChanged;
  FTimer.Enabled := True;
end;

procedure TForm1.ApplicationException(Sender: TObject; E: Exception);
begin
  if Assigned(FTimer) then
    FTimer.Enabled := False;
  TFile.WriteAllText(TPath.Combine(FOutput, 'error.txt'), E.ClassName + ': ' + E.Message);
  System.ExitCode := 1;
  Application.Terminate;
end;

end.
