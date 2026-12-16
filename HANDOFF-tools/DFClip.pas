unit DFClip;

{ Scratch probe of lane DF (never part of a demo): the states of a demo frame form for the clip check.
  DFCLIP_OUT = folder. With UProbeDpi (PROBE_PPI, PROBE_DRAWN) it writes per state <state>.json (geometry and drawn
  texts, tools/clip_check.py) and <state>.png: light, dark, light with the About pane, light with the theme pop-up
  (its pop-up form too), dark with the About pane. Then the application ends. }

interface

implementation

uses
  Winapi.Windows, System.SysUtils, System.Classes, System.IOUtils, UProbeDpi,
  {$IFDEF THEMING_FMX}
  FMX.Forms, FMX.Graphics, FMX.Types, FMX.TMSFNCTheme,
  {$ELSE}
  Vcl.Forms, Vcl.Graphics, Vcl.Imaging.pngimage, VCL.TMSFNCTheme,
  {$ENDIF}
  UDemoFrame;

type
  TDFClip = class
    FTicks: Integer;
    FDone: Boolean;
    procedure Tick;
    procedure Settle;
    procedure Shot(AForm: TDemoFrameForm; const AName: string);
    procedure Run(AForm: TDemoFrameForm);
  end;

var
  Probe: TDFClip;

procedure TDFClip.Settle;
var
  I: Integer;
begin
  for I := 1 to 20 do
  begin
    Application.ProcessMessages;
    Sleep(25);
  end;
end;

procedure TDFClip.Shot(AForm: TDemoFrameForm; const AName: string);
var
  dir: string;
  {$IFDEF THEMING_FMX}
  b: FMX.Graphics.TBitmap;
  {$ELSE}
  b: Vcl.Graphics.TBitmap;
  png: TPngImage;
  {$ENDIF}
begin
  dir := GetEnvironmentVariable('DFCLIP_OUT');
  Settle;
  ProbeDpiApply(AForm, TPath.Combine(dir, AName + '.json'));
  {$IFDEF THEMING_FMX}
  b := FMX.Graphics.TBitmap.Create(Round(AForm.ClientWidth), Round(AForm.ClientHeight));
  try
    AForm.PaintTo(b.Canvas);
    b.SaveToFile(TPath.Combine(dir, AName + '.png'));
  finally
    b.Free;
  end;
  {$ELSE}
  b := AForm.GetFormImage;
  png := TPngImage.Create;
  try
    png.Assign(b);
    png.SaveToFile(TPath.Combine(dir, AName + '.png'));
  finally
    png.Free;
    b.Free;
  end;
  {$ENDIF}
end;

procedure TDFClip.Run(AForm: TDemoFrameForm);
begin
  AForm.ThemeManager.FollowSystem := False;
  AForm.ThemeManager.Theme := 'Fluent Light';
  Shot(AForm, 'light');
  AForm.AboutButtonClick(nil);
  Shot(AForm, 'light-about');
  AForm.AboutCloseButtonClick(nil);
  {$IFNDEF CORE_FRAME}
  AForm.ThemeFamilyButtonClick(nil);
  Settle;
  if Assigned(AForm.ThemePopup.PopupForm) then
    ProbeDpiApply(AForm.ThemePopup.PopupForm, TPath.Combine(GetEnvironmentVariable('DFCLIP_OUT'), 'light-popup-form.json'));
  Shot(AForm, 'light-popup');
  AForm.ThemePopup.IsOpen := False;
  {$ENDIF}
  AForm.ThemeManager.Theme := 'Fluent Dark';
  Shot(AForm, 'dark');
  AForm.AboutButtonClick(nil);
  Shot(AForm, 'dark-about');
end;

var
  TimerId: UINT_PTR;

procedure TimerProc(AWnd: HWND; AMsg: UINT; AId: UINT_PTR; ATime: DWORD); stdcall;
begin
  Probe.Tick;
end;

procedure TDFClip.Tick;
begin
  if FDone or not Assigned(Application.MainForm) or not Application.MainForm.Visible then
    Exit;
  FDone := True;
  KillTimer(0, TimerId);
  try
    Run(Application.MainForm as TDemoFrameForm);
  except
    on E: Exception do
      TFile.WriteAllText(TPath.Combine(GetEnvironmentVariable('DFCLIP_OUT'), 'error.txt'), E.ClassName + ': ' + E.Message);
  end;
  Application.Terminate;
end;

initialization
  if GetEnvironmentVariable('DFCLIP_OUT') <> '' then
  begin
    ProbeDpiInit;
    Probe := TDFClip.Create;
    TimerId := SetTimer(0, 0, 2000, @TimerProc);
  end;

end.
