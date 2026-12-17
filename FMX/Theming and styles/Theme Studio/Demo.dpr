program Demo;

uses
  System.StartUpCopy,
  FMX.Forms,
  UDemoThemes in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoThemes.pas',
  UDemoFrame in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoFrame.pas' {DemoFrameForm},
  UDemo in '..\..\..\Shared Code\Form Unit\Theming and styles\Theme Studio\UDemo.pas' {Form1};

{$R *.res}
{ the platform styles the standard controls follow the theme with (Windows) }
{$IFDEF MSWINDOWS}
{$R *.dres}
{$ENDIF}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
