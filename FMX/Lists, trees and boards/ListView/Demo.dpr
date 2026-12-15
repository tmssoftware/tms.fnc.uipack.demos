program Demo;

uses
  System.StartUpCopy,
  FMX.Forms,
  UDemoLayout in '..\..\..\Shared Code\Business Logic\Demo Layout\UDemoLayout.pas',
  UDemo in '..\..\..\Shared Code\Form Unit\Lists, trees and boards\ListView\UDemo.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
