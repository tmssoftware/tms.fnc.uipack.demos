program Demo;

uses
  Vcl.Forms,
  UDemoThemes in '..\..\..\..\Shared Code\Business Logic\Demo Frame\UDemoThemes.pas',
  UDemoFrame in '..\..\..\..\Shared Code\Business Logic\Demo Frame\UDemoFrame.pas' {DemoFrameForm},
  UDemoData in '..\..\..\..\Shared Code\Business Logic\Demo Data\UDemoData.pas',
  UDemo in '..\..\..\..\Shared Code\Form Unit\DataGrid\Editing and import\Database Editing\UDemo.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
