unit uUteisInsereMovCRM;

interface

uses SqlExpr, System.Variants, SysUtils;

type
  TUteisInsereMovCRM = class(TObject)
  private
    { Private declarations }
    _Conexao: TSQLConnection;
  public
    constructor Create(const AConexao: TSQLConnection); reintroduce; overload;
    function RetornaIdentificadorUnico(ACodColigada: Integer;
      ACodAutoInc, ACodSistema: String): Integer;
    function RetornaUnicoValor(ASelect: String): Variant;
    function ExecutarComando(AComando: String): Boolean;
    function AbreQuery(const ASql: String): TSQLQuery;
  end;

implementation

function TUteisInsereMovCRM.AbreQuery(const ASql: String): TSQLQuery;
var qSql: TSQLQuery;
begin
  qSql := TSQLQuery.create(nil);
  qSql.SQLConnection := _Conexao;
  qSql.Close;
  qSql.SQL.Text := ASql;
  qSql.Open;

  Result := qSql;
end;

constructor TUteisInsereMovCRM.Create(const AConexao: TSQLConnection);
begin
  _Conexao := AConexao;
end;

function TUteisInsereMovCRM.ExecutarComando(AComando: String): Boolean;
var qExec :TSQLQuery;
begin
  qExec := TSQLQuery.Create(nil);
  qExec.SQLConnection := _Conexao;

  qExec.Close;
  qExec.SQL.Text := AComando;
  Result := qExec.ExecSQL > 0;

  FreeAndNil (qExec);
end;

function TUteisInsereMovCRM.RetornaIdentificadorUnico(
  ACodColigada: Integer; ACodAutoInc, ACodSistema: String): Integer;
var
  sComando: String;
  iId: Integer;
begin
  sComando :=
    'SELECT VALAUTOINC ' +
    '  FROM GAUTOINC (NOLOCK) ' +
    ' WHERE CODCOLIGADA = ' + IntToStr(ACodColigada) +
    '   AND CODSISTEMA = ' + QuotedStr(ACodSistema) +
    ' AND CODAUTOINC = ' + QuotedStr(ACodAutoInc);
  iId := RetornaUnicoValor(sComando) + 1;

  sComando :=
    'UPDATE GAUTOINC SET VALAUTOINC = ' + IntToStr(iId) +
    ' WHERE CODCOLIGADA = ' + IntToStr(ACodColigada) +
    '  AND CODSISTEMA = ' + QuotedStr(ACodSistema) +
    '  AND CODAUTOINC = ' + QuotedStr (ACodAutoInc);
  ExecutarComando(sComando);

  Result := iId;
end;

function TUteisInsereMovCRM.RetornaUnicoValor(ASelect: String): Variant;
var qSelect :TSQLQuery;
begin
  qSelect := TSQLQuery.Create(nil);
  qSelect.SQLConnection := _Conexao;

  qSelect.Close;
  qSelect.SQL.Text := ASelect;
  qSelect.Open;
  Result := qSelect.Fields[0].AsVariant;

  qSelect.Close;
  FreeAndNil(qSelect);
end;

end.
