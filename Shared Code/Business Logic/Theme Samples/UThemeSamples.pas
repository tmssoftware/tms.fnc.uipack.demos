unit UThemeSamples;

{ Sample brand material for the theme generator, shared by the demos that generate themes: a few companies with their
  primary and secondary colour, neutral greys, corners and body font, and a logo for each: an SVG drawn from the name
  and the two colours, as a data URI (the form a theme holds its logo in). TTMSFNCThemeGenerator makes a Light and a
  Dark theme of a recipe; RegisterThemeSample registers those of a sample. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCTheme,
  VCL.TMSFNCThemeGenerator;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCTheme,
  FMX.TMSFNCThemeGenerator;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCTheme,
  WEBLib.TMSFNCThemeGenerator;
  {$ENDIF}

function ThemeSampleCount: Integer;
function ThemeSampleName(AIndex: Integer): string;
{ sets the recipe of a generator to a sample, logos included }
procedure LoadThemeSample(AGenerator: TTMSFNCThemeGenerator; AIndex: Integer);
{ draws the logos of a recipe (Logo, LogoDark) from its name, primary and secondary colour and body font }
procedure GiveThemeLogos(AGenerator: TTMSFNCThemeGenerator);
{ generates and registers the Light and Dark theme of a sample; returns the name of the Light theme }
function RegisterThemeSample(AIndex: Integer): string;

implementation

type
  TThemeSample = record
    Name: string;
    Primary: string;
    Secondary: string;
    Neutral: TTMSFNCThemeGeneratorNeutral;
    Corners: TTMSFNCThemeGeneratorCorners;
    BodyFont: string;
  end;

const
  { demo-colors: the colours of the sample companies }
  ThemeSamples: array[0..5] of TThemeSample = (
    (Name: 'Brightvale'; Primary: '#0F4C81'; Secondary: '#00A3E0'; Neutral: tgnCool; Corners: tgcRounded;
      BodyFont: 'Segoe UI'),
    (Name: 'Ledger'; Primary: '#0B6E4F'; Secondary: '#B8860B'; Neutral: tgnNeutral; Corners: tgcSoft;
      BodyFont: 'Georgia'),
    (Name: 'Shopfront'; Primary: '#C62828'; Secondary: '#F9A825'; Neutral: tgnWarm; Corners: tgcPill;
      BodyFont: 'Trebuchet MS'),
    (Name: 'Nimbus'; Primary: '#6D28D9'; Secondary: '#0891B2'; Neutral: tgnTinted; Corners: tgcRounded;
      BodyFont: 'Segoe UI'),
    (Name: 'Counsel'; Primary: '#1F2A44'; Secondary: '#9C7A3C'; Neutral: tgnNeutral; Corners: tgcSharp;
      BodyFont: 'Cambria'),
    (Name: 'Fieldwork'; Primary: '#5B7B1E'; Secondary: '#8D6E63'; Neutral: tgnWarm; Corners: tgcRounded;
      BodyFont: 'Verdana'));

function ThemeSampleCount: Integer;
begin
  Result := Length(ThemeSamples);
end;

function ThemeSampleName(AIndex: Integer): string;
begin
  Result := ThemeSamples[AIndex].Name;
end;

function HexOf(AColor: TTMSFNCGraphicsColor): string;
begin
  Result := UpperCase(TTMSFNCGraphics.ColorToHTML(AColor));
end;

function XmlText(const AText: string): string;
begin
  Result := StringReplace(AText, '&', '&amp;', [rfReplaceAll]);
  Result := StringReplace(Result, '<', '&lt;', [rfReplaceAll]);
  Result := StringReplace(Result, '>', '&gt;', [rfReplaceAll]);
end;

function SvgURI(const ASvg: string): string;
{$IFNDEF WEBLIB}
var
  s: TStringStream;
{$ENDIF}
begin
  {$IFDEF WEBLIB}
  { the compiler does not see the assignment in the script }
  Result := '';
  asm
    Result ='data:image/svg+xml;base64,' + window.btoa(unescape(encodeURIComponent(ASvg)));
  end;
  {$ELSE}
  s := TStringStream.Create(ASvg, TEncoding.UTF8);
  try
    Result := 'data:image/svg+xml;base64,' + TTMSFNCUtils.SaveStreamToBase64(s);
  finally
    s.Free;
  end;
  {$ENDIF}
end;

{ the logo: a rounded square in the primary colour with the initial and a dot in the secondary colour, the name next
  to it in ATextColor }
function LogoSvg(const AName, AFont, APrimary, ASecondary, ATextColor: string): string;
begin
  Result := Format('<svg xmlns="http://www.w3.org/2000/svg" width="300" height="64" viewBox="0 0 300 64">' +
    '<rect x="0" y="0" width="64" height="64" rx="14" fill="%s"/>' +
    '<circle cx="50" cy="14" r="7" fill="%s"/>' +
    '<text x="30" y="44" font-family="%s" font-size="34" font-weight="bold" fill="#FFFFFF" text-anchor="middle">%s' +
    '</text>' +
    '<text x="80" y="44" font-family="%s" font-size="34" font-weight="bold" fill="%s">%s</text></svg>',
    [APrimary, ASecondary, AFont, XmlText(UpperCase(Copy(AName, 1, 1))), AFont, ATextColor, XmlText(AName)]);
end;

procedure GiveThemeLogos(AGenerator: TTMSFNCThemeGenerator);
var
  n, f, pri, sec: string;
begin
  n := Trim(AGenerator.Name);
  f := AGenerator.BodyFont;
  if f = '' then
    f := 'sans-serif';
  pri := HexOf(AGenerator.PrimaryColor);
  sec := HexOf(AGenerator.SecondaryColor);
  if AGenerator.SecondaryColor = gcNull then
    sec := pri;
  AGenerator.Logo := SvgURI(LogoSvg(n, f, pri, sec, pri));
  { demo-colors: white text for dark backgrounds }
  AGenerator.LogoDark := SvgURI(LogoSvg(n, f, pri, sec, '#FFFFFF'));
end;

procedure LoadThemeSample(AGenerator: TTMSFNCThemeGenerator; AIndex: Integer);
var
  s: TThemeSample;
begin
  s := ThemeSamples[AIndex];
  AGenerator.Clear;
  AGenerator.Name := s.Name;
  AGenerator.PrimaryColor := TTMSFNCGraphics.HTMLToColor(s.Primary);
  AGenerator.SecondaryColor := TTMSFNCGraphics.HTMLToColor(s.Secondary);
  AGenerator.Neutral := s.Neutral;
  AGenerator.Corners := s.Corners;
  AGenerator.BodyFont := s.BodyFont;
  GiveThemeLogos(AGenerator);
end;

function RegisterThemeSample(AIndex: Integer): string;
var
  g: TTMSFNCThemeGenerator;
begin
  g := TTMSFNCThemeGenerator.Create;
  try
    LoadThemeSample(g, AIndex);
    Result := TTMSFNCTheme.LoadFromText(g.SaveThemesToText);
  finally
    g.Free;
  end;
end;

end.
