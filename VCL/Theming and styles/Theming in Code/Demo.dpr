program Demo;

uses
  Vcl.Forms,
  UDemo in '..\..\..\Shared Code\Form Unit\Theming and styles\Theming in Code\UDemo.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
