program Demo;

uses
  Vcl.Forms,
  UBL in '..\..\..\Shared Code\Business Logic\PDFLib BMI\UBL.pas',
  UDemo in '..\..\..\Shared Code\Form Unit\Graphics, HTML, PDF and printing\PDF BMI Calculator\UDemo.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
