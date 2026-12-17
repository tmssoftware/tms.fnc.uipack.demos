unit UDemo;

{ TMS FNC UI Pack - Avatar

  Artisan Labs people directory. Nine team members across Design, Engineering and Product;
  click any card to see the full profile in the detail pane. The group avatar in the toolbar
  always shows the whole team. Status dots update live when the user picks a new presence. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText,
  VCL.TMSFNCRadioButton, VCL.TMSFNCCardPanel, VCL.TMSFNCStackPanel, VCL.TMSFNCAvatar,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Forms, FMX.Controls,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText,
  FMX.TMSFNCRadioButton, FMX.TMSFNCCardPanel, FMX.TMSFNCStackPanel, FMX.TMSFNCAvatar,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCPanel,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCCardPanel, WEBLib.TMSFNCStackPanel,
  WEBLib.TMSFNCAvatar,
  {$ENDIF}
  UDemoFrame;

type
  TPerson = record
    Name: string;
    Title: string;
    Dept: string;
    Email: string;
    Status: TTMSFNCAvatarStatus;
  end;

  TForm1 = class(TDemoFrameForm)
    PresenceCaption: TTMSFNCHTMLText;
    StatusRadio0: TTMSFNCRadioButton;
    StatusRadio1: TTMSFNCRadioButton;
    StatusRadio2: TTMSFNCRadioButton;
    StatusRadio3: TTMSFNCRadioButton;
    StatusRadio4: TTMSFNCRadioButton;
    PresenceNote: TTMSFNCHTMLText;
    TeamBar: TTMSFNCPanel;
    CompanyText: TTMSFNCHTMLText;
    TeamAvatar: TTMSFNCAvatar;
    ProfilePanel: TTMSFNCPanel;
    ProfileAvatar: TTMSFNCAvatar;
    ProfileName: TTMSFNCHTMLText;
    ProfileTitle: TTMSFNCHTMLText;
    ProfileDept: TTMSFNCHTMLText;
    ProfileEmail: TTMSFNCHTMLText;
    PeopleFlow: TTMSFNCFlowPanel;
    PersonCard0: TTMSFNCCardPanel;
    PersonAvatar0: TTMSFNCAvatar;
    PersonCard1: TTMSFNCCardPanel;
    PersonAvatar1: TTMSFNCAvatar;
    PersonCard2: TTMSFNCCardPanel;
    PersonAvatar2: TTMSFNCAvatar;
    PersonCard3: TTMSFNCCardPanel;
    PersonAvatar3: TTMSFNCAvatar;
    PersonCard4: TTMSFNCCardPanel;
    PersonAvatar4: TTMSFNCAvatar;
    PersonCard5: TTMSFNCCardPanel;
    PersonAvatar5: TTMSFNCAvatar;
    PersonCard6: TTMSFNCCardPanel;
    PersonAvatar6: TTMSFNCAvatar;
    PersonCard7: TTMSFNCCardPanel;
    PersonAvatar7: TTMSFNCAvatar;
    PersonCard8: TTMSFNCCardPanel;
    PersonAvatar8: TTMSFNCAvatar;
    procedure CardClick(Sender: TObject);
    procedure StatusChange(Sender: TObject);
  protected
    procedure DoShow; override;
  private
    FCards: array[0..8] of TTMSFNCCardPanel;
    FAvatars: array[0..8] of TTMSFNCAvatar;
    FStatusRadios: array[0..4] of TTMSFNCRadioButton;
    FSelected: Integer;
    procedure CollectControls;
    procedure SelectPerson(AIndex: Integer);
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
  { accent per department: Design = purple, Engineering = steelblue, Product = green }
  DeptAccent: array[0..2] of TTMSFNCGraphicsColor = (gcMediumorchid, gcSteelblue, gcMediumseagreen);

  People: array[0..8] of TPerson = (
    (Name: 'Olivia Bennett'; Title: 'Creative Director'; Dept: 'Design';
     Email: 'olivia@artisanlabs.io'; Status: avstOnline),
    (Name: 'Liam Carter'; Title: 'UX Designer'; Dept: 'Design';
     Email: 'liam@artisanlabs.io'; Status: avstAway),
    (Name: 'Sofia Martins'; Title: 'Visual Designer'; Dept: 'Design';
     Email: 'sofia@artisanlabs.io'; Status: avstBusy),
    (Name: 'Noah Fischer'; Title: 'Engineering Lead'; Dept: 'Engineering';
     Email: 'noah@artisanlabs.io'; Status: avstOnline),
    (Name: 'Emma Laurent'; Title: 'Senior Engineer'; Dept: 'Engineering';
     Email: 'emma@artisanlabs.io'; Status: avstOnline),
    (Name: 'Lucas Novak'; Title: 'Backend Engineer'; Dept: 'Engineering';
     Email: 'lucas@artisanlabs.io'; Status: avstDoNotDisturb),
    (Name: 'Ava Thompson'; Title: 'Product Manager'; Dept: 'Product';
     Email: 'ava@artisanlabs.io'; Status: avstOnline),
    (Name: 'Mateo Rossi'; Title: 'Product Analyst'; Dept: 'Product';
     Email: 'mateo@artisanlabs.io'; Status: avstAway),
    (Name: 'James Holm'; Title: 'Growth Lead'; Dept: 'Product';
     Email: 'james@artisanlabs.io'; Status: avstOffline)
  );

  StatusNames: array[0..4] of string = ('Online', 'Away', 'Busy', 'Do not disturb', 'Offline');
  StatusValues: array[0..4] of TTMSFNCAvatarStatus = (
    avstOnline, avstAway, avstBusy, avstDoNotDisturb, avstOffline);

{ the cards and their avatars of the form file, by index }
procedure TForm1.CollectControls;
begin
  FCards[0] := PersonCard0;
  FAvatars[0] := PersonAvatar0;
  FCards[1] := PersonCard1;
  FAvatars[1] := PersonAvatar1;
  FCards[2] := PersonCard2;
  FAvatars[2] := PersonAvatar2;
  FCards[3] := PersonCard3;
  FAvatars[3] := PersonAvatar3;
  FCards[4] := PersonCard4;
  FAvatars[4] := PersonAvatar4;
  FCards[5] := PersonCard5;
  FAvatars[5] := PersonAvatar5;
  FCards[6] := PersonCard6;
  FAvatars[6] := PersonAvatar6;
  FCards[7] := PersonCard7;
  FAvatars[7] := PersonAvatar7;
  FCards[8] := PersonCard8;
  FAvatars[8] := PersonAvatar8;
  FStatusRadios[0] := StatusRadio0;
  FStatusRadios[1] := StatusRadio1;
  FStatusRadios[2] := StatusRadio2;
  FStatusRadios[3] := StatusRadio3;
  FStatusRadios[4] := StatusRadio4;
end;

procedure TForm1.DoShow;
var
  I: Integer;
begin
  inherited;
  CollectControls;
  for I := 0 to 8 do
  begin
    FCards[I].Header.Text := People[I].Name;
    FCards[I].Header.Description := People[I].Title;
    FCards[I].Appearance.AccentColor := DeptAccent[I div 3];
    FAvatars[I].Text := People[I].Name;
    FAvatars[I].Status := People[I].Status;
    TeamAvatar.Items.AddAvatar(People[I].Name, People[I].Status);
  end;
  FSelected := -1;
  SelectPerson(0);
end;

procedure TForm1.SelectPerson(AIndex: Integer);
var
  I: Integer;
begin
  if (AIndex < 0) or (AIndex > 8) then
    Exit;

  { highlight the selected card: its accent moves to the top }
  if FSelected >= 0 then
    FCards[FSelected].Appearance.AccentPosition := capLeft;
  FSelected := AIndex;
  FCards[FSelected].Appearance.AccentPosition := capTop;

  ProfileAvatar.Text := People[AIndex].Name;
  ProfileAvatar.Status := People[AIndex].Status;
  ProfileName.Text := '<b>' + People[AIndex].Name + '</b>';
  ProfileTitle.Text := People[AIndex].Title;
  ProfileDept.Text := People[AIndex].Dept;
  ProfileEmail.Text := People[AIndex].Email;

  for I := 0 to 4 do
    FStatusRadios[I].Checked := StatusValues[I] = People[AIndex].Status;
end;

procedure TForm1.CardClick(Sender: TObject);
begin
  SelectPerson((Sender as TTMSFNCCardPanel).Tag);
  ShowLastAction('Selected: ' + People[FSelected].Name);
end;

procedure TForm1.StatusChange(Sender: TObject);
var
  newStatus: TTMSFNCAvatarStatus;
  I: Integer;
begin
  if FSelected < 0 then
    Exit;
  if not (Sender as TTMSFNCRadioButton).Checked then
    Exit;

  newStatus := StatusValues[(Sender as TTMSFNCRadioButton).Tag];
  { the people list keeps the status, so a later selection shows it again }
  FAvatars[FSelected].Status := newStatus;
  ProfileAvatar.Status := newStatus;

  { update the team group avatar member status }
  for I := 0 to TeamAvatar.Items.Count - 1 do
    if TeamAvatar.Items[I].Text = People[FSelected].Name then
      TeamAvatar.Items[I].Status := newStatus;
  ShowLastAction(People[FSelected].Name + ': ' + StatusNames[(Sender as TTMSFNCRadioButton).Tag]);
end;

end.
