unit UDemo;

{ TMS FNC UI Pack - Theming in Code

  Two themes registered in code, Acme Light and Acme Dark (each other's counterpart), extend the Modern themes with
  the Acme red accent, a 6 px control radius and a class override for the data grid. Everything else is set up in
  the designer: the FNC tree view, planner and data grid with their data, and Delphi's own TButton, TCheckBox,
  TEdit and TListBox, which follow the theme through the platform style the frame's theme manager recolors. The
  button in the settings switches between Acme and the built-in theme; the light or dark one follows the frame's mode. }

interface

uses
  {$IFDEF VCL}
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.StdCtrls,
  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.StorageBin, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCTreeView, VCL.TMSFNCPlanner,
  VCL.TMSFNCDataGrid, VCL.TMSFNCTheme, VCL.TMSFNCThemeStyles,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.StdCtrls, FMX.Edit, FMX.ListBox, FMX.Layouts, FMX.Controls.Presentation,
  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.StorageBin, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCTreeView, FMX.TMSFNCPlanner,
  FMX.TMSFNCDataGrid, FMX.TMSFNCTheme,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    CodeCaption: TTMSFNCHTMLText;
    SwitchButton: TTMSFNCButton;
    CodeNote: TTMSFNCHTMLText;
    StandardCaption: TTMSFNCHTMLText;
    StandardNote: TTMSFNCHTMLText;
    SaveButton: TButton;
    NotifyCheck: TCheckBox;
    CompanyEdit: TEdit;
    FoldersList: TListBox;
    {$IFDEF FMX}
    FoldersItem1: TListBoxItem;
    FoldersItem2: TListBoxItem;
    FoldersItem3: TListBoxItem;
    FoldersItem4: TListBoxItem;
    FoldersItem5: TListBoxItem;
    {$ENDIF}
    ProjectsGrid: TTMSFNCDataGrid;
    FilesTree: TTMSFNCTreeView;
    WeekPlanner: TTMSFNCPlanner;
    Projects: TFDMemTable;
    ProjectsSource: TDataSource;
    procedure SwitchButtonClick(Sender: TObject);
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
  AcmeLight = 'Acme Light';
  AcmeDark = 'Acme Dark';
  BaseLight = 'Fluent Light';
  BaseDark = 'Fluent Dark';

{ the Acme themes: Modern with the Acme red, a 6 px control radius and the grid's column headers in the accent }
procedure RegisterAcmeThemes;
var
  d: TTMSFNCThemeDefinition;
begin
  d := TTMSFNCThemeDefinition.Create(AcmeLight);
  d.Extends := BaseLight;
  d.Mode := tmLight;
  d.Counterpart := AcmeDark;
  d.WithToken(ttAccent, '#C8102E').WithMetric(tmxRadiusControl, 6)
    .WithClassOverride('TTMSFNCDataGrid', 'CellAppearance.FixedLayout.Fill', '@Accent')
    .WithClassOverride('TTMSFNCDataGrid', 'CellAppearance.FixedLayout.Font', '@TextOnAccent');
  TTMSFNCTheme.RegisterTheme(d);

  d := TTMSFNCThemeDefinition.Create(AcmeDark);
  d.Extends := BaseDark;
  d.Mode := tmDark;
  d.Counterpart := AcmeLight;
  d.WithToken(ttAccent, '#FF5A6E').WithMetric(tmxRadiusControl, 6)
    .WithClassOverride('TTMSFNCDataGrid', 'CellAppearance.FixedLayout.Fill', '@Accent')
    .WithClassOverride('TTMSFNCDataGrid', 'CellAppearance.FixedLayout.Font', '@TextOnAccent');
  TTMSFNCTheme.RegisterTheme(d);
end;

procedure TForm1.SwitchButtonClick(Sender: TObject);
var
  dark: Boolean;
begin
  { the same mode (light or dark) in the other family }
  dark := (ThemeManager.Theme = AcmeDark) or (ThemeManager.Theme = BaseDark);
  if (ThemeManager.Theme = AcmeLight) or (ThemeManager.Theme = AcmeDark) then
  begin
    if dark then
      ThemeManager.Theme := BaseDark
    else
      ThemeManager.Theme := BaseLight;
    SwitchButton.Text := 'Switch to Acme';
  end
  else
  begin
    if dark then
      ThemeManager.Theme := AcmeDark
    else
      ThemeManager.Theme := AcmeLight;
    SwitchButton.Text := 'Switch to the built-in theme';
  end;
  ShowLastAction('Theme: ' + ThemeManager.Theme);
end;

initialization
  { before the form is created: the theme manager can name the Acme themes }
  RegisterAcmeThemes;

end.
