program Demo;

uses
  Vcl.Forms,
  UDemoThemes in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoThemes.pas',
  UDemoFrame in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoFrame.pas' {DemoFrameForm},
  UDemo in '..\..\..\Shared Code\Form Unit\Data binding and forms\XData Board\UDemo.pas' {Form1},
  UAppData in 'UAppData.pas' {AppData: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  { the data module first: it loads the services while the form is made, and the grid finds its columns }
  Application.CreateForm(TAppData, AppData);
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
