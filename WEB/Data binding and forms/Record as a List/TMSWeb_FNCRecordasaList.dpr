program TMSWeb_FNCRecordasaList;

uses
  WEBLib.Forms,
  UDemoThemes in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoThemes.pas',
  UDemoData in '..\..\..\Shared Code\Business Logic\Demo Data\UDemoData.pas',
  UDemoFrame in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoFrame.pas' {DemoFrameForm: TWebForm} {*.html},
  UDemo in '..\..\..\Shared Code\Form Unit\Data binding and forms\Record as a List\UDemo.pas' {Form1: TWebForm} {*.html};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
