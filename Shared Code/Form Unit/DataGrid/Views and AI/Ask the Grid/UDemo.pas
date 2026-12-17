unit UDemo;

{ TMS FNC UI Pack - DataGrid Ask the Grid

  The AI companion (TTMSFNCAICompanion, Target = OrdersGrid) turns a request in words into the view of the grid: a
  filter, a sort, groups with totals, formats. Ask it in the box above the grid, with Ctrl+K in the grid, in the
  filter row or with the prompt button at the top right of the grid (Surfaces). A request is applied at once and
  Undo takes it back as one step, or it waits as a proposal to accept or discard (ApplyMode). A question is answered
  from the rows, not from what the model remembers. Until a model is chosen in AI settings, the demo model
  (UShowcaseModel) answers the four examples and sends nothing; the key of a cloud model is read at run time from the
  credential store or the environment variable <PROVIDER>_API_KEY (ProviderKey). The data is the order list of the
  FNC Showcase (UShowcaseData). FMX and VCL. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton,
  VCL.TMSFNCRadioButton, VCL.TMSFNCEdit, VCL.TMSFNCDataGrid, VCL.TMSFNCAIProviders, VCL.TMSFNCAIService,
  VCL.TMSFNCAICompanion,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton,
  FMX.TMSFNCRadioButton, FMX.TMSFNCEdit, FMX.TMSFNCDataGrid, FMX.TMSFNCAIProviders, FMX.TMSFNCAIService,
  FMX.TMSFNCAICompanion,
  {$ENDIF}
  UShowcaseData, UShowcaseModel, UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    TryCaption: TTMSFNCHTMLText;
    FilterExample: TTMSFNCButton;
    QuestionExample: TTMSFNCButton;
    GroupExample: TTMSFNCButton;
    ExplainExample: TTMSFNCButton;
    ApplyCaption: TTMSFNCHTMLText;
    ApplyRadio: TTMSFNCRadioButton;
    ProposeRadio: TTMSFNCRadioButton;
    ModelCaption: TTMSFNCHTMLText;
    ModelText: TTMSFNCHTMLText;
    SettingsButton: TTMSFNCButton;
    AskBar: TTMSFNCPanel;
    UndoButton: TTMSFNCButton;
    AskButton: TTMSFNCButton;
    AskEdit: TTMSFNCEdit;
    AnswerText: TTMSFNCHTMLText;
    ProposalBar: TTMSFNCPanel;
    AcceptButton: TTMSFNCButton;
    SkipButton: TTMSFNCButton;
    OrdersGrid: TTMSFNCDataGrid;
    AIService: TTMSFNCAIService;
    OrdersCompanion: TTMSFNCAICompanion;
    procedure FormCreate(Sender: TObject);
    procedure ExampleClick(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure SettingsClick(Sender: TObject);
    procedure AskClick(Sender: TObject);
    procedure UndoClick(Sender: TObject);
    procedure AcceptClick(Sender: TObject);
    procedure SkipClick(Sender: TObject);
    procedure CompanionStatusChanged(Sender: TObject);
    procedure AIServiceGetAPIKey(Sender: TObject; AProfile: TTMSFNCAIProfile; var AKey: string);
  private
    FDemoModel: ITMSFNCAITransport;
    procedure ShowModel;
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
  AnswerFilter = 'filter';
  AnswerQuestion = 'question';
  AnswerGroup = 'group';
  AnswerExplain = 'explain';
  AnswerOther = 'other';

procedure TForm1.FormCreate(Sender: TObject);
var
  model: TShowcaseModel;
  d: TShowcaseData;
begin
  d := ShowcaseData;
  OrdersCompanion.Today := d.AsOf;
  model := TShowcaseModel.Create(d.ModelAnswer(AnswerOther),
    function: string
    begin
      Result := OrdersCompanion.LastRequest;
    end);
  model.Add(FilterExample.Text, d.ModelAnswer(AnswerFilter));
  model.Add(QuestionExample.Text, d.ModelAnswer(AnswerQuestion));
  model.Add(GroupExample.Text, d.ModelAnswer(AnswerGroup));
  model.Add(ExplainExample.Text, d.ModelAnswer(AnswerExplain));
  FDemoModel := model;
  UseDemoModel(AIService, FDemoModel);
end;

procedure TForm1.ShowModel;
begin
  if AsksDemoModel(AIService, FDemoModel) then
    ModelText.Text := 'Demo model: scripted answers, nothing leaves this computer.'
  else
    ModelText.Text := 'Model: ' + TTMSFNCUtils.EscapeHTML(AIService.Profiles[0].Settings.DisplayName);
end;

procedure TForm1.ExampleClick(Sender: TObject);
begin
  AskEdit.Text := (Sender as TTMSFNCButton).Text;
  OrdersCompanion.Execute(AskEdit.Text);
end;

procedure TForm1.AskClick(Sender: TObject);
begin
  OrdersCompanion.Execute(AskEdit.Text);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  if ProposeRadio.Checked then
    OrdersCompanion.ApplyMode := acamPropose
  else
    OrdersCompanion.ApplyMode := acamApply;
end;

procedure TForm1.SettingsClick(Sender: TObject);
begin
  ChooseModel(AIService, FDemoModel);
  ShowModel;
  ShowLastAction(ModelText.Text);
end;

procedure TForm1.UndoClick(Sender: TObject);
begin
  OrdersCompanion.Undo;
end;

procedure TForm1.AcceptClick(Sender: TObject);
begin
  OrdersCompanion.AcceptProposal;
end;

procedure TForm1.SkipClick(Sender: TObject);
begin
  OrdersCompanion.SkipProposal;
end;

procedure TForm1.CompanionStatusChanged(Sender: TObject);
begin
  AnswerText.Text := TTMSFNCUtils.EscapeHTML(OrdersCompanion.StatusText);
  ProposalBar.Visible := OrdersCompanion.Status = acsProposed;
  UndoButton.Enabled := OrdersCompanion.CanUndo;
  if OrdersCompanion.LastRequest <> '' then
    ShowLastAction(OrdersCompanion.LastRequest);
end;

procedure TForm1.AIServiceGetAPIKey(Sender: TObject; AProfile: TTMSFNCAIProfile; var AKey: string);
begin
  if AKey = '' then
    AKey := ProviderKey(AProfile.Provider);
end;

end.
