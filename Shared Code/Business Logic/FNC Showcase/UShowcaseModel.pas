unit UShowcaseModel;

{ TMS FNC UI Pack - FNC Showcase

  The demo model of the Ask the grid page: what carries the requests of the AI service while no model is chosen. It
  answers a request it has an answer for as a model would, and every other request with one sentence. No request
  leaves the computer. The prompt of the service is not read: the owner says which request was asked. }

interface

uses
  System.SysUtils, System.JSON,
  {$IFDEF FMX}FMX.TMSFNCAIProviders{$ELSE}VCL.TMSFNCAIProviders{$ENDIF};

type
  TShowcaseModel = class(TInterfacedObject, ITMSFNCAITransport)
  private
    FRequests: TArray<string>;
    FAnswers: TArray<string>;
    FOtherAnswer: string;
    FAsked: TFunc<string>;
    function AnswerTo(const ARequest: string): string;
  public
    // AAsked gives the request in words that is being sent
    constructor Create(const AOtherAnswer: string; const AAsked: TFunc<string>);
    // an answer is the JSON a model writes: the steps for the AI companion and a sentence
    procedure Add(const ARequest, AAnswer: string);
    function Send(const ARequest: TTMSFNCAITransportRequest; const AChunk: TTMSFNCAITransportChunkCallback;
      const ADone: TTMSFNCAITransportDoneCallback): ITMSFNCAICancelToken;
  end;

implementation

const
  // the answer of a chat completions endpoint as a stream: the text, then the end
  StreamFormat = 'data: {"model":%0:s,"choices":[{"index":0,"delta":{"content":%1:s}}]}'#10#10 +
    'data: {"model":%0:s,"choices":[{"index":0,"delta":{},"finish_reason":"stop"}]}'#10#10 +
    'data: [DONE]'#10#10;
  StreamType = 'Content-Type: text/event-stream';

function Quoted(const AText: string): string;
var
  s: TJSONString;
begin
  s := TJSONString.Create(AText);
  try
    Result := s.ToJSON;
  finally
    s.Free;
  end;
end;

constructor TShowcaseModel.Create(const AOtherAnswer: string; const AAsked: TFunc<string>);
begin
  inherited Create;
  FOtherAnswer := AOtherAnswer;
  FAsked := AAsked;
end;

procedure TShowcaseModel.Add(const ARequest, AAnswer: string);
begin
  FRequests := FRequests + [ARequest];
  FAnswers := FAnswers + [AAnswer];
end;

function TShowcaseModel.AnswerTo(const ARequest: string): string;
var
  I: Integer;
begin
  Result := FOtherAnswer;
  for I := 0 to High(FRequests) do
    if SameText(FRequests[I], Trim(ARequest)) then
      Exit(FAnswers[I]);
end;

function TShowcaseModel.Send(const ARequest: TTMSFNCAITransportRequest; const AChunk: TTMSFNCAITransportChunkCallback;
  const ADone: TTMSFNCAITransportDoneCallback): ITMSFNCAICancelToken;
var
  r: TTMSFNCAITransportResponse;
begin
  Result := TTMSFNCAICancelToken.Create;
  r := Default(TTMSFNCAITransportResponse);
  r.Status := 200;
  r.Headers := [StreamType];
  r.Body := TEncoding.UTF8.GetBytes(Format(StreamFormat, [Quoted(ARequest.Model), Quoted(AnswerTo(FAsked()))]));
  if Assigned(AChunk) then
    AChunk(r.Status, r.Body);
  if Assigned(ADone) and not Result.IsCancelled then
    ADone(r);
end;

end.
