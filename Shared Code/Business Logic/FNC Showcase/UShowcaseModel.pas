unit UShowcaseModel;

{ TMS FNC UI Pack - FNC Showcase

  The demo model of the Ask the grid page and of the AI demos: what carries the requests of the AI service while no
  model is chosen. It answers a request it has an answer for as a model would, and every other request with one
  sentence. No request leaves the computer. The prompt of the service is not read: the owner says which request was
  asked. UseDemoModel puts it behind a service, ChooseModel lets the user pick a model of their own in the AI
  settings dialog, and ProviderKey reads the key of a cloud model at run time. }

interface

uses
  System.SysUtils, System.JSON, TMS.TMSFNCDataSettings,
  {$IFDEF FMX}FMX.TMSFNCAIProviders, FMX.TMSFNCAIService, FMX.TMSFNCAIParts{$ENDIF}
  {$IFDEF VCL}VCL.TMSFNCAIProviders, VCL.TMSFNCAIService, VCL.TMSFNCAIParts{$ENDIF};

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

// the first profile of the service asks the demo model: a model on this computer that needs no key
procedure UseDemoModel(AService: TTMSFNCAIService; const AModel: ITMSFNCAITransport);
// True while the demo model answers the service
function AsksDemoModel(AService: TTMSFNCAIService; const AModel: ITMSFNCAITransport): Boolean;
// the AI settings dialog for the first profile: it starts without a model while the demo model answers, and the demo
// model stays until the user chooses one
procedure ChooseModel(AService: TTMSFNCAIService; const AModel: ITMSFNCAITransport);
// the key of a cloud provider: the session value, the credential store entry or the environment variable
// <PROVIDER>_API_KEY (the provider key of TTMSFNCAISettings in capitals); '' for a model on this computer
function ProviderKey(AProvider: TTMSFNCAIProvider): string;

implementation

const
  // the answer of a chat completions endpoint as a stream: the text, then the end
  StreamFormat = 'data: {"model":%0:s,"choices":[{"index":0,"delta":{"content":%1:s}}]}'#10#10 +
    'data: {"model":%0:s,"choices":[{"index":0,"delta":{},"finish_reason":"stop"}]}'#10#10 +
    'data: [DONE]'#10#10;
  StreamType = 'Content-Type: text/event-stream';
  // the address and name the demo model has in the settings; nothing is sent to it
  DemoModelURL = 'http://localhost';
  DemoModelName = 'demo';
  KeySuffix = '_API_KEY';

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

procedure UseDemoModel(AService: TTMSFNCAIService; const AModel: ITMSFNCAITransport);
var
  s: TTMSFNCAISettings;
begin
  s := AService.Profiles[0].Settings;
  s.Provider := aipCustom;
  s.BaseURL := DemoModelURL;
  s.Model := DemoModelName;
  AService.Transport := AModel;
end;

function AsksDemoModel(AService: TTMSFNCAIService; const AModel: ITMSFNCAITransport): Boolean;
begin
  Result := AService.Transport = AModel;
end;

procedure ChooseModel(AService: TTMSFNCAIService; const AModel: ITMSFNCAITransport);
var
  s: TTMSFNCAISettings;
begin
  s := AService.Profiles[0].Settings;
  if AsksDemoModel(AService, AModel) then
  begin
    s.Provider := aipNone;
    s.BaseURL := '';
    s.Model := '';
  end;

  try
    TTMSFNCAISettingsDialog.Edit(s);
  finally
    if s.Provider = aipNone then
      UseDemoModel(AService, AModel)
    else
      AService.Transport := nil;
  end;
end;

function ProviderKey(AProvider: TTMSFNCAIProvider): string;
begin
  Result := '';
  if AProvider in [aipOpenAI..aipMistral] then
    Result := TTMSFNCDataSettings.Shared.Secret(UpperCase(TTMSFNCAISettings.ProviderKey(AProvider)) + KeySuffix, False);
end;

end.
