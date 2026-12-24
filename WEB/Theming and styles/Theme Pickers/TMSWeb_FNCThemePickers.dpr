program TMSWeb_FNCThemePickers;

uses
  WEBLib.Forms,
  UDemoThemes in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoThemes.pas',
  UDemoFrame in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoFrame.pas' {DemoFrameForm: TWebForm} {*.html},
  UThemeSamples in '..\..\..\Shared Code\Business Logic\Theme Samples\UThemeSamples.pas',
  UDemo in '..\..\..\Shared Code\Form Unit\Theming and styles\Theme Pickers\UDemo.pas' {Form1: TWebForm} {*.html};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
