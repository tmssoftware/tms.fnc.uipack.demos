unit UDemo;

{ TMS FNC UI Pack - Chat Client

  A chat client for the Chat Server demo: host, port and a name, then Connect. A message typed in the chat is sent
  to the server as JSON (name, message); the server passes it on to the other clients, which show it on the left
  with the name of the sender. FMX and VCL talk to the Indy TCP server of the Chat Server demo (one line per message,
  read by a timer), WEB to the WebSocket server of the WEB Chat Server. Until the client is connected the input of
  the chat is off. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.JSON, Vcl.Controls, Vcl.Forms, Vcl.ExtCtrls, IdTCPClient,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCEdit, VCL.TMSFNCButton,
  VCL.TMSFNCCustomControl, VCL.TMSFNCTableView, VCL.TMSFNCChat,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.JSON, FMX.Types, FMX.Controls, FMX.Forms, IdTCPClient,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCEdit, FMX.TMSFNCButton,
  FMX.TMSFNCCustomControl, FMX.TMSFNCTableView, FMX.TMSFNCChat,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, JS, WEBLib.Controls, WEBLib.Forms, WEBLib.JSON, WEBLib.WebSocketClient,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCEdit,
  WEBLib.TMSFNCButton, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCTableView, WEBLib.TMSFNCChat,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ServerCaption: TTMSFNCHTMLText;
    HostLabel: TTMSFNCHTMLText;
    HostEdit: TTMSFNCEdit;
    PortLabel: TTMSFNCHTMLText;
    PortEdit: TTMSFNCEdit;
    NameLabel: TTMSFNCHTMLText;
    NameEdit: TTMSFNCEdit;
    ConnectButton: TTMSFNCButton;
    ServerNote: TTMSFNCHTMLText;
    Chat: TTMSFNCChat;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ConnectButtonClick(Sender: TObject);
    procedure ChatAfterSendMessage(Sender: TObject; var AItem: TTMSFNCChatItem);
  private
    {$IFDEF WEBLIB}
    FSocket: TWebSocketClient;
    procedure SocketDataReceived(Sender: TObject; Origin: string; SocketData: TJSObjectRecord);
    {$ELSE}
    FClient: TIdTCPClient;
    FPoll: TTimer;
    procedure PollTimer(Sender: TObject);
    {$ENDIF}
    procedure Connected(Sender: TObject);
    procedure Disconnected(Sender: TObject);
    procedure SetConnected(AValue: Boolean);
    procedure ShowReceived(const AJSON: string);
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

procedure TForm1.FormCreate(Sender: TObject);
begin
  {$IFDEF WEBLIB}
  FSocket := TWebSocketClient.Create(Self);
  FSocket.OnConnect := Connected;
  FSocket.OnDisconnect := Disconnected;
  FSocket.OnDataReceived := SocketDataReceived;
  {$ELSE}
  FClient := TIdTCPClient.Create(Self);
  FClient.OnConnected := Connected;
  FClient.OnDisconnected := Disconnected;
  FPoll := TTimer.Create(Self);
  FPoll.Enabled := False;
  FPoll.Interval := 100;
  FPoll.OnTimer := PollTimer;
  {$ENDIF}
  Chat.Clear;
  { 8.0: an avatar with the initials of the sender before every message }
  Chat.ShowAvatars := True;
  SetConnected(False);
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  FPoll.Enabled := False;
  FClient.OnDisconnected := nil;
  FClient.Disconnect;
  {$ENDIF}
end;

{ the server settings while not connected, the chat input while connected }
procedure TForm1.SetConnected(AValue: Boolean);
begin
  {$IFNDEF WEBLIB}
  FPoll.Enabled := AValue;
  {$ENDIF}
  HostEdit.Enabled := not AValue;
  PortEdit.Enabled := not AValue;
  NameEdit.Enabled := not AValue;
  ConnectButton.Enabled := not AValue;
  if AValue then
    Chat.EnableInputControls
  else
    Chat.DisableInputControls;
end;

procedure TForm1.ConnectButtonClick(Sender: TObject);
begin
  if Trim(NameEdit.Text) = '' then
  begin
    ShowLastAction('Type your name first');
    Exit;
  end;
  ShowLastAction('Connecting to ' + HostEdit.Text + ':' + PortEdit.Text);
  {$IFDEF WEBLIB}
  FSocket.HostName := HostEdit.Text;
  FSocket.Port := StrToInt(PortEdit.Text);
  FSocket.Connect;
  {$ELSE}
  FClient.Host := HostEdit.Text;
  FClient.Port := StrToInt(PortEdit.Text);
  try
    FClient.Connect;
  except
    on E: Exception do
      ShowLastAction('No server at ' + HostEdit.Text + ':' + PortEdit.Text + ' (' + E.Message + ')');
  end;
  {$ENDIF}
end;

procedure TForm1.Connected(Sender: TObject);
begin
  SetConnected(True);
  ShowLastAction('Connected as ' + NameEdit.Text);
end;

procedure TForm1.Disconnected(Sender: TObject);
begin
  SetConnected(False);
  ShowLastAction('Disconnected');
end;

{ a message of another client: a JSON object with name and message }
procedure TForm1.ShowReceived(const AJSON: string);
var
  j: TJSONValue;
  user, text: string;
begin
  j := TTMSFNCUtils.ParseJSON(AJSON);
  if not Assigned(j) then
    Exit;
  try
    user := j['name'].AsString;
    text := j['message'].AsString;
  finally
    j.Free;
  end;
  Chat.AddMessage(text, user, cmlLeft, False);
end;

{$IFDEF WEBLIB}
procedure TForm1.SocketDataReceived(Sender: TObject; Origin: string; SocketData: TJSObjectRecord);
begin
  ShowReceived(SocketData.jsobject.toString);
end;
{$ELSE}
procedure TForm1.PollTimer(Sender: TObject);
begin
  try
    if FClient.IOHandler.InputBufferIsEmpty then
    begin
      FClient.IOHandler.CheckForDataOnSource(10);
      FClient.IOHandler.CheckForDisconnect;
      if FClient.IOHandler.InputBufferIsEmpty then
        Exit;
    end;
    ShowReceived(FClient.IOHandler.ReadLn);
  except
    FClient.Disconnect;
  end;
end;
{$ENDIF}

{ my own message: on the right, then to the server }
procedure TForm1.ChatAfterSendMessage(Sender: TObject; var AItem: TTMSFNCChatItem);
var
  j: TJSONObject;
begin
  AItem.Fill.Color := gcDodgerblue;
  AItem.TitleColor := gcWhite;
  AItem.TextColor := gcWhite;
  AItem.Title := 'Me';
  j := TJSONObject.Create;
  try
    j.AddPair('name', NameEdit.Text);
    j.AddPair('message', AItem.Text);
    {$IFDEF WEBLIB}
    FSocket.Send(j.ToJSON);
    {$ELSE}
    FClient.IOHandler.WriteLn(j.ToJSON);
    {$ENDIF}
  finally
    j.Free;
  end;
end;

end.
