unit UDemoThemes;

{ The theme families of the demos, shared by the demo frame (UDemoFrame) and the FNC Showcase: the family in use, a
  family applied in the mode in use (light, dark, or following the system as the theme manager does) and the theme
  panel opened under the control that shows it. }

interface

uses
  {$IFDEF VCL}
  System.Types, Vcl.Controls, Vcl.Forms, VCL.TMSFNCTheme, VCL.TMSFNCPopup, VCL.TMSFNCSegmentedControl;
  {$ENDIF}

  {$IFDEF FMX}
  System.Types, FMX.Types, FMX.Controls, FMX.Forms, FMX.TMSFNCTheme, FMX.TMSFNCPopup, FMX.TMSFNCSegmentedControl;
  {$ENDIF}

  {$IFDEF WEBLIB}
  Types, WEBLib.Controls, WEBLib.Forms, WEBLib.TMSFNCTheme, WEBLib.TMSFNCPopup, WEBLib.TMSFNCSegmentedControl;
  {$ENDIF}

const
  { the light theme of a family is its name + ' Light' }
  ThemeFamilies: array[0..3] of string = ('Glass', 'Fluent', 'Microsoft 365', 'Material 3');

{ the index in ThemeFamilies of the theme in use, -1 for another theme }
function CurrentThemeFamily: Integer;
{ the family's theme in the mode of the theme in use; a manager that follows the system keeps following it }
procedure ApplyThemeFamily(AManager: TTMSFNCThemeManager; AFamily: Integer);
{ the segment of the family in use selected, none for another theme; the segments are in the order of ThemeFamilies }
procedure ShowThemeFamily(ASegmented: TTMSFNCSegmentedControl);
{ opens the pop-up under a control, aligned to the control's right edge when its content would not fit on the right
  of the form }
procedure PopupUnder(APopup: TTMSFNCPopup; AControl: TControl);

implementation

uses
  {$IFDEF WEBLIB}
  SysUtils, Classes;
  {$ELSE}
  System.SysUtils, System.Classes;
  {$ENDIF}

function CurrentThemeFamily: Integer;
var
  I: Integer;
  family: string;
begin
  Result := -1;
  family := TTMSFNCTheme.ThemeFamily(TTMSFNCTheme.Current);
  for I := Low(ThemeFamilies) to High(ThemeFamilies) do
    if SameText(family, ThemeFamilies[I]) then
      Exit(I);
end;

procedure ApplyThemeFamily(AManager: TTMSFNCThemeManager; AFamily: Integer);
var
  d: TTMSFNCThemeDefinition;
begin
  if (AFamily < Low(ThemeFamilies)) or (AFamily > High(ThemeFamilies)) then
    Exit;
  d := TTMSFNCTheme.FindTheme(TTMSFNCTheme.Current);
  AManager.Theme := TTMSFNCTheme.ThemeForMode(ThemeFamilies[AFamily] + ' Light', Assigned(d) and (d.Mode = tmDark));
end;

procedure ShowThemeFamily(ASegmented: TTMSFNCSegmentedControl);
var
  I, family: Integer;
begin
  family := CurrentThemeFamily;
  for I := 0 to ASegmented.Items.Count - 1 do
    ASegmented.Items[I].Selected := I = family;
end;

{ the left of a control and the client width of its form, in the units of the form }
procedure PlaceOnForm(AControl: TControl; out ALeft, AFormWidth: Single);
{$IFNDEF FMX}
var
  c: TControl;
{$ENDIF}
begin
  {$IFDEF FMX}
  ALeft := AControl.LocalToAbsolute(PointF(0, 0)).X;
  AFormWidth := (AControl.Root.GetObject as TCommonCustomForm).ClientWidth;
  {$ELSE}
  ALeft := 0;
  c := AControl;
  while Assigned(c.Parent) do
  begin
    ALeft := ALeft + c.Left;
    c := c.Parent;
  end;
  AFormWidth := c.ClientWidth;
  {$ENDIF}
end;

procedure PopupUnder(APopup: TTMSFNCPopup; AControl: TControl);
var
  x, w: Single;
begin
  PlaceOnForm(AControl, x, w);
  if x + APopup.ContentControl.Width > w then
    APopup.HorizontalOffset := AControl.Width - APopup.ContentControl.Width
  else
    APopup.HorizontalOffset := 0;
  APopup.PlacementControl := AControl;
  APopup.Popup;
end;

end.
