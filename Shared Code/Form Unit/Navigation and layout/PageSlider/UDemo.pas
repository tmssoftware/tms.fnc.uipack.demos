unit UDemo;

{ TMS FNC UI Pack - PageSlider

  A page slider shows one page at a time and slides to the next: a tour of four pages, each with a header and a
  footer, filled with controls. Move with the buttons, the keyboard (left and right arrows, Home and End), a
  swipe or drag, or by setting the page index; OnPageChanging can refuse a move. The Modern look follows the
  theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCEdit, VCL.TMSFNCProgressBar,
  VCL.TMSFNCStackPanel, VCL.TMSFNCPageSlider,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCEdit, FMX.TMSFNCProgressBar,
  FMX.TMSFNCStackPanel, FMX.TMSFNCPageSlider,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCEdit,
  WEBLib.TMSFNCProgressBar, WEBLib.TMSFNCStackPanel, WEBLib.TMSFNCPageSlider,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    BehaviourCaption: TTMSFNCHTMLText;
    AnimateCheck: TTMSFNCCheckBox;
    KeyboardCheck: TTMSFNCCheckBox;
    LockCheck: TTMSFNCCheckBox;
    PagesCaption: TTMSFNCHTMLText;
    HeadersCheck: TTMSFNCCheckBox;
    FootersCheck: TTMSFNCCheckBox;
    FirstButton: TTMSFNCButton;
    LastButton: TTMSFNCButton;
    NavBar: TTMSFNCPanel;
    NextButton: TTMSFNCButton;
    BackButton: TTMSFNCButton;
    TourProgress: TTMSFNCProgressBar;
    TourSlider: TTMSFNCPageSlider;
    WelcomePage: TTMSFNCPageSliderContainer;
    WelcomePageStack: TTMSFNCStackPanel;
    WelcomeText: TTMSFNCHTMLText;
    WelcomeNote: TTMSFNCHTMLText;
    DetailsPage: TTMSFNCPageSliderContainer;
    DetailsPageStack: TTMSFNCStackPanel;
    NameLabel: TTMSFNCHTMLText;
    NameEdit: TTMSFNCEdit;
    MailLabel: TTMSFNCHTMLText;
    MailEdit: TTMSFNCEdit;
    TermsPage: TTMSFNCPageSliderContainer;
    TermsPageStack: TTMSFNCStackPanel;
    TermsText: TTMSFNCHTMLText;
    AgreeCheck: TTMSFNCCheckBox;
    DonePage: TTMSFNCPageSliderContainer;
    DonePageStack: TTMSFNCStackPanel;
    DoneText: TTMSFNCHTMLText;
    procedure SettingChange(Sender: TObject);
    procedure PageChange(Sender: TObject);
    procedure PageChanging(Sender: TObject; AFromPage, AToPage: Integer; var AAllowChange: Boolean);
    procedure BackClick(Sender: TObject);
    procedure NextClick(Sender: TObject);
    procedure FirstClick(Sender: TObject);
    procedure LastClick(Sender: TObject);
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
  { the page that holds the terms: nobody leaves it towards the end until the box is checked }
  TermsPageIndex = 2;

procedure TForm1.SettingChange(Sender: TObject);
var
  I: Integer;
begin
  if csLoading in ComponentState then
    Exit;
  TourSlider.BeginUpdate;
  TourSlider.AnimateScroll := AnimateCheck.Checked;
  TourSlider.KeyboardInteraction := KeyboardCheck.Checked;
  for I := 0 to TourSlider.Pages.Count - 1 do
  begin
    TourSlider.Pages[I].Container.Header.Visible := HeadersCheck.Checked;
    TourSlider.Pages[I].Container.Footer.Visible := FootersCheck.Checked;
  end;
  TourSlider.EndUpdate;
end;

procedure TForm1.PageChange(Sender: TObject);
var
  n: Integer;
begin
  n := TourSlider.Pages.Count;
  ShowLastAction('Page ' + IntToStr(TourSlider.ActivePageIndex + 1) + ' of ' + IntToStr(n) + ': ' +
    TourSlider.Pages[TourSlider.ActivePageIndex].Container.Header.Text);
  TourProgress.Value := 100 * (TourSlider.ActivePageIndex + 1) / n;
  BackButton.Enabled := TourSlider.ActivePageIndex > 0;
  NextButton.Enabled := TourSlider.ActivePageIndex < n - 1;
end;

procedure TForm1.PageChanging(Sender: TObject; AFromPage, AToPage: Integer; var AAllowChange: Boolean);
begin
  if LockCheck.Checked and (AFromPage = TermsPageIndex) and (AToPage > TermsPageIndex) and not AgreeCheck.Checked then
  begin
    AAllowChange := False;
    ShowLastAction('Accept the terms first');
  end;
end;

procedure TForm1.BackClick(Sender: TObject);
begin
  if TourSlider.ActivePageIndex > 0 then
    TourSlider.ActivePageIndex := TourSlider.ActivePageIndex - 1;
end;

procedure TForm1.NextClick(Sender: TObject);
begin
  if TourSlider.ActivePageIndex < TourSlider.Pages.Count - 1 then
    TourSlider.ActivePageIndex := TourSlider.ActivePageIndex + 1;
end;

procedure TForm1.FirstClick(Sender: TObject);
begin
  TourSlider.ActivePageIndex := 0;
end;

procedure TForm1.LastClick(Sender: TObject);
begin
  TourSlider.ActivePageIndex := TourSlider.Pages.Count - 1;
end;

end.
