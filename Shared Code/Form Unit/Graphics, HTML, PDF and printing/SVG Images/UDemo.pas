unit UDemo;

{ TMS FNC UI Pack - SVG

  The same icons as SVG and as PNG side by side, each side with a bitmap picker (UBL): the SVG is drawn from its
  vectors and stays sharp at any size and DPI, the PNG is scaled. The demo frame gives its content area to the logic. }

interface

{$IFDEF LCL}
{$mode objfpc}{$H+}{$modeswitch advancedrecords}
{$ENDIF}

uses
  {$IFDEF VCL}
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, UBL,
  VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, UDemoFrame;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Graphics,
  WEBLib.Forms, WEBLib.Dialogs, WEBLib.StdCtrls, UBL, WEBLib.Controls, Vcl.Controls,
  WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, UDemoFrame;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Forms, FMX.Controls, FMX.Graphics, FMX.Dialogs, UBL,
  FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, UDemoFrame;
  {$ENDIF}

  {$IFDEF LCL}
  Classes, SysUtils, FileUtil, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls, UBL;
  {$ENDIF}

type
  {$IFDEF LCL}
  { LCL has no theme manager: a native header }
  TForm1 = class(TForm)
    DemoHeader: TPanel;
    DemoTitle: TLabel;
    DemoDescription: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    FSVGLogic: TSVGLogic;
  end;
  {$ELSE}
  TForm1 = class(TDemoFrameForm)
    CompareCaption: TTMSFNCHTMLText;
    CompareNote: TTMSFNCHTMLText;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    FSVGLogic: TSVGLogic;
  end;
  {$ENDIF}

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
{$IFDEF LCL}
{$R *.lfm}
{$ENDIF}

procedure TForm1.FormCreate(Sender: TObject);
begin
  FSVGLogic := TSVGLogic.Create;
  {$IFDEF LCL}
  FSVGLogic.InitSVG(Self);
  {$ELSE}
  FSVGLogic.InitSVG(Self, DemoContent);
  {$ENDIF}
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  FSVGLogic.Free;
end;

end.
