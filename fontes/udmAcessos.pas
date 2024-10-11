unit udmAcessos;

interface

uses
  SysUtils, Classes, FMTBcd, DB, SqlExpr, DBClient, Provider;

type
  TdmAcessos = class(TDataModule)
    dspAcessos: TDataSetProvider;
    cdsAcessos: TClientDataSet;
    sqlAcessos: TSQLDataSet;
    dtsAcessos: TDataSource;
    dspUsu: TDataSetProvider;
    cdsUsu: TClientDataSet;
    sqlUsu: TSQLDataSet;
    dtsUsu: TDataSource;
    dspAcess: TDataSetProvider;
    cdsAcess: TClientDataSet;
    sqlAcess: TSQLDataSet;
    dtsAcess: TDataSource;
    sqlAcessosCOLIG: TSmallintField;
    sqlAcessosPERF: TIntegerField;
    sqlAcessosNOME: TStringField;
    sqlAcessosIDCRMUSUARIO: TIntegerField;
    sqlAcessosCODCOLIGADA: TSmallintField;
    sqlAcessosIDCRMPERFIL: TIntegerField;
    sqlAcessosNOMEUSU: TStringField;
    cdsAcessosCOLIG: TSmallintField;
    cdsAcessosPERF: TIntegerField;
    cdsAcessosNOME: TStringField;
    cdsAcessosIDCRMUSUARIO: TIntegerField;
    cdsAcessosCODCOLIGADA: TSmallintField;
    cdsAcessosIDCRMPERFIL: TIntegerField;
    cdsAcessosNOMEUSU: TStringField;
    sqlUsuATIVO: TStringField;
    sqlUsuIDCRMUSUARIO: TIntegerField;
    sqlUsuMASTERUSER: TStringField;
    sqlUsuNOME: TStringField;
    sqlUsuSENHA: TStringField;
    sqlUsuUSERNAME: TStringField;
    cdsUsuATIVO: TStringField;
    cdsUsuIDCRMUSUARIO: TIntegerField;
    cdsUsuMASTERUSER: TStringField;
    cdsUsuNOME: TStringField;
    cdsUsuSENHA: TStringField;
    cdsUsuUSERNAME: TStringField;
    sqlAcessCODCOLIGADA: TSmallintField;
    sqlAcessIDCRMPERFIL: TIntegerField;
    sqlAcessNOME: TStringField;
    sqlAcessSELECIONADO: TStringField;
    cdsAcessCODCOLIGADA: TSmallintField;
    cdsAcessIDCRMPERFIL: TIntegerField;
    cdsAcessNOME: TStringField;
    cdsAcessSELECIONADO: TStringField;
    sqlAcessCODPERFIL: TStringField;
    cdsAcessCODPERFIL: TStringField;
    sqlAcessosCODPERFIL: TStringField;
    cdsAcessosCODPERFIL: TStringField;
    procedure cdsAcessNewRecord(DataSet: TDataSet);
    procedure cdsUsuAfterScroll(DataSet: TDataSet);
    procedure cdsAcessBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmAcessos: TdmAcessos;

implementation

uses udmPrincipal, untFuncoes,untCadAcessos;

{$R *.dfm}

procedure TdmAcessos.cdsAcessBeforePost(DataSet: TDataSet);
var
  txt :string;
begin
  Try
    if cdsAcessSELECIONADO.AsString = 'S' then
      txt := 'INSERT INTO CRMACESSO(CODCOLIGADA, '+
                                  'IDCRMUSUARIO, '+
                                  'IDCRMPERFIL) '+
                         'VALUES('+inttostr(fGetColigada)+','+
                                   dmAcessos.cdsUsu.FieldByName('IDCRMUSUARIO').AsString+','+
                                   dmAcessos.cdsAcessIDCRMPERFIL.AsString+')'
    else
      txt := 'delete '+
               'from CRMACESSO '+
              'where CODCOLIGADA = '+inttostr(fGetColigada)+' '+
                'and IDCRMUSUARIO = '+dmAcessos.cdsUsu.FieldByName('IDCRMUSUARIO').AsString+' '+
                'and IDCRMPERFIL = '+dmAcessos.cdsAcessIDCRMPERFIL.AsString;
    //
    pExec(txt);
  Except
  End;
end;

procedure TdmAcessos.cdsAcessNewRecord(DataSet: TDataSet);
begin
  cdsAcess.FieldByName('CODCOLIGADA').AsInteger := fGetColigada;
  cdsAcess.FieldByName('IDCRMUSUARIO').AsInteger := fGetUsuario;
end;

procedure TdmAcessos.cdsUsuAfterScroll(DataSet: TDataSet);
begin
  cdsAcess.Close;
  sqlAcess.ParamByName('PCOLIG').AsInteger := dmprincipal.cdsEmpresa.FieldByName('CODCOLIGADA').AsInteger;
  sqlAcess.Params.ParamByName('PUSU').AsInteger := dmAcessos.cdsUsu.FieldByName('IDCRMUSUARIO').AsInteger;
  cdsAcess.Open;
end;

end.
