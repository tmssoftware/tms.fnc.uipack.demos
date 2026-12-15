program Demo;

uses
  Vcl.Forms,
  UBL in '..\..\..\Shared Code\Business Logic\SVG\UBL.pas',
  UDemo in '..\..\..\Shared Code\Form Unit\Graphics, HTML, PDF and printing\SVG Images\UDemo.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
