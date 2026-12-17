program Demo;

uses
  Vcl.Forms,
  UShowcaseData in '..\..\..\Shared Code\Business Logic\FNC Showcase\UShowcaseData.pas' {ShowcaseData: TDataModule},
  UDemoThemes in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoThemes.pas',
  UDemoFrame in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoFrame.pas' {DemoFrameForm},
  UDemo in '..\..\..\Shared Code\Form Unit\Master-detail\MasterDetailLink\UDemo.pas' {Form1};

{$R *.res}
{$R *.dres}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TShowcaseData, ShowcaseData);
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
