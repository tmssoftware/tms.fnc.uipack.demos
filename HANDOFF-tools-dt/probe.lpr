program probe;

{$mode delphi}{$H+}

uses
  Interfaces, Forms, UDemoFrame;

var
  f: TDemoFrameForm;

begin
  Application.Initialize;
  Application.CreateForm(TDemoFrameForm, f);
  Application.Run;
end.
