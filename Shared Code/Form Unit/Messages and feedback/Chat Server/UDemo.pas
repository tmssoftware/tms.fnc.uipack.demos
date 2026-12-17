unit UDemo;

{ TMS FNC UI Pack - Chat Server

  The server of the Chat Client demo: Start server listens on the port, every message of a client is passed on to
  the other clients, and the log shows who connects, disconnects and what is sent. FMX and VCL are an Indy TCP server
  (one line per message; every connection keeps a queue of the messages for it), the VCL server of the WEB folder
  (defines WEBSOCKETSERVER) a WebSocket server for the WEB Chat Client. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCEdit, VCL.TMSFNCButton,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.Controls.Presentation, FMX.ScrollBox,
  FMX.Memo, FMX.Memo.Types,
  FMX.TMSFNCTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCEdit, FMX.TMSFNCButton,
  {$ENDIF}

  {$IFDEF WEBSOCKETSERVER}
  WEBLib.WebSocketServer,
  {$ELSE}
  IdContext, IdCustomTCPServer, IdTCPServer,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ServerCaption: TTMSFNCHTMLText;
    PortLabel: TTMSFNCHTMLText;
    PortEdit: TTMSFNCEdit;
    StartButton: TTMSFNCButton;
    ServerNote: TTMSFNCHTMLText;
    Log: TMemo;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure StartButtonClick(Sender: TObject);
  private
    {$IFDEF WEBSOCKETSERVER}
    FServer: TTMSWebSocketServer;
    procedure ServerConnect(Sender: TObject; AConnection: TTMSWebSocketConnection);
    procedure ServerDisconnect(Sender: TObject; AConnection: TTMSWebSocketConnection);
    procedure ServerMessage(Sender: TObject; AConnection: TTMSWebSocketConnection; const AMessage: string);
    {$ELSE}
    FServer: TIdTCPServer;
    procedure ServerConnect(AContext: TIdContext);
    procedure ServerDisconnect(AContext: TIdContext);
    procedure ServerExecute(AContext: TIdContext);
    {$ENDIF}
    procedure AddLog(const AText: string);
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

{$IFNDEF WEBSOCKETSERVER}
uses
  IdTCPConnection, IdYarn, IdThreadSafe;

type
  { a connection with an ID and the messages of the other clients still to send to it }
  TChatContext = class(TIdServerContext)
  private
    FQueue: TIdThreadSafeStringList;
    FID: string;
  public
    constructor Create(AConnection: TIdTCPConnection; AYarn: TIdYarn; AList: TIdContextThreadList = nil); override;
    destructor Destroy; override;
    procedure AddToQueue(const AText: string);
    procedure SendQueue;
    property ID: string read FID write FID;
  end;

constructor TChatContext.Create(AConnection: TIdTCPConnection; AYarn: TIdYarn; AList: TIdContextThreadList);
begin
  inherited;
  FQueue := TIdThreadSafeStringList.Create;
end;

destructor TChatContext.Destroy;
begin
  FQueue.Free;
  inherited;
end;

procedure TChatContext.AddToQueue(const AText: string);
begin
  FQueue.Add(AText);
end;

procedure TChatContext.SendQueue;
var
  list, pending: TStringList;
  I: Integer;
begin
  pending := TStringList.Create;
  try
    list := FQueue.Lock;
    try
      pending.Assign(list);
      list.Clear;
    finally
      FQueue.Unlock;
    end;
    for I := 0 to pending.Count - 1 do
      Connection.IOHandler.WriteLn(pending[I]);
  finally
    pending.Free;
  end;
end;
{$ENDIF}

procedure TForm1.FormCreate(Sender: TObject);
begin
  {$IFDEF WEBSOCKETSERVER}
  FServer := TTMSWebSocketServer.Create(Self);
  FServer.OnConnect := ServerConnect;
  FServer.OnDisconnect := ServerDisconnect;
  FServer.OnMessageReceived := ServerMessage;
  {$ELSE}
  FServer := TIdTCPServer.Create(Self);
  FServer.ContextClass := TChatContext;
  FServer.OnConnect := ServerConnect;
  FServer.OnDisconnect := ServerDisconnect;
  FServer.OnExecute := ServerExecute;
  {$ENDIF}
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  { no log lines from a closing connection into a form that goes }
  FServer.OnConnect := nil;
  FServer.OnDisconnect := nil;
  FServer.Active := False;
end;

procedure TForm1.StartButtonClick(Sender: TObject);
begin
  if FServer.Active then
  begin
    FServer.Active := False;
    AddLog('[Stopped]');
  end
  else
  begin
    {$IFDEF WEBSOCKETSERVER}
    FServer.Port := StrToInt(PortEdit.Text);
    {$ELSE}
    FServer.DefaultPort := StrToInt(PortEdit.Text);
    {$ENDIF}
    FServer.Active := True;
    AddLog('[Listening] port ' + PortEdit.Text);
  end;
  PortEdit.Enabled := not FServer.Active;
  if FServer.Active then
    StartButton.Text := 'Stop server'
  else
    StartButton.Text := 'Start server';
  ShowLastAction(StartButton.Text + ' (port ' + PortEdit.Text + ')');
end;

{ a log line from any thread: added in the main thread }
procedure TForm1.AddLog(const AText: string);
begin
  TThread.Queue(nil,
    procedure
    begin
      Log.Lines.Add(AText);
    end);
end;

{$IFDEF WEBSOCKETSERVER}
procedure TForm1.ServerConnect(Sender: TObject; AConnection: TTMSWebSocketConnection);
begin
  AddLog('[Connected] ' + AConnection.PeerIP);
end;

procedure TForm1.ServerDisconnect(Sender: TObject; AConnection: TTMSWebSocketConnection);
begin
  AddLog('[Disconnected] ' + AConnection.PeerIP);
end;

procedure TForm1.ServerMessage(Sender: TObject; AConnection: TTMSWebSocketConnection; const AMessage: string);
begin
  AddLog('[Message] from ' + AConnection.PeerIP + ': ' + AMessage);
  FServer.BroadcastMessageExceptSender(AMessage, AConnection);
end;
{$ELSE}
procedure TForm1.ServerConnect(AContext: TIdContext);
var
  c: TChatContext;
begin
  c := TChatContext(AContext);
  c.ID := TGUID.NewGuid.ToString;
  AddLog('[Connected] ' + c.Connection.Socket.Binding.PeerIP + ' - ID ' + c.ID);
end;

procedure TForm1.ServerDisconnect(AContext: TIdContext);
begin
  AddLog('[Disconnected] ID ' + TChatContext(AContext).ID);
end;

{ the thread of one connection: its queue out, a line in, the line into the queues of the others }
procedure TForm1.ServerExecute(AContext: TIdContext);
var
  c: TChatContext;
  msg: string;
  list: TIdContextList;
  I: Integer;
begin
  c := TChatContext(AContext);
  c.SendQueue;
  if c.Connection.IOHandler.InputBufferIsEmpty then
  begin
    c.Connection.IOHandler.CheckForDataOnSource(100);
    c.Connection.IOHandler.CheckForDisconnect;
    if c.Connection.IOHandler.InputBufferIsEmpty then
      Exit;
  end;
  msg := c.Connection.IOHandler.ReadLn;
  AddLog('[Message] from ' + c.ID + ': ' + msg);
  list := FServer.Contexts.LockList;
  try
    for I := 0 to list.Count - 1 do
      if list[I] <> AContext then
        TChatContext(list[I]).AddToQueue(msg);
  finally
    FServer.Contexts.UnlockList;
  end;
end;
{$ENDIF}

end.
