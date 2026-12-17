program Demo;



uses
  System.StartUpCopy,
  FMX.Forms,
  UDemoThemes in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoThemes.pas',
  UDemoFrame in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoFrame.pas' {DemoFrameForm},
  UDemo in '..\..\..\Shared Code\Form Unit\Graphics, HTML, PDF and printing\SVG Images\UDemo.pas' {Form1: TWebForm},
  UBL in '..\..\..\Shared Code\Business Logic\SVG\UBL.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
