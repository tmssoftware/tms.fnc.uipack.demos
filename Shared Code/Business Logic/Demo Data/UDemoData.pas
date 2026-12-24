unit UDemoData;

{ The in-memory dataset and data source of the data demos, the same code for FMX, VCL and WEB: a TFDMemTable on FMX
  and VCL, a TWebClientDataSet on WEB. A demo declares its fields and fills it; the forms hold everything else. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, DB, WEBLib.DB, WEBLib.CDS;
  {$ENDIF}

type
  {$IFDEF WEBLIB}
  TDemoDataSet = TWebClientDataSet;
  {$ELSE}
  TDemoDataSet = TFDMemTable;
  {$ENDIF}

function NewDemoDataSet(AOwner: TComponent): TDemoDataSet;
procedure OpenDemoDataSet(ADataSet: TDemoDataSet);
function NewDemoSource(AOwner: TComponent; ADataSet: TDataSet): TDataSource;

implementation

function NewDemoDataSet(AOwner: TComponent): TDemoDataSet;
begin
  Result := TDemoDataSet.Create(AOwner);
end;

procedure OpenDemoDataSet(ADataSet: TDemoDataSet);
begin
  { an empty in-memory dataset with the field definitions (WEB: opening it creates it) }
  {$IFDEF WEBLIB}
  ADataSet.Active := True;
  {$ELSE}
  ADataSet.CreateDataSet;
  ADataSet.LogChanges := False;
  {$ENDIF}
end;

function NewDemoSource(AOwner: TComponent; ADataSet: TDataSet): TDataSource;
begin
  {$IFDEF WEBLIB}
  Result := TWebDataSource.Create(AOwner);
  {$ELSE}
  Result := TDataSource.Create(AOwner);
  {$ENDIF}
  Result.DataSet := ADataSet;
end;

end.
