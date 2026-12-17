program BiolifeClientDataSetFilteringSorting;

uses
  VCL.Forms, 
  UDemoThemes in '..\..\..\..\Shared Code\Business Logic\Demo Frame\UDemoThemes.pas',
  UDemoFrame in '..\..\..\..\Shared Code\Business Logic\Demo Frame\UDemoFrame.pas' {DemoFrameForm},
  UDemo in '..\..\..\..\Shared Code\Form Unit\DataGrid\Databases\ClientDataSet Filtering and Sorting\UDemo.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
