unit uInsereMovOperacoesCRM;

interface

uses uInsereMovValoresCRM, uInsereMovItensValoresCRM, uInsereMovRelac, uInsereTitmovRelac, uInsereTtrbMov,
  SqlExpr, SysUtils, StrUtils, TypInfo, System.Variants;

type
  TFieldDesc = record
    FName: String;
    FValue: String;
  end;

type
  TInsereMovOperacoesCRM = class(TObject)
  private
    { Private declarations }
    _Conexao: TSQLConnection;
    _FormatoDateTime: String;
    procedure CarregaValoresDasPropriedades(AObj: TObject;
      out ACampos: String; out AValores: String);
    function CarregaValoresCamposComplementares(ATabela, ACampos: String; AValores: Variant): String;
  public
    { Public declarations }
    constructor Create(const AConexao: TSQLConnection;
      const AFormatoDateTime: String); reintroduce; overload;
    function InsereMov(AInsereMovValoresCRM: TInsereMovValoresCRM): Integer;
    procedure ExcluiMov(AInsereMovValoresCRM: TInsereMovValoresCRM);
    procedure InsereMovCompl(AInsereMovValoresCRM: TInsereMovValoresCRM; ACampos: String; AValores: Variant);
    function InsereItmMov(AInsereMovItensValoresCRM: TInsereMovItensValoresCRM): Integer;
    procedure ExcluiItmMov(AInsereMovItensValoresCRM: TInsereMovItensValoresCRM);
    procedure InsereItmMovCompl(AInsereMovItensValoresCRM: TInsereMovItensValoresCRM; ACampos: String; AValores: Variant);
    procedure InsereTmovRelac(AInsereMovRelac: TInsereMovRelac);
    procedure InsereTitmmovRelac(AInsereTitmovRelac: TInsereTitmovRelac);
    procedure InsereTtrbMov(AInsereTtrbMov: TInsereTtrbMov);
  end;

implementation

uses uUteisInsereMovCRM;

constructor TInsereMovOperacoesCRM.Create(const AConexao: TSQLConnection;
  const AFormatoDateTime: String);
begin
  _Conexao := AConexao;
  _FormatoDateTime := AFormatoDateTime;
end;

procedure TInsereMovOperacoesCRM.ExcluiItmMov(AInsereMovItensValoresCRM: TInsereMovItensValoresCRM);
var
  sComando: String;
  oUteisInsereMovCRM: TUteisInsereMovCRM;
begin
  oUteisInsereMovCRM := TUteisInsereMovCRM.Create(_Conexao);

  sComando := 'DELETE FROM TITMMOVCOMPL WHERE CODCOLIGADA = ' + IntToStr(AInsereMovItensValoresCRM.CODCOLIGADA) + ' AND IDMOV = ' + IntToStr(AInsereMovItensValoresCRM.IDMOV) +
    'AND NSEQITMMOV = ' + IntToStr(AInsereMovItensValoresCRM.NSEQITMMOV);
  oUteisInsereMovCRM.ExecutarComando(sComando);

  sComando := 'DELETE FROM TTRBMOV WHERE CODCOLIGADA = ' + IntToStr(AInsereMovItensValoresCRM.CODCOLIGADA) + ' AND IDMOV = ' + IntToStr(AInsereMovItensValoresCRM.IDMOV) +
    'AND NSEQITMMOV = ' + IntToStr(AInsereMovItensValoresCRM.NSEQITMMOV);
  oUteisInsereMovCRM.ExecutarComando(sComando);

  sComando := 'DELETE FROM TITMMOVHISTORICO WHERE CODCOLIGADA = ' + IntToStr(AInsereMovItensValoresCRM.CODCOLIGADA) + ' AND IDMOV = ' + IntToStr(AInsereMovItensValoresCRM.IDMOV) +
    'AND NSEQITMMOV = ' + IntToStr(AInsereMovItensValoresCRM.NSEQITMMOV);
  oUteisInsereMovCRM.ExecutarComando(sComando);

  sComando := 'DELETE FROM TITMMOV WHERE CODCOLIGADA = ' + IntToStr(AInsereMovItensValoresCRM.CODCOLIGADA) + ' AND IDMOV = ' + IntToStr(AInsereMovItensValoresCRM.IDMOV) +
    'AND NSEQITMMOV = ' + IntToStr(AInsereMovItensValoresCRM.NSEQITMMOV);
  oUteisInsereMovCRM.ExecutarComando(sComando);

  oUteisInsereMovCRM.Free;
end;

procedure TInsereMovOperacoesCRM.ExcluiMov(AInsereMovValoresCRM: TInsereMovValoresCRM);
var
  sComando: String;
  oUteisInsereMovCRM: TUteisInsereMovCRM;
begin
  oUteisInsereMovCRM := TUteisInsereMovCRM.Create(_Conexao);

  sComando := 'DELETE FROM TITMMOVCOMPL WHERE CODCOLIGADA = ' + IntToStr(AInsereMovValoresCRM.CODCOLIGADA) + ' AND IDMOV = ' + IntToStr(AInsereMovValoresCRM.IDMOV);
  oUteisInsereMovCRM.ExecutarComando(sComando);

  sComando := 'DELETE FROM TTRBMOV WHERE CODCOLIGADA = ' + IntToStr(AInsereMovValoresCRM.CODCOLIGADA) + ' AND IDMOV = ' + IntToStr(AInsereMovValoresCRM.IDMOV);
  oUteisInsereMovCRM.ExecutarComando(sComando);

  sComando := 'DELETE FROM TITMMOVHISTORICO WHERE CODCOLIGADA = ' + IntToStr(AInsereMovValoresCRM.CODCOLIGADA) + ' AND IDMOV = ' + IntToStr(AInsereMovValoresCRM.IDMOV);
  oUteisInsereMovCRM.ExecutarComando(sComando);

  sComando := 'DELETE FROM TITMMOV WHERE CODCOLIGADA = ' + IntToStr(AInsereMovValoresCRM.CODCOLIGADA) + ' AND IDMOV = ' + IntToStr(AInsereMovValoresCRM.IDMOV);
  oUteisInsereMovCRM.ExecutarComando(sComando);

  sComando := 'DELETE FROM FLAN WHERE CODCOLIGADA = ' + IntToStr(AInsereMovValoresCRM.CODCOLIGADA) + ' AND IDMOV = ' + IntToStr(AInsereMovValoresCRM.IDMOV);
  oUteisInsereMovCRM.ExecutarComando(sComando);

  sComando := 'DELETE FROM TMOVLAN WHERE CODCOLIGADA = ' + IntToStr(AInsereMovValoresCRM.CODCOLIGADA) + ' AND IDMOV = ' + IntToStr(AInsereMovValoresCRM.IDMOV);
  oUteisInsereMovCRM.ExecutarComando(sComando);

  sComando := 'DELETE FROM TMOVFISCAL WHERE CODCOLIGADA = ' + IntToStr(AInsereMovValoresCRM.CODCOLIGADA) + ' AND IDMOV = ' + IntToStr(AInsereMovValoresCRM.IDMOV);
  oUteisInsereMovCRM.ExecutarComando(sComando);

  sComando := 'DELETE FROM TMOVHISTORICO WHERE CODCOLIGADA = ' + IntToStr(AInsereMovValoresCRM.CODCOLIGADA) + ' AND IDMOV = ' + IntToStr(AInsereMovValoresCRM.IDMOV);
  oUteisInsereMovCRM.ExecutarComando(sComando);

  sComando := 'DELETE FROM TMOVCOMPL WHERE CODCOLIGADA = ' + IntToStr(AInsereMovValoresCRM.CODCOLIGADA) + ' AND IDMOV = ' + IntToStr(AInsereMovValoresCRM.IDMOV);
  oUteisInsereMovCRM.ExecutarComando(sComando);

  sComando := 'DELETE FROM TMOV WHERE CODCOLIGADA = ' + IntToStr(AInsereMovValoresCRM.CODCOLIGADA) + ' AND IDMOV = ' + IntToStr(AInsereMovValoresCRM.IDMOV);
  oUteisInsereMovCRM.ExecutarComando(sComando);

  oUteisInsereMovCRM.Free;
end;

function TInsereMovOperacoesCRM.CarregaValoresCamposComplementares(ATabela, ACampos: String; AValores: Variant): String;
var sComando: string;
    i, j, maxTam: Integer;
    FDesc: Array[0..1000] of TFieldDesc;


  function FormataValor(AIndex: Integer): String;
  var sValor, sAux: String;
  begin

    if AIndex = 0 then
    begin
      sAux := IfThen(FDesc[AIndex].FValue = '''''', 'NULL', IfThen(FDesc[AIndex].FValue = '''', 'NULL', FDesc[AIndex].FValue));

      if (pos('TO_CHAR', sAux) > 0 ) or (pos('TO_DATE', sAux) > 0) then
        sValor := StringReplace(Copy(sValor, 2, Length(sAux) -2), '''''', '''', [rfReplaceAll, rfIgnoreCase])
      else
        sValor := sAux;
    end
    else
    begin
      sAux := ifthen( FDesc[AIndex].FValue='''''','NULL',ifthen( FDesc[AIndex].FValue='''','NULL',FDesc[AIndex].FValue));
      if (pos('TO_CHAR', sAux) > 0 ) or (pos('TO_DATE', sAux) > 0) then
        sValor := StringReplace ( copy (sAux, 2, length(sAux) -2), '''''', '''', [rfReplaceAll, rfIgnoreCase] )
      else
        sValor := sAux;
    end;

    Result := StringRePlace(sValor,',','.',[]);
  end;

begin
  if ACampos <> '' then
    maxTam := 1
  else
    maxTam := 0;

  for i := 1 to Length(ACampos) do
  begin
    if ACampos[i] = ';' then
      inc(maxTam);
  end;

  for i := 0 to maxTam - 1 do
  begin
    if pos(';', ACampos) > 0 then
      j := pos(';', ACampos) - 1
    else
      j := Length(ACampos);

    FDesc[i].FName := Copy(ACampos, 1, j);
    Delete(ACampos, 1, j + 1);

    if VarIsArray(AValores) then
      FDesc[i].FValue := AValores[i]
    else
      FDesc[i].FValue := AValores;
  end;

  sComando := 'UPDATE ' + ATabela + ' SET ';

  for i := 0 to maxTam - 1 do
  begin
    if i = 0 then
      sComando := sComando + FDesc[i].FName + ' = ' + FormataValor(i)
    else
      sComando := sComando + ', ' + FDesc[i].FName + ' = ' + FormataValor(i);
  end;

  Result := sComando;
end;

procedure TInsereMovOperacoesCRM.CarregaValoresDasPropriedades(
  AObj: TObject; out ACampos: String; out AValores: String);

  function EcontrarIndexDaReferencia(
    const ACampo: String): Integer;
  var
    Count, Size, I: Integer;
    List: PPropList;
    PropInfo: PPropInfo;
  begin
    Count := GetPropList(AObj.ClassInfo, tkProperties, nil);
    Size  := Count * SizeOf(Pointer);
    GetMem(List, Size);

    Count := GetPropList(AObj.ClassInfo, tkProperties, List);
    for I := 0 to Count - 1 do
    begin
      PropInfo := List^[I];

      if (PropInfo^.PropType^.Kind in tkProperties) and (PropInfo^.Name = ACampo) then
      begin
        result := I;
        break;
      end;
    end;
  end;

var
  Count, Size, I: Integer;
  List: PPropList;
  PropInfo, PropInfoAux: PPropInfo;
  PropReferencia, sCampos, sValores: String;
begin

  Count := GetPropList(AObj.ClassInfo, tkProperties, nil);
  Size  := Count * SizeOf(Pointer);
  GetMem(List, Size);
  try
    Count := GetPropList(AObj.ClassInfo, tkProperties, List);
    for I := 0 to Count - 1 do
    begin
      PropInfo := List^[I];

      // seleciono apenas os campos que foram preenchidos
      if (PropInfo^.PropType^.Kind in tkProperties) and (Copy(PropInfo^.Name, 1, 2) = 'B_') then
      begin
        if (GetPropValue(AObj, PropInfo^.Name) = True) then
        begin
          PropReferencia := Copy(PropInfo^.Name, 3, Length(PropInfo^.Name));
          PropInfoAux := List^[EcontrarIndexDaReferencia(PropReferencia)];

          // seta os campos
          sCampos := sCampos + PropInfoAux^.Name + ',';

          // formata o comando de acordo com o tipo de campo
          if AnsiUpperCase(PropInfoAux^.PropType^.Name) = 'STRING' then
            sValores := sValores + quotedStr(VarToStr(GetPropValue(AObj, PropInfoAux^.Name))) + ','
          else if AnsiUpperCase(PropInfoAux^.PropType^.Name) = 'TDATETIME' then
            sValores := sValores + quotedStr(FormatDateTime(_FormatoDateTime, GetPropValue(AObj, PropInfoAux^.Name))) + ','
          else if AnsiUpperCase(PropInfoAux^.PropType^.Name) = 'INTEGER' then
            sValores := sValores + VarToStr(GetPropValue(AObj, PropInfoAux^.Name)) + ','
          else
            sValores := sValores + StringReplace(VarToStr(FormatFloat('0.0000', GetPropValue(AObj, PropInfoAux^.Name))), ',','.',[]) + ',';
        end;
      end;

    end;
  finally
    FreeMem(List);
  end;

  ACampos := sCampos;
  AValores := sValores;
end;

function TInsereMovOperacoesCRM.InsereItmMov(AInsereMovItensValoresCRM: TInsereMovItensValoresCRM): Integer;
var
  sSql, sComando, sCampos, sValores, sValorTotal, sOperador: String;
  oUteisInsereMovCRM: TUteisInsereMovCRM;
begin
  oUteisInsereMovCRM := TUteisInsereMovCRM.Create(_Conexao);

  sSql := 'SELECT ISNULL(MAX(NSEQITMMOV) + 1, 1) FROM TITMMOV (NOLOCK) WHERE CODCOLIGADA = ' + IntToStr(AInsereMovItensValoresCRM.CODCOLIGADA) +
    ' AND IDMOV = ' + IntToStr(AInsereMovItensValoresCRM.IDMOV);
  AInsereMovItensValoresCRM.NSEQITMMOV := oUteisInsereMovCRM.RetornaUnicoValor(sSql);
  AInsereMovItensValoresCRM.NUMEROSEQUENCIAL := AInsereMovItensValoresCRM.NSEQITMMOV;

  CarregaValoresDasPropriedades(AInsereMovItensValoresCRM, sCampos, sValores);

  // monto o insert
  sComando := 'INSERT INTO TITMMOV ( ';

  sComando := sComando + Copy(sCampos, 1, Length(sCampos) -1);
  sComando := sComando + ' ) VALUES ( ';

  sComando := sComando + Copy(sValores, 1, Length(sValores) -1);
  sComando := sComando + ' )';
  oUteisInsereMovCRM.ExecutarComando(sComando);


  sComando := 'INSERT INTO TITMMOVCOMPL ( CODCOLIGADA, IDMOV, NSEQITMMOV ) VALUES ( ';
  sComando := sComando + IntToStr(AInsereMovItensValoresCRM.CODCOLIGADA) + ',' + IntToStr(AInsereMovItensValoresCRM.IDMOV) + ',' + IntToStr(AInsereMovItensValoresCRM.NSEQITMMOV) + ' )';
  oUteisInsereMovCRM.ExecutarComando(sComando);


  if (AInsereMovItensValoresCRM.CalcularValoresTMOV) then
  begin
    sComando := 'SELECT SUM(QUANTIDADE * PRECOUNITARIO) FROM TITMMOV (NOLOCK) ' +
      ' WHERE CODCOLIGADA = ' + IntToStr(AInsereMovItensValoresCRM.CODCOLIGADA) +
      '   AND IDMOV = ' + IntToStr(AInsereMovItensValoresCRM.IDMOV);
    sValorTotal := StringReplace(VarToStr(oUteisInsereMovCRM.RetornaUnicoValor(sComando)), ',', '.', []);

    sComando := 'UPDATE TMOV SET VALORBRUTO = ' + sValorTotal + ', VALORLIQUIDO = ' + sValorTotal + ', VALOROUTROS = ' + sValorTotal + ', VALORBRUTOINTERNO = ' + sValorTotal +
      ' WHERE CODCOLIGADA = ' + IntToStr(AInsereMovItensValoresCRM.CODCOLIGADA) +
      '   AND IDMOV = ' + IntToStr(AInsereMovItensValoresCRM.IDMOV);
    oUteisInsereMovCRM.ExecutarComando(sComando);
  end;

  if (AInsereMovItensValoresCRM.AjustarSaldo) then
  begin
    if (AInsereMovItensValoresCRM.AumentarEstoque) then
      sOperador := '+'
    else
      sOperador := '-';


    sSql := 'SELECT 1 FROM TPRDLOC ' +
      ' WHERE CODCOLIGADA = ' + IntToStr(AInsereMovItensValoresCRM.CODCOLIGADA) +
      '  AND CODFILIAL = ' + IntToStr(AInsereMovItensValoresCRM.CODFILIAL) +
      '  AND CODLOC = ' + quotedStr(AInsereMovItensValoresCRM.CODLOC) +
      '  AND IDPRD = ' + IntToStr(AInsereMovItensValoresCRM.IDPRD);
    with oUteisInsereMovCRM.AbreQuery(sSql) do
    begin
      Close;
      Open;

      if IsEmpty then
      begin
        sComando := 'INSERT INTO TPRDLOC ( CODCOLIGADA, CODFILIAL, CODLOC, IDPRD, SALDOFISICO2, SALDOFINANCEIRO2 ) VALUES ( ' +
          IntToStr(AInsereMovItensValoresCRM.CODCOLIGADA) + ',' + IntToStr(AInsereMovItensValoresCRM.CODFILIAL) + ',' +
          quotedStr(AInsereMovItensValoresCRM.CODLOC) + ',' + IntToStr(AInsereMovItensValoresCRM.IDPRD) + ',0,0 )';
        oUteisInsereMovCRM.ExecutarComando(sComando);
      end;

      Close;
      Free;
    end;

    sComando := 'UPDATE TPRDLOC SET SALDOFISICO2 = SALDOFISICO2 ' + sOperador + ' ' + StringReplace(FloatToStr(AInsereMovItensValoresCRM.QUANTIDADE), ',', '.', []) +
      ' WHERE CODCOLIGADA = ' + IntToStr(AInsereMovItensValoresCRM.CODCOLIGADA) +
      '  AND CODFILIAL = ' + IntToStr(AInsereMovItensValoresCRM.CODFILIAL) +
      '  AND CODLOC = ' + quotedStr(AInsereMovItensValoresCRM.CODLOC) +
      '  AND IDPRD = ' + IntToStr(AInsereMovItensValoresCRM.IDPRD);
    oUteisInsereMovCRM.ExecutarComando(sComando);

    sComando := 'UPDATE TPRD SET SALDOGERALFISICO = SALDOGERALFISICO ' + sOperador + ' ' + StringReplace(FloatToStr(AInsereMovItensValoresCRM.QUANTIDADE), ',', '.', []) +
      ', SALDOGERALFINANC = SALDOGERALFINANC ' + sOperador + ' ' + StringReplace(FloatToStr(AInsereMovItensValoresCRM.QUANTIDADE * AInsereMovItensValoresCRM.PRECOUNITARIO), ',', '.', []) +
      ' WHERE CODCOLIGADA = ' + IntToStr(AInsereMovItensValoresCRM.CODCOLIGADA) +
      '  AND IDPRD = ' + IntToStr(AInsereMovItensValoresCRM.IDPRD);
    oUteisInsereMovCRM.ExecutarComando(sComando);
  end;

  result := AInsereMovItensValoresCRM.NSEQITMMOV;

  oUteisInsereMovCRM.Free;
end;

procedure TInsereMovOperacoesCRM.InsereItmMovCompl(AInsereMovItensValoresCRM: TInsereMovItensValoresCRM; ACampos: String;
  AValores: Variant);
var sComando: String;
  oUteisInsereMovCRM: TUteisInsereMovCRM;
begin
  oUteisInsereMovCRM := TUteisInsereMovCRM.Create(_Conexao);

  sComando := CarregaValoresCamposComplementares('TITMMOVCOMPL', ACampos, AValores);
  sComando := sComando + ' WHERE CODCOLIGADA = ' + IntToStr(AInsereMovItensValoresCRM.CODCOLIGADA) + ' AND IDMOV = ' + IntToStr(AInsereMovItensValoresCRM.IDMOV) + ' AND NSEQITMMOV = ' + IntToStr(AInsereMovItensValoresCRM.NSEQITMMOV);
  oUteisInsereMovCRM.ExecutarComando(sComando);

  oUteisInsereMovCRM.Free;
end;

function TInsereMovOperacoesCRM.InsereMov(AInsereMovValoresCRM: TInsereMovValoresCRM): Integer;
var
  sComando, sCampos, sValores, sSql, sMascara, sCodAutoInc, sRetorno,sTipoNumMov: string;
  oUteisInsereMovCRM: TUteisInsereMovCRM;
  i,iLen: Integer;
begin
  oUteisInsereMovCRM := TUteisInsereMovCRM.Create(_Conexao);

  AInsereMovValoresCRM.IDMOV := oUteisInsereMovCRM.RetornaIdentificadorUnico(
    AInsereMovValoresCRM.CODCOLIGADA, 'IDMOV', 'T');

  if (AInsereMovValoresCRM.FNUMEROMOVAUTOMATICO) then
  begin
    sSql := 'SELECT LEN(MASCARANUMEROMOV) FROM TTMV (NOLOCK) WHERE CODCOLIGADA = ' + IntToStr(AInsereMovValoresCRM.CODCOLIGADA) + ' AND CODTMV = ' + quotedStr(AInsereMovValoresCRM.CODTMV);
    iLen := oUteisInsereMovCRM.RetornaUnicoValor(sSql);

    sSql := 'SELECT BUSCARNUMEROMOV FROM TTMV (NOLOCK) WHERE CODCOLIGADA = ' + IntToStr(AInsereMovValoresCRM.CODCOLIGADA) + ' AND CODTMV = ' + quotedStr(AInsereMovValoresCRM.CODTMV);
    sTipoNumMov := oUteisInsereMovCRM.RetornaUnicoValor(sSql);

    for i := 0 to (iLen - 1) do
    begin
      sMascara := sMascara + '0';
    end;

    sCodAutoInc := AInsereMovValoresCRM.SERIE + Copy(sMascara,0,ilen - 1);

    if sTipoNumMov = 'F' then
      sCodAutoInc := sCodAutoInc + IntToStr(AInsereMovValoresCRM.CODFILIAL)
    else
      sCodAutoInc := sCodAutoInc + '0';

    sRetorno := IntToStr(oUteisInsereMovCRM.RetornaIdentificadorUnico(AInsereMovValoresCRM.CODCOLIGADA, sCodAutoInc, 'T'));
    for i := 0 to (Length(sMascara) - Length(sRetorno) - 1) do
    begin
      sRetorno := '0' + sRetorno;
    end;

    AInsereMovValoresCRM.NUMEROMOV := sRetorno;
  end;

  CarregaValoresDasPropriedades(AInsereMovValoresCRM, sCampos, sValores);

  // monto o insert
  sComando := 'INSERT INTO TMOV ( ';

  sComando := sComando + Copy(sCampos, 1, Length(sCampos) -1);
  sComando := sComando + ' ) VALUES ( ';

  sComando := sComando + Copy(sValores, 1, Length(sValores) -1);
  sComando := sComando + ' )';

  oUteisInsereMovCRM.ExecutarComando(sComando);


  sComando := 'INSERT INTO TMOVCOMPL ( CODCOLIGADA, IDMOV ) VALUES ( ';
  sComando := sComando + IntToStr(AInsereMovValoresCRM.CODCOLIGADA) + ',' + IntToStr(AInsereMovValoresCRM.IDMOV) + ' )';
  oUteisInsereMovCRM.ExecutarComando(sComando);

  result := AInsereMovValoresCRM.IDMOV;

  oUteisInsereMovCRM.Free;
end;

procedure TInsereMovOperacoesCRM.InsereMovCompl(AInsereMovValoresCRM: TInsereMovValoresCRM; ACampos: String;
  AValores: Variant);
var sComando: String;
  oUteisInsereMovCRM: TUteisInsereMovCRM;
begin
  oUteisInsereMovCRM := TUteisInsereMovCRM.Create(_Conexao);

  sComando := CarregaValoresCamposComplementares('TMOVCOMPL', ACampos, AValores);
  sComando := sComando + ' WHERE CODCOLIGADA = ' + IntToStr(AInsereMovValoresCRM.CODCOLIGADA) + ' AND IDMOV = ' + IntToStr(AInsereMovValoresCRM.IDMOV);
  oUteisInsereMovCRM.ExecutarComando(sComando);

  oUteisInsereMovCRM.Free;
end;

procedure TInsereMovOperacoesCRM.InsereTmovRelac(
  AInsereMovRelac: TInsereMovRelac);
var
  sComando, sCampos, sValores: string;
  oUteisInsereMovCRM: TUteisInsereMovCRM;
begin
  oUteisInsereMovCRM := TUteisInsereMovCRM.Create(_Conexao);

  CarregaValoresDasPropriedades(AInsereMovRelac, sCampos, sValores);

  // monto o insert
  sComando := 'INSERT INTO TMOVRELAC ( ';

  sComando := sComando + Copy(sCampos, 1, Length(sCampos) -1);
  sComando := sComando + ' ) VALUES ( ';

  sComando := sComando + Copy(sValores, 1, Length(sValores) -1);
  sComando := sComando + ' )';

  oUteisInsereMovCRM.ExecutarComando(sComando);

  oUteisInsereMovCRM.Free;
end;

procedure TInsereMovOperacoesCRM.InsereTtrbMov(
  AInsereTtrbMov: TInsereTtrbMov);
var
  sComando, sCampos, sValores: string;
  oUteisInsereMovCRM: TUteisInsereMovCRM;
begin
  oUteisInsereMovCRM := TUteisInsereMovCRM.Create(_Conexao);

  CarregaValoresDasPropriedades(AInsereTtrbMov, sCampos, sValores);

  // monto o insert
  sComando := 'INSERT INTO TTRBMOV ( ';

  sComando := sComando + Copy(sCampos, 1, Length(sCampos) -1);
  sComando := sComando + ' ) VALUES ( ';

  sComando := sComando + Copy(sValores, 1, Length(sValores) -1);
  sComando := sComando + ' )';

  oUteisInsereMovCRM.ExecutarComando(sComando);

  oUteisInsereMovCRM.Free;
end;

procedure TInsereMovOperacoesCRM.InsereTitmmovRelac(
  AInsereTitmovRelac: TInsereTitmovRelac);
var
  sComando, sCampos, sValores: string;
  oUteisInsereMovCRM: TUteisInsereMovCRM;
begin
  oUteisInsereMovCRM := TUteisInsereMovCRM.Create(_Conexao);

  CarregaValoresDasPropriedades(AInsereTitmovRelac, sCampos, sValores);

  // monto o insert
  sComando := 'INSERT INTO TITMMOVRELAC ( ';

  sComando := sComando + Copy(sCampos, 1, Length(sCampos) -1);
  sComando := sComando + ' ) VALUES ( ';

  sComando := sComando + Copy(sValores, 1, Length(sValores) -1);
  sComando := sComando + ' )';

  oUteisInsereMovCRM.ExecutarComando(sComando);

  oUteisInsereMovCRM.Free;
end;

end.
