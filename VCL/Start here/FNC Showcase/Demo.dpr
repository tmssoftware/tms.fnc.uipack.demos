program Demo;

uses
  Vcl.Forms,
  UShowcaseData in '..\..\..\Shared Code\Business Logic\FNC Showcase\UShowcaseData.pas' {ShowcaseData: TDataModule},
  UShowcaseModel in '..\..\..\Shared Code\Business Logic\FNC Showcase\UShowcaseModel.pas',
  UDemoThemes in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoThemes.pas',
  UDemo in '..\..\..\Shared Code\Form Unit\Start here\FNC Showcase\UDemo.pas' {ShowcaseForm};

{$R *.res}
{$R *.dres}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TShowcaseData, ShowcaseData);
  Application.CreateForm(TShowcaseForm, ShowcaseForm);
  Application.Run;
end.
