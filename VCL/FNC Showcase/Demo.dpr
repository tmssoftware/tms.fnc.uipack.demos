program Demo;

uses
  Vcl.Forms,
  UShowcaseData in '..\..\Shared Code\Business Logic\FNC Showcase\UShowcaseData.pas' {ShowcaseData: TDataModule},
  UDemo in '..\..\Shared Code\Form Unit\FNC Showcase\UDemo.pas' {ShowcaseForm};

{$R *.res}
{$R *.dres}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TShowcaseData, ShowcaseData);
  Application.CreateForm(TShowcaseForm, ShowcaseForm);
  Application.Run;
end.
