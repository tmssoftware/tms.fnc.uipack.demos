program NonVisualDataExport;

uses
  VCL.Forms,
  WEBLib.Forms,
  UDemoThemes in '..\..\..\..\Shared Code\Business Logic\Demo Frame\UDemoThemes.pas',
  UDemoFrame in '..\..\..\..\Shared Code\Business Logic\Demo Frame\UDemoFrame.pas' {DemoFrameForm: TWebForm} {*.html},
  UDemo in '..\..\..\..\Shared Code\Form Unit\DataGrid\Export and print\Export without a Grid\UDemo.pas' {Form1: TWebForm} {*.html};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
