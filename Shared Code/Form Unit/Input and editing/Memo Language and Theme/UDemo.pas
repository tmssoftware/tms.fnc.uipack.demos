unit UDemo;

{ TMS FNC UI Pack - Memo Language and Theme

  A custom language (a Monarch tokenizer for a C-like language) and a custom colour theme for the code editor, both
  set up in code and added to the memo when their button is pressed. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCWebBrowser,
  VCL.TMSFNCMemo, VCL.TMSFNCMemoCustomLanguage, VCL.TMSFNCMemoCustomTheme,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCWebBrowser,
  FMX.TMSFNCMemo, FMX.TMSFNCMemoCustomLanguage, FMX.TMSFNCMemoCustomTheme,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCWebBrowser,
  WEBLib.TMSFNCMemo, WEBLib.TMSFNCMemoCustomLanguage, WEBLib.TMSFNCMemoCustomTheme,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    LanguageCaption: TTMSFNCHTMLText;
    LanguageNote: TTMSFNCHTMLText;
    LanguageButton: TTMSFNCButton;
    ThemeCaption: TTMSFNCHTMLText;
    ThemeNote: TTMSFNCHTMLText;
    ThemeButton: TTMSFNCButton;
    Editor: TTMSFNCMemo;
    MyLanguage: TTMSFNCMemoCustomLanguage;
    MyTheme: TTMSFNCMemoCustomTheme;
    procedure LanguageButtonClick(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
  private
    procedure SetUpLanguage;
    procedure SetUpTheme;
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

procedure TForm1.LanguageButtonClick(Sender: TObject);
begin
  SetUpLanguage;
  Editor.CustomLanguages.Add.Language := MyLanguage;
  Editor.Language := mlCustom;
  LanguageButton.Enabled := False;
  ShowLastAction('Language: mylang');
end;

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  SetUpTheme;
  Editor.CustomThemes.Add.Theme := MyTheme;
  Editor.Theme := mtCustom;
  ThemeButton.Enabled := False;
  ShowLastAction('Theme: mytheme');
end;

{ the tokenizer of the language "mylang" (Monaco Monarch rules) }
procedure TForm1.SetUpLanguage;
var
  root, comment, str, whitespace: TTMSFNCMemoCustomLanguageTokenizerItem;
  r: TTMSFNCMemoCustomLanguageRule;
begin
  MyLanguage.LanguageID := 'mylang';

  MyLanguage.ExtraKeys.Add('keywords', ['abstract', 'continue',
    'for', 'new', 'switch', 'assert', 'goto', 'do', 'if', 'private', 'this',
    'break', 'protected', 'throw', 'else', 'public', 'enum', 'return', 'catch',
    'try', 'interface', 'static', 'class', 'finally', 'const', 'super', 'while',
    'true', 'false']);

  MyLanguage.ExtraKeys.Add('typeKeywords', ['boolean', 'double',
    'byte', 'int', 'short', 'char', 'void', 'long', 'float']);

  MyLanguage.ExtraKeys.Add('operators', ['=', '>', '<', '!', '~',
    '?', ':', '==', '<=', '>=', '!=', '&&', '||', '++', '--', '+', '-', '*',
    '/', '&', '|', '^', '%', '<<', '>>', '>>>', '+=', '-=', '*=', '/=', '&=',
    '|=', '^=', '%=', '<<=', '>>=', '>>>=']);

  MyLanguage.ExtraKeys.Add('symbols', '[=><!~?:&|+\-*\/\^%]+');

  MyLanguage.ExtraKeys.Add('escapes', '\\(?:[abfnrtv\\"'']|x[0-9A-Fa-f]{1,4}|u[0-9A-Fa-f]{4}|U[0-9A-Fa-f]{8})');

  root := MyLanguage.Tokenizer.Add;
  root.Name := 'root';

  // identifiers and keywords
  r := root.Rules.Add;
  r.Regex := '[a-z_$][\w$]*';
  r.Action.Cases.Add('@typeKeywords', 'keyword');
  r.Action.Cases.Add('@keywords', 'keyword');
  r.Action.Cases.Add('@default', 'identifier');

  root.Rules.Add('[A-Z][\w\$]*', 'type.identifier');

  //whitespace
  root.Rules.Add.Include := '@whitespace';

  //delimiters and operators
  root.Rules.Add('[{}()\[\]]', '@brackets');
  root.Rules.Add('[<>](?!@symbols)', '@brackets');
  r := root.Rules.Add;
  r.Regex := '@symbols';
  r.Action.Cases.Add('@operators', 'operator');
  r.Action.Cases.Add('@default', '');

  //@annotations
  r := root.Rules.Add;
  r.Regex := '@\s*[a-zA-Z_\$][\w\$]*';
  r.Action.Token := 'annotation';
  r.Action.LogMessage := 'annotation token: $0';

  //numbers
  root.Rules.Add('\d*\.\d+([eE][\-+]?\d+)?', 'number.float');
  root.Rules.Add('0[xX][0-9a-fA-F]+', 'number.hex');
  root.Rules.Add('\d+', 'number');

  //delimiter
  root.Rules.Add('[;,.]', 'delimiter');

  //strings
  root.Rules.Add('"([^"\\]|\\.)*$', 'string.invalid');
  r := root.Rules.Add;
  r.Regex := '"';
  r.Action.Token := 'string.quote';
  r.Action.Bracket := lbkOpen;
  r.Action.Next := '@string';

  //characters
  root.Rules.Add('''[^\\'']''', 'string');
  r := root.Rules.Add;
  r.Regex := '('')(@escapes)('')';
  r.Action.Group.Add.Token := 'string';
  r.Action.Group.Add.Token := 'string.escape';
  r.Action.Group.Add.Token := 'string';
  root.Rules.Add('''', 'string.invalid');

  comment := MyLanguage.Tokenizer.Add;
  comment.Name := 'comment';
  comment.Rules.Add('[^\/*]+', 'comment');
  comment.Rules.Add('\/\*', 'comment', '@push');
  comment.Rules.Add('\*\/', 'comment', '@pop');
  comment.Rules.Add('[\/*]', 'comment');

  str := MyLanguage.Tokenizer.Add;
  str.Name := 'string';
  str.Rules.Add('[^\\"]+', 'string');
  str.Rules.Add('@escapes', 'string.escape');
  str.Rules.Add('\\.', 'string.invalid');
  r := str.Rules.Add;
  r.Regex := '"';
  r.Action.Token := 'string.quote';
  r.Action.Bracket := lbkClose;
  r.Action.Next := '@pop';

  whitespace := MyLanguage.Tokenizer.Add;
  whitespace.Name := 'whitespace';
  whitespace.Rules.Add('[ \t\r\n]+', 'white');
  whitespace.Rules.Add('\/\*', 'comment', '@comment');
  whitespace.Rules.Add('\/\/.*$', 'comment');
end;

{ demo-colors: the colours of the custom editor theme are the subject of the demo }
procedure TForm1.SetUpTheme;
begin
  MyTheme.ThemeName := 'mytheme';
  MyTheme.Inherit := False;
  MyTheme.Colors.EditorBackground := MakeGraphicsColor($2A, $21, $1C);
  MyTheme.Colors.EditorForeground := MakeGraphicsColor($F8, $F8, $F8);
  MyTheme.Colors.EditorSelectionBackground := MakeGraphicsColor($83, $67, $5A);
  MyTheme.Colors.EditorLineNumberForeground := MakeGraphicsColor($E5, $C1, $38);
  MyTheme.Colors.EditorLineNumberActiveForeground := MakeGraphicsColor($22, $9A, $E0);
  MyTheme.Colors.EditorLineHighlightBackground := MakeGraphicsColor($4B, $3C, $34);
  MyTheme.Rules.Add('comment', MakeGraphicsColor($22, $9A, $E0));
  MyTheme.Rules.Add('keyword', MakeGraphicsColor($DF, $AA, $06));
  MyTheme.Rules.Add('operator', MakeGraphicsColor($DF, $AA, $06));
  MyTheme.Rules.Add('annotation', MakeGraphicsColor($2E, $7C, $1F));
  MyTheme.Rules.Add('number', MakeGraphicsColor($FF, $3A, $74));
  MyTheme.Rules.Add('string', MakeGraphicsColor($55, $E4, $34));
end;

end.
