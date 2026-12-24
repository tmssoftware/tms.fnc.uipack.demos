unit UDemo;

{ TMS FNC UI Pack - Toast

  Stackly project board. Six tasks in two status columns. Completing a task fires a success
  toast; assigning one fires an info toast; a task with a past due date fires a warning on
  load. All five toast kinds appear when the "Send all kinds" button sends a sampler. The toast host is
  the content area; the corner can be changed with the corner radio buttons in the settings. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText,
  VCL.TMSFNCButton, VCL.TMSFNCRadioButton, VCL.TMSFNCCardPanel, VCL.TMSFNCStackPanel, VCL.TMSFNCToast,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Forms, FMX.Controls,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText,
  FMX.TMSFNCButton, FMX.TMSFNCRadioButton, FMX.TMSFNCCardPanel, FMX.TMSFNCStackPanel, FMX.TMSFNCToast,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCPanel,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCCardPanel,
  WEBLib.TMSFNCStackPanel, WEBLib.TMSFNCToast,
  {$ENDIF}
  UDemoFrame;

type
  TTask = record
    Name: string;
    Owner: string;
    Due: string;
    Done: Boolean;
    Overdue: Boolean;
  end;

  TForm1 = class(TDemoFrameForm)
    SamplerCaption: TTMSFNCHTMLText;
    SamplerButton: TTMSFNCButton;
    CornerCaption: TTMSFNCHTMLText;
    CornerRadio0: TTMSFNCRadioButton;
    CornerRadio1: TTMSFNCRadioButton;
    CornerRadio2: TTMSFNCRadioButton;
    CornerRadio3: TTMSFNCRadioButton;
    ToastNote: TTMSFNCHTMLText;
    TodoColumn: TTMSFNCPanel;
    TodoColumnTitle: TTMSFNCHTMLText;
    TaskCard0: TTMSFNCCardPanel;
    TaskButtons0: TTMSFNCStackPanel;
    DoneButton0: TTMSFNCButton;
    AssignButton0: TTMSFNCButton;
    TaskCard1: TTMSFNCCardPanel;
    TaskButtons1: TTMSFNCStackPanel;
    DoneButton1: TTMSFNCButton;
    AssignButton1: TTMSFNCButton;
    TaskCard2: TTMSFNCCardPanel;
    TaskButtons2: TTMSFNCStackPanel;
    DoneButton2: TTMSFNCButton;
    AssignButton2: TTMSFNCButton;
    TaskCard5: TTMSFNCCardPanel;
    TaskButtons5: TTMSFNCStackPanel;
    DoneButton5: TTMSFNCButton;
    AssignButton5: TTMSFNCButton;
    DoneColumn: TTMSFNCPanel;
    DoneColumnTitle: TTMSFNCHTMLText;
    TaskCard3: TTMSFNCCardPanel;
    TaskCard4: TTMSFNCCardPanel;
    TaskToast: TTMSFNCToast;
    procedure DoneClick(Sender: TObject);
    procedure AssignClick(Sender: TObject);
    procedure SamplerClick(Sender: TObject);
    procedure CornerChange(Sender: TObject);
    procedure ToastActionClick(Sender: TObject; AItem: TTMSFNCToastItem);
  protected
    procedure DoShow; override;
  private
    FCards: array[0..5] of TTMSFNCCardPanel;
    FCornerRadios: array[0..3] of TTMSFNCRadioButton;
    procedure CollectControls;
  end;

var
  Form1: TForm1;

implementation

{$IFDEF FMX}
{$R *.fmx}
{$ENDIF}
{$IFDEF VCL}
{$R *.dfm}
{$ENDIF}
{$IFDEF WEBLIB}
{$R *.dfm}
{$ENDIF}

const
  Tasks: array[0..5] of TTask = (
    (Name: 'Redesign landing page'; Owner: 'Olivia'; Due: 'Nov 15'; Done: False; Overdue: False),
    (Name: 'Write API documentation'; Owner: 'Noah'; Due: 'Nov 10'; Done: False; Overdue: True),
    (Name: 'Set up CI pipeline'; Owner: 'Lucas'; Due: 'Nov 20'; Done: False; Overdue: False),
    (Name: 'User research interviews'; Owner: 'Emma'; Due: 'Nov 12'; Done: True; Overdue: False),
    (Name: 'Fix login timeout bug'; Owner: 'Liam'; Due: 'Nov 8'; Done: True; Overdue: False),
    (Name: 'Q4 roadmap review'; Owner: 'Ava'; Due: 'Nov 25'; Done: False; Overdue: False)
  );

  PositionNames: array[0..3] of string = ('Top left', 'Top right', 'Bottom left', 'Bottom right');
  PositionValues: array[0..3] of TTMSFNCToastPosition = (tpsTopLeft, tpsTopRight, tpsBottomLeft, tpsBottomRight);


{ the task cards and the corner radio buttons of the form file, by index }
procedure TForm1.CollectControls;
begin
  FCards[0] := TaskCard0;
  FCards[1] := TaskCard1;
  FCards[2] := TaskCard2;
  FCards[3] := TaskCard3;
  FCards[4] := TaskCard4;
  FCards[5] := TaskCard5;
  FCornerRadios[0] := CornerRadio0;
  FCornerRadios[1] := CornerRadio1;
  FCornerRadios[2] := CornerRadio2;
  FCornerRadios[3] := CornerRadio3;
end;

procedure TForm1.DoShow;
var
  I: Integer;
begin
  inherited;
  CollectControls;
  for I := 0 to 5 do
  begin
    FCards[I].Header.Text := Tasks[I].Name;
    FCards[I].Header.Description := Tasks[I].Owner + '  ·  Due ' + Tasks[I].Due;
    if Tasks[I].Overdue then
    begin
      FCards[I].Appearance.AccentPosition := capLeft;
      FCards[I].Appearance.AccentColor := gcOrange;
    end;
  end;
  { warn about overdue tasks on load }
  for I := 0 to 5 do
    if Tasks[I].Overdue and not Tasks[I].Done then
      TaskToast.Show(Tasks[I].Name, 'Due ' + Tasks[I].Due + ' - past due', tskWarning, 6000);
end;

procedure TForm1.DoneClick(Sender: TObject);
var
  idx: Integer;
begin
  idx := (Sender as TTMSFNCButton).Tag;
  (Sender as TTMSFNCButton).Enabled := False;
  TaskToast.Show(Tasks[idx].Name, 'Task completed by ' + Tasks[idx].Owner, tskSuccess);
  ShowLastAction('Completed: ' + Tasks[idx].Name);
end;

procedure TForm1.AssignClick(Sender: TObject);
const
  Owners: array[0..3] of string = ('Olivia', 'Noah', 'Ava', 'Mateo');
var
  idx: Integer;
begin
  idx := (Sender as TTMSFNCButton).Tag;
  TaskToast.Show(Tasks[idx].Name, 'Reassigned to ' + Owners[(idx + 1) mod 4], tskInfo);
  ShowLastAction('Assigned: ' + Tasks[idx].Name + ' to ' + Owners[(idx + 1) mod 4]);
end;

procedure TForm1.SamplerClick(Sender: TObject);
begin
  TaskToast.Show('Information', 'The build started on the CI server.', tskInfo, 4000);
  TaskToast.Show('Success', 'All 42 tests passed.', tskSuccess, 4000);
  TaskToast.Show('Warning', 'Disk space below 10 %.', tskWarning, 4000);
  TaskToast.Show('Error', 'Deploy failed: permission denied.', tskError, 4000);
  TaskToast.ShowAction('Update ready', 'Version 2.4.1 is available.', 'Install now', tskNone, 8000);
  ShowLastAction('Sent all five kinds');
end;

procedure TForm1.CornerChange(Sender: TObject);
var
  I: Integer;
begin
  for I := 0 to 3 do
    if (FCornerRadios[I] <> nil) and FCornerRadios[I].Checked then
    begin
      TaskToast.Position := PositionValues[I];
      ShowLastAction('Corner: ' + PositionNames[I]);
    end;
end;

procedure TForm1.ToastActionClick(Sender: TObject; AItem: TTMSFNCToastItem);
begin
  TaskToast.Show('Installing', 'Update 2.4.1 is being installed...', tskInfo, 3000);
  ShowLastAction('Installing update 2.4.1');
end;

end.
