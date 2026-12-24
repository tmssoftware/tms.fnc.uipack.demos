unit UDemo;

{ TMS FNC UI Pack - XData Board

  The orders and the team tasks of a TMS XData server (Shared Code\XData Demo Server) in a DataGrid and a Kanban
  board. Both were bound in the IDE with Bind to data, without code: the data module UAppData holds a TTMSFNCDataSet
  and a TTMSFNCDataLinkREST per control and the TTMSFNCDataSettings that load them in the background; Demo.data.json
  holds the address of the server per profile. The tasks need the sign-in of the server (user demo, the password its
  window shows): the settings ask for it and keep it in the credential store of Windows, never in a file. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCCustomControl, VCL.TMSFNCDataGridCore,
  VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid, VCL.TMSFNCKanbanBoard,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCCustomControl, FMX.TMSFNCDataGridCore,
  FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid, FMX.TMSFNCKanbanBoard,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    OrdersCaption: TTMSFNCHTMLText;
    OrdersText: TTMSFNCHTMLText;
    TasksCaption: TTMSFNCHTMLText;
    TasksText: TTMSFNCHTMLText;
    ServerCaption: TTMSFNCHTMLText;
    ServerText: TTMSFNCHTMLText;
    OrdersGrid: TTMSFNCDataGrid;
    TasksBoard: TTMSFNCKanbanBoard;
  end;

var
  Form1: TForm1;

implementation

uses
  UAppData;

{$IFDEF FMX}
{$R *.fmx}
{$ENDIF}
{$IFDEF VCL}
{$R *.dfm}
{$ENDIF}

end.
