program TMSWeb_FNCOrdersDataForm;

uses
  WEBLib.Forms,
  UDemoThemes in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoThemes.pas',
  UDemoFrame in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoFrame.pas' {DemoFrameForm: TWebForm} {*.html},
  UDemoData in '..\..\..\Shared Code\Business Logic\Demo Data\UDemoData.pas',
  UDemo in '..\..\..\Shared Code\Form Unit\Data binding and forms\Orders Data Form\UDemo.pas' {Form1: TWebForm} {*.html};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
