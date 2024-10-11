unit udmUsuarios;

interface

uses
  SysUtils, Classes, FMTBcd, DB, SqlExpr, DBClient, Provider, SimpleDS, Dialogs,
  Data.DBXMSSQL;

type
  TdmUsuarios = class(TDataModule)
    dspUsu: TDataSetProvider;
    cdsUsu: TClientDataSet;
    sqlUsu: TSQLDataSet;
    dtsUsu: TDataSource;
    sqlUsuIDCRMUSUARIO: TIntegerField;
    sqlUsuNOME: TStringField;
    sqlUsuUSERNAME: TStringField;
    sqlUsuSENHA: TStringField;
    sqlUsuEMAIL: TStringField;
    sqlUsuATIVO: TStringField;
    sqlUsuMASTERUSER: TStringField;
    sqlUsuTELEFONE: TStringField;
    sqlUsuCELULAR: TStringField;
    cdsUsuIDCRMUSUARIO: TIntegerField;
    cdsUsuNOME: TStringField;
    cdsUsuUSERNAME: TStringField;
    cdsUsuSENHA: TStringField;
    cdsUsuEMAIL: TStringField;
    cdsUsuATIVO: TStringField;
    cdsUsuMASTERUSER: TStringField;
    cdsUsuTELEFONE: TStringField;
    cdsUsuCELULAR: TStringField;
    dspCol: TDataSetProvider;
    cdsCol: TClientDataSet;
    sqlCol: TSQLDataSet;
    dtsCol: TDataSource;
    sqlColCODCOLIGADA: TIntegerField;
    sqlColNOMEFANTASIA: TStringField;
    sqlColACESSO: TIntegerField;
    cdsColCODCOLIGADA: TIntegerField;
    cdsColNOMEFANTASIA: TStringField;
    cdsColACESSO: TIntegerField;
    sqlColIDCRMUSUARIO: TIntegerField;
    cdsColIDCRMUSUARIO: TIntegerField;
    sdsRMUsu: TSimpleDataSet;
    dsRMUsu: TDataSource;
    dspUsuTipMov: TDataSetProvider;
    cdsUsuTipMov: TClientDataSet;
    sqlUsuTipMov: TSQLDataSet;
    dsUsuTipMov: TDataSource;
    sqlUsuTipMovIDCRMUSUARIO: TIntegerField;
    sqlUsuTipMovCODTMV: TStringField;
    sqlUsuTipMovNOME: TStringField;
    cdsUsuTipMovIDCRMUSUARIO: TIntegerField;
    cdsUsuTipMovCODTMV: TStringField;
    cdsUsuTipMovNOME: TStringField;
    sdsTipMov: TSimpleDataSet;
    sdsTipMovCODTMV: TStringField;
    sdsTipMovNOME: TStringField;
    dsTipMov: TDataSource;
    sdsUsu: TSimpleDataSet;
    dsUsu: TDataSource;
    sdsUsuIDCRMUSUARIO: TIntegerField;
    sdsUsuUSERNAME: TStringField;
    procedure cdsUsuAfterScroll(DataSet: TDataSet);
    procedure cdsUsuBeforePost(DataSet: TDataSet);
    procedure cdsUsuNewRecord(DataSet: TDataSet);
    procedure dtsUsuStateChange(Sender: TObject);
    procedure dtsColStateChange(Sender: TObject);
    procedure cdsColReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure DataModuleCreate(Sender: TObject);
    procedure cdsUsuTipMovNewRecord(DataSet: TDataSet);
    procedure cdsUsuTipMovAfterPost(DataSet: TDataSet);
    procedure dspUsuCCustoUpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
      var Response: TResolverResponse);
    procedure dspUsuTipMovUpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
      var Response: TResolverResponse);
    procedure dspColUpdateError(Sender: TObject; DataSet: TCustomClientDataSet;
      E: EUpdateError; UpdateKind: TUpdateKind;
      var Response: TResolverResponse);
    procedure dspUsuUpdateError(Sender: TObject; DataSet: TCustomClientDataSet;
      E: EUpdateError; UpdateKind: TUpdateKind;
      var Response: TResolverResponse);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmUsuarios: TdmUsuarios;

implementation

uses udmPrincipal, untCadUsuarios, untFuncoes;

{$R *.dfm}

procedure TdmUsuarios.cdsColReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
  ShowMessage(E.Message);
end;

procedure TdmUsuarios.cdsUsuAfterScroll(DataSet: TDataSet);
begin
  if (frmCadUsuarios <> nil) then
    if (cdsUsu.FieldByName('IDCRMUSUARIO').AsInteger > 0) then
    begin
      frmcadUsuarios.edtSenha2.Text := frmCadUsuarios.edtSenha.Text;
      frmCadUsuarios.edtSenha.Enabled := false;
      frmCadUsuarios.edtSenha2.Enabled := false;
    end
    else
    begin
      frmCadUsuarios.edtSenha.Enabled := true;
      frmCadUsuarios.edtSenha2.Enabled := true;
    end;

   if not Dataset.ControlsDisabled then
   begin
     cdsUsuTipMov.Close;
     sqlUsuTipMov.Params[0].AsInteger := fGetColigada;
     sqlUsuTipMov.Params[1].AsInteger := cdsUsuIDCRMUSUARIO.AsInteger;
     cdsUsuTipMov.Open;
   end;
end;

procedure TdmUsuarios.cdsUsuBeforePost(DataSet: TDataSet);
begin
  if (cdsUsu.FieldByName('IDCRMUSUARIO').IsNull) then
  begin
    cdsUsu.FieldByName('IDCRMUSUARIO').AsInteger := GeraCodigo('IDCRMUSUARIO','C');
    cdsUsu.FieldByName('SENHA').AsString := Cripto(cdsUsu.FieldByName('SENHA').AsString);
  end;
end;

procedure TdmUsuarios.cdsUsuNewRecord(DataSet: TDataSet);
begin
  cdsUsu.FieldByName('ATIVO').AsString := 'S';
  cdsUsu.FieldByName('MASTERUSER').AsString := 'N';

  if frmCadUsuarios <> nil then
    frmCadUsuarios.edtsenha2.Clear;
end;

procedure TdmUsuarios.cdsUsuTipMovAfterPost(DataSet: TDataSet);
begin
   dmUsuarios.cdsUsuTipMov.ApplyUpdates(0);
end;

procedure TdmUsuarios.cdsUsuTipMovNewRecord(DataSet: TDataSet);
begin
  cdsUsuTipMovIDCRMUSUARIO.AsInteger := cdsUsuIDCRMUSUARIO.AsInteger;
end;

procedure TdmUsuarios.DataModuleCreate(Sender: TObject);
begin
  sdsRMUsu.Close;
  sdsRMUsu.dataset.Params[0].AsInteger := cdsUsuIDCRMUSUARIO.AsInteger;
  sdsRMUsu.Open;

  sdsUsu.Close;
  sdsUsu.Open;
end;

procedure TdmUsuarios.dspColUpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  raise Exception.Create(E.Message);
end;

procedure TdmUsuarios.dspUsuCCustoUpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  raise Exception.Create(E.Message);
end;

procedure TdmUsuarios.dspUsuTipMovUpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  raise Exception.Create(E.Message);
end;

procedure TdmUsuarios.dspUsuUpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  raise Exception.Create(E.Message);
end;

procedure TdmUsuarios.dtsColStateChange(Sender: TObject);
begin
  if dtsCol.State = dsEdit then
    if (frmCadUsuarios <> nil) then
      frmCadUsuarios.PageControl1.ActivePageIndex := 1;
end;

procedure TdmUsuarios.dtsUsuStateChange(Sender: TObject);
begin
  if dtsUsu.State = dsEdit then
    if (frmCadUsuarios <> nil) then
      frmCadUsuarios.PageControl1.ActivePageIndex := 1;
end;

end.
