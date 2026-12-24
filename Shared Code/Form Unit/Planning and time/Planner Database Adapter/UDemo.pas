unit UDemo;

{ TMS FNC UI Pack - Planner Database Adapter

  demo-colors: the item colours (Color field of the data set, DefaultItem font colours) are the subject

  A modeling agency: a model per position (picture and name from the bitmap container) and a week of bookings in an
  in-memory dataset (TClientDataSet on FMX and VCL, TWebClientDataSet on WEB) behind the planner through
  TTMSFNCPlannerDatabaseAdapter. Edits in the planner are written to the dataset; OnFieldsToItem gives each item the
  colour of its Color field. Items are edited with the recurrency editor; the export writes a PDF page per model. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Types, System.DateUtils, Vcl.Controls, Vcl.Forms, Data.DB,
  Datasnap.DBClient,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCBitmapContainer, VCL.TMSFNCPlannerBase,
  VCL.TMSFNCPlannerData, VCL.TMSFNCPlanner, VCL.TMSFNCPlannerDatabaseAdapter, VCL.TMSFNCPlannerItemEditorRecurrency,
  VCL.TMSFNCPDFLib,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.DateUtils, FMX.Types, FMX.Controls,
  FMX.Forms, Data.DB, Datasnap.DBClient,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCBitmapContainer, FMX.TMSFNCPlannerBase,
  FMX.TMSFNCPlannerData, FMX.TMSFNCPlanner, FMX.TMSFNCPlannerDatabaseAdapter, FMX.TMSFNCPlannerItemEditorRecurrency,
  FMX.TMSFNCPDFLib,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, Types, DateUtils, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, DB, WEBLib.DB, WEBLib.CDS,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton,
  WEBLib.TMSFNCBitmapContainer, WEBLib.TMSFNCPlannerBase, WEBLib.TMSFNCPlannerData, WEBLib.TMSFNCPlanner,
  WEBLib.TMSFNCPlannerDatabaseAdapter, WEBLib.TMSFNCPlannerItemEditorRecurrency, WEBLib.TMSFNCPDFLib,
  {$ENDIF}
  UDemoFrame;

type
  {$IFDEF WEBLIB}
  TDemoDataSet = TWebClientDataSet;
  {$ELSE}
  TDemoDataSet = TClientDataSet;
  {$ENDIF}

  TForm1 = class(TDemoFrameForm)
    DataCaption: TTMSFNCHTMLText;
    ConnectButton: TTMSFNCButton;
    DataNote: TTMSFNCHTMLText;
    ExportCaption: TTMSFNCHTMLText;
    ExportButton: TTMSFNCButton;
    ExportNote: TTMSFNCHTMLText;
    AboutCaption: TTMSFNCHTMLText;
    AboutNote: TTMSFNCHTMLText;
    Planner: TTMSFNCPlanner;
    Images: TTMSFNCBitmapContainer;
    Adapter: TTMSFNCPlannerDatabaseAdapter;
    ItemEditor: TTMSFNCPlannerItemEditorRecurrency;
    procedure FormCreate(Sender: TObject);
    procedure ConnectButtonClick(Sender: TObject);
    procedure ExportButtonClick(Sender: TObject);
    procedure AdapterFieldsToItem(Sender: TObject; AFields: TFields; AItem: TTMSFNCPlannerItem);
    procedure PlannerAfterNavigateToDateTime(Sender: TObject; ADirection: TTMSFNCPlannerNavigationDirection;
      ACurrentDateTime, ANewDateTime: TDateTime);
    procedure PlannerIsDateTimeSub(Sender: TObject; ADateTime: TDateTime; var AIsSub: Boolean);
  private
    FBookings: TDemoDataSet;
    procedure SetupPlanner;
    procedure CreateData;
    {$IFDEF WEBLIB}
    procedure FontCacheReady(Sender: TObject);
    {$ENDIF}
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

type
  TBooking = record
    Model: Integer;
    StartDay, StartHour, EndDay, EndHour: Double;
    Title, Text, Recurrency: string;
  end;

const
  { the bookings of the week, from today: the model (resource), the start and end day and hour, the title and text
    and an iCal recurrence rule }
  Bookings: array[0..19] of TBooking = (
    (Model: 0; StartDay: 0; StartHour: 12; EndDay: 0; EndHour: 20; Title: 'New York'; Text: 'Shoe model'; Recurrency: ''),
    (Model: 0; StartDay: 1; StartHour: 11.5; EndDay: 1; EndHour: 16.25; Title: 'L.A.'; Text: 'Audition for movie'; Recurrency: ''),
    (Model: 0; StartDay: 3; StartHour: 11.5; EndDay: 3; EndHour: 17; Title: 'Antwerp'; Text: 'Clothing line shoot'; Recurrency: ''),
    (Model: 0; StartDay: 4; StartHour: 8; EndDay: 5; EndHour: 15; Title: 'Milan'; Text: 'Fashion Show'; Recurrency: ''),
    (Model: 1; StartDay: 0; StartHour: 8; EndDay: 0; EndHour: 12; Title: 'Instagram'; Text: 'Create new content for page'; Recurrency: 'RRULE:FREQ=WEEKLY;BYDAY=TU,TH'),
    (Model: 1; StartDay: 2; StartHour: 14; EndDay: 2; EndHour: 22; Title: 'Miami'; Text: 'Weekly shoot at the beach'; Recurrency: 'RRULE:FREQ=WEEKLY'),
    (Model: 2; StartDay: 0; StartHour: 10; EndDay: 0; EndHour: 20; Title: 'TV Ad'; Text: 'Advertisement for toothpaste'; Recurrency: ''),
    (Model: 2; StartDay: 5; StartHour: 8; EndDay: 5; EndHour: 16; Title: 'Casting'; Text: 'Casting to become the face of a fashion house'; Recurrency: ''),
    (Model: 2; StartDay: 2; StartHour: 4; EndDay: 3; EndHour: 20; Title: 'Barcelona'; Text: 'Meet with Daniel Harris for audition'; Recurrency: ''),
    (Model: 4; StartDay: 3; StartHour: 11.5; EndDay: 3; EndHour: 21.5; Title: 'Clothes'; Text: 'New clothes line presentation in Milan'; Recurrency: ''),
    (Model: 4; StartDay: 5; StartHour: 8; EndDay: 5; EndHour: 16; Title: 'Casting'; Text: 'Casting to become the face of a fashion house'; Recurrency: ''),
    (Model: 4; StartDay: 8; StartHour: 9.25; EndDay: 8; EndHour: 18.75; Title: 'Extras'; Text: 'Extras role in new sitcom'; Recurrency: ''),
    (Model: 3; StartDay: 0; StartHour: 4; EndDay: 0; EndHour: 22; Title: 'Photoshoot'; Text: 'Photoshoot for a travel magazine'; Recurrency: 'RRULE:FREQ=DAILY;BYDAY=MO,FR'),
    (Model: 3; StartDay: 1; StartHour: 12; EndDay: 1; EndHour: 20; Title: 'Mall Model'; Text: 'Live model in Haute Couture'; Recurrency: 'RRULE:FREQ=DAILY;BYDAY=SA,SU'),
    (Model: 5; StartDay: 1; StartHour: 12; EndDay: 2; EndHour: 20; Title: 'Catwalk'; Text: 'Catwalk in Paris'; Recurrency: ''),
    (Model: 6; StartDay: 0; StartHour: 4; EndDay: 1; EndHour: 16; Title: 'TV Ad'; Text: 'Dinner with friends at the seafood restaurant while shooting a new advertisement'; Recurrency: ''),
    (Model: 6; StartDay: 4; StartHour: 4; EndDay: 4; EndHour: 20.5; Title: 'Catwalk'; Text: 'Catwalk in Barcelona'; Recurrency: ''),
    (Model: 6; StartDay: 5; StartHour: 8; EndDay: 5; EndHour: 16; Title: 'Casting'; Text: 'Casting to become the face of a fashion house'; Recurrency: ''),
    (Model: 7; StartDay: 1; StartHour: 0; EndDay: 1; EndHour: 12; Title: 'Portfolio'; Text: 'Shoot at the market in Phuket'; Recurrency: ''),
    (Model: 7; StartDay: 3.5; StartHour: 4; EndDay: 3.5; EndHour: 22; Title: 'Night event'; Text: 'Steward on an exclusive night event'; Recurrency: ''));
  { the item colour of each model }
  ModelColors: array[0..7] of TTMSFNCGraphicsColor = (gcOrange, gcDarkgray, gcSteelblue, gcSkyblue, gcSeagreen,
    gcPlum, gcLightpink, gcDarkkhaki);
  {$IFDEF WEBLIB}
  { the PDF library of the browser draws text with a font from the font cache }
  PDFFont = 'Roboto';
  {$ELSE}
  PDFFont = 'Arial';
  {$ENDIF}

procedure TForm1.SetupPlanner;
var
  I: Integer;
  res: TTMSFNCPlannerResource;
begin
  { a week of 4-hour units, a model with picture and name per position }
  Planner.BeginUpdate;
  try
    Planner.BitmapContainer := Images;
    Planner.Interaction.UpdateMode := pumDialog;
    Planner.Interaction.TopNavigationButtons := [pnbPrevious, pnbNext];
    Planner.Interaction.MouseInsertMode := pmimAfterSelection;
    Planner.Interaction.KeyboardInsertMode := pkimSelection;
    Planner.DefaultItem.FontColor := gcWhite;
    Planner.DefaultItem.TitleFontColor := gcWhite;
    Planner.ModeSettings.StartTime := Now;
    Planner.Mode := pmDay;
    Planner.TimeLine.DisplayUnit := 240;
    Planner.TimeLine.DisplayUnitFormat := 'dddd dd/mm';
    Planner.TimeLine.DisplaySubUnitFormat := 'hh:nn';
    Planner.TimeLine.DisplayEnd := Round((MinsPerDay * 7) / Planner.TimeLine.DisplayUnit) - 1;
    Planner.TimeLineAppearance.LeftSize := Planner.ScalePaintValue(200);
    Planner.PositionsAppearance.TopSize := Planner.ScalePaintValue(120);
    Planner.Resources.Clear;
    for I := 0 to Images.Items.Count - 1 do
    begin
      res := Planner.Resources.Add;
      res.Name := Images.Items[I].Name;
      res.Text := '<img width="80" src="' + res.Name + '"></img><br><p align="center">' + res.Name + '</p>';
    end;
    Planner.Positions.Count := Planner.Resources.Count;
    Planner.ItemEditor := ItemEditor;
    Planner.Adapter := Adapter;
  finally
    Planner.EndUpdate;
  end;
end;

procedure TForm1.CreateData;
var
  I: Integer;
  ds: TDataSource;
begin
  FBookings := TDemoDataSet.Create(Self);
  FBookings.FieldDefs.Add('Id', ftString, 40);
  FBookings.FieldDefs.Add('Resource', ftInteger);
  FBookings.FieldDefs.Add('Title', ftString, 40);
  FBookings.FieldDefs.Add('Text', ftString, 255);
  FBookings.FieldDefs.Add('StartTime', ftDateTime);
  FBookings.FieldDefs.Add('EndTime', ftDateTime);
  FBookings.FieldDefs.Add('Recurrency', ftString, 255);
  FBookings.FieldDefs.Add('Color', ftInteger);
  {$IFDEF WEBLIB}
  FBookings.Active := True;
  {$ELSE}
  FBookings.CreateDataSet;
  {$ENDIF}
  for I := 0 to Length(Bookings) - 1 do
  begin
    FBookings.Append;
    FBookings.FieldByName('Id').AsString := IntToStr(I + 1);
    FBookings.FieldByName('Resource').AsInteger := Bookings[I].Model;
    FBookings.FieldByName('Title').AsString := Bookings[I].Title;
    FBookings.FieldByName('Text').AsString := Bookings[I].Text;
    FBookings.FieldByName('StartTime').AsDateTime := Int(Now) + Bookings[I].StartDay + Bookings[I].StartHour / 24;
    FBookings.FieldByName('EndTime').AsDateTime := Int(Now) + Bookings[I].EndDay + Bookings[I].EndHour / 24;
    FBookings.FieldByName('Recurrency').AsString := Bookings[I].Recurrency;
    FBookings.FieldByName('Color').AsInteger := Integer(ModelColors[Bookings[I].Model]);
    FBookings.Post;
  end;

  {$IFDEF WEBLIB}
  ds := TWebDataSource.Create(Self);
  {$ELSE}
  ds := TDataSource.Create(Self);
  {$ENDIF}
  ds.DataSet := FBookings;
  Adapter.Item.AutoIncrementDBKey := False;
  Adapter.Item.DataSource := ds;
  Adapter.Item.DBKey := 'Id';
  Adapter.Item.StartTime := 'StartTime';
  Adapter.Item.EndTime := 'EndTime';
  Adapter.Item.Title := 'Title';
  Adapter.Item.Text := 'Text';
  Adapter.Item.Resource := 'Resource';
  Adapter.Item.Recurrency := 'Recurrency';
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  {$IFDEF WEBLIB}
  ExportButton.Enabled := False;
  Application.OnFontCacheReady := FontCacheReady;
  AddFontToCache('https://download.tmssoftware.com/tmsweb/pdf/fonts/Roboto-Regular.ttf');
  {$ENDIF}
  SetupPlanner;
  CreateData;
  Adapter.Active := True;
end;

{$IFDEF WEBLIB}
procedure TForm1.FontCacheReady(Sender: TObject);
begin
  ExportButton.Enabled := True;
end;
{$ENDIF}

procedure TForm1.ConnectButtonClick(Sender: TObject);
begin
  FBookings.Active := not FBookings.Active;
  if FBookings.Active then
  begin
    ConnectButton.Text := 'Disconnect';
    ShowLastAction('Connected: the items are loaded from the dataset');
  end
  else
  begin
    ConnectButton.Text := 'Connect';
    ShowLastAction('Disconnected');
  end;
end;

procedure TForm1.ExportButtonClick(Sender: TObject);
const
  Offset = 30;
var
  pdf: TTMSFNCPDFLib;
  r: TRectF;
  I, J, pages: Integer;
  it: TTMSFNCPlannerItem;
  txt: string;
  newpage: Boolean;

  procedure DrawLine(const AText: string);
  begin
    { draw, measure, then move the rectangle below the text }
    pdf.Graphics.DrawHTMLText(AText, r);
    r := pdf.Graphics.DrawHTMLText(AText, r, True, 1, True);
    r := RectF(Offset, r.Bottom + 20, pdf.PageWidth - Offset, pdf.PageHeight - Offset);
  end;

begin
  pages := 0;
  pdf := TTMSFNCPDFLib.Create;
  try
    {$IFDEF WEBLIB}
    pdf.FontFallBackList.Insert(0, PDFFont);
    {$ENDIF}
    pdf.BitmapContainer := Images;
    pdf.BeginDocument('PlannerDatabaseAdapter.pdf');
    pdf.Header := '';
    pdf.Footer := '';
    { a page per model with its items }
    for I := 0 to Planner.Resources.Count - 1 do
    begin
      newpage := True;
      for J := 0 to Planner.Items.Count - 1 do
      begin
        it := Planner.Items[J];
        if it.Resource <> I then
          Continue;
        if newpage then
        begin
          pdf.NewPage;
          Inc(pages);
          pdf.Graphics.Font.Name := PDFFont;
          pdf.Graphics.Font.Size := 24;
          r := RectF(Offset * 2, Offset, pdf.PageWidth - 2 * Offset, pdf.PageHeight - Offset);
          DrawLine(Planner.Resources[I].Text);
          pdf.Graphics.Font.Size := 14;
          newpage := False;
        end;
        txt := FormatDateTime('dd/mm hh:nn', it.StartTime) + ' - ';
        if CompareDate(it.StartTime, it.EndTime) = 0 then
          txt := txt + FormatDateTime('hh:nn', it.EndTime)
        else
          txt := txt + FormatDateTime('dd/mm hh:nn', it.EndTime);
        DrawLine(txt + ' | <b><font color="' + TTMSFNCGraphics.ColorToHTML(it.Color) + '">' + it.Title +
          ':</font></b> ' + it.Text);
      end;
    end;
    pdf.EndDocument(True);
  finally
    pdf.Free;
  end;
  ShowLastAction('Exported ' + IntToStr(pages) + ' pages to PlannerDatabaseAdapter.pdf');
end;

procedure TForm1.AdapterFieldsToItem(Sender: TObject; AFields: TFields; AItem: TTMSFNCPlannerItem);
var
  c: TTMSFNCGraphicsColor;
begin
  c := TTMSFNCGraphicsColor(AFields.FieldByName('Color').AsInteger);
  if c <> 0 then
    AItem.Color := c
  else
    AItem.Color := Planner.DefaultItem.Color;
end;

procedure TForm1.PlannerAfterNavigateToDateTime(Sender: TObject; ADirection: TTMSFNCPlannerNavigationDirection;
  ACurrentDateTime, ANewDateTime: TDateTime);
begin
  { recurring items are expanded for the visible period }
  Adapter.LoadItems;
end;

procedure TForm1.PlannerIsDateTimeSub(Sender: TObject; ADateTime: TDateTime; var AIsSub: Boolean);
begin
  { only midnight starts a main unit (the day) }
  AIsSub := Frac(ADateTime) > 0;
end;

end.
