unit UDemo;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.StdCtrls,
  FMX.Controls.Presentation, FMX.TMSFNCCustomComponent,
  FMX.TMSFNCBitmapContainer, FMX.TMSFNCTypes, FMX.TMSFNCUtils,
  FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCTreeViewBase, FMX.TMSFNCTreeViewData, FMX.TMSFNCCustomTreeView,
  FMX.TMSFNCTreeView, FMX.TMSFNCObjectInspector, FMX.TMSFNCPlanner, FMX.TMSFNCImage,
  FMX.TMSFNCComboBox, FMX.TMSFNCButton, FMX.TMSFNCListBox, FMX.TMSFNCHTMLText, FMX.TMSFNCPanel, FMX.TMSFNCTheme, FMX.TMSFNCThemeSelector;

type
  TForm130 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    DemoHeader: TTMSFNCPanel;
    DemoTitle: TTMSFNCHTMLText;
    DemoDescription: TTMSFNCHTMLText;
    DemoThemeSelector: TTMSFNCThemeSelector;
    TMSFNCBitmapContainer1: TTMSFNCBitmapContainer;
    TMSFNCObjectInspector1: TTMSFNCObjectInspector;
    Panel1: TTMSFNCPanel;
    ComboBox1: TTMSFNCComboBox;
    procedure ComboBox1Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    FActiveControl: TControl;
  public
    { Public declarations }
  end;

var
  Form130: TForm130;

implementation

{$R *.fmx}

procedure TForm130.ComboBox1Change(Sender: TObject);
begin
  if Assigned(FActiveControl) then
    FActiveControl.Free;

  case ComboBox1.ItemIndex of
    0:
    begin
      FActiveControl := TTMSFNCButton.Create(Panel1);
      (FActiveControl as TTMSFNCButton).Text := 'Hello World';
      FActiveControl.Width := 120;
      FActiveControl.Height := 32;
    end;
    1:
    begin
      FActiveControl := TTMSFNCHTMLText.Create(Panel1);
      (FActiveControl as TTMSFNCHTMLText).Text := 'Hello World';
      FActiveControl.Width := 120;
      FActiveControl.Height := 32;
    end;
    2:
    begin
      FActiveControl := TTMSFNCListBox.Create(Self);
      (FActiveControl as TTMSFNCListBox).Items.Add('Brenmark');
      (FActiveControl as TTMSFNCListBox).Items.Add('Arvena');
      (FActiveControl as TTMSFNCListBox).Items.Add('Meridian');
    end;
    3:
    begin
      FActiveControl := TTMSFNCImage.Create(Panel1);
      (FActiveControl as TTMSFNCImage).Bitmap.Assign(TMSFNCBitmapContainer1.RandomBitmap);
    end;
    4:
    begin
      FActiveControl := TTMSFNCTreeView.Create(Panel1);
      (FActiveControl as TTMSFNCTreeView).InitSample;
    end;
    5:
    begin
      FActiveControl := TTMSFNCPlanner.Create(Panel1);
      (FActiveControl as TTMSFNCPlanner).InitSample;
    end;
  end;

  if Assigned(FActiveControl) then
  begin
    FActiveControl.Parent := Panel1;
    FActiveControl.Position.X := (Panel1.Width - FActiveControl.Width) / 2;
    FActiveControl.Position.Y := (Panel1.Height - FActiveControl.Height) / 2;
    TMSFNCObjectInspector1.&Object := FActiveControl;
  end
  else
    TMSFNCObjectInspector1.&Object := nil;
end;

procedure TForm130.FormCreate(Sender: TObject);
begin
  FActiveControl := TTMSFNCTreeView.Create(Self);
 (FActiveControl as TTMSFNCTreeView).InitSample;
  FActiveControl.Parent := Panel1;
  FActiveControl.Position.X := (Panel1.Width - FActiveControl.Width) / 2;
  FActiveControl.Position.Y := (Panel1.Height - FActiveControl.Height) / 2;
  TMSFNCObjectInspector1.&Object := FActiveControl;
  ComboBox1.ItemIndex := 4;
end;

end.
