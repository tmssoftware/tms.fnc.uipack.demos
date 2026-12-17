program TMSWeb_FNCListbox;

uses
  WEBLib.Forms,
  UDemoThemes in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoThemes.pas',
  UDemoFrame in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoFrame.pas' {DemoFrameForm: TWebForm} {*.html},
  UDemo in '..\..\..\Shared Code\Form Unit\Lists, trees and boards\ListBox\UDemo.pas' {Form1: TWebForm} {*.html};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
