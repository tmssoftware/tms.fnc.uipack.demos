program Demo;

uses
  Vcl.Forms,
  UShowcaseData in '..\..\..\..\Shared Code\Business Logic\FNC Showcase\UShowcaseData.pas' {ShowcaseData: TDataModule},
  UShowcaseModel in '..\..\..\..\Shared Code\Business Logic\FNC Showcase\UShowcaseModel.pas',
  UDemoThemes in '..\..\..\..\Shared Code\Business Logic\Demo Frame\UDemoThemes.pas',
  UDemoFrame in '..\..\..\..\Shared Code\Business Logic\Demo Frame\UDemoFrame.pas' {DemoFrameForm},
  UDemo in '..\..\..\..\Shared Code\Form Unit\DataGrid\Views and AI\Ask the Grid\UDemo.pas' {Form1};

{$R *.res}
{$R *.dres}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TShowcaseData, ShowcaseData);
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
