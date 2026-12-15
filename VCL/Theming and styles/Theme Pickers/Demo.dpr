program Demo;

uses
  Vcl.Forms,
  UDemoLayout in '..\..\..\Shared Code\Business Logic\Demo Layout\UDemoLayout.pas',
  UThemeSamples in '..\..\..\Shared Code\Business Logic\Theme Samples\UThemeSamples.pas',
  UDemo in '..\..\..\Shared Code\Form Unit\Theming and styles\Theme Pickers\UDemo.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
