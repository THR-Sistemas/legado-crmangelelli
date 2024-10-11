unit untFiltroTipMov;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseConfirmacao, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  dxSkinsCore, dxSkiniMaginary, cxTextEdit, cxMaskEdit, cxDropDownEdit, SimpleDS,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, dxGDIPlusClasses,SQLExpr,
  JvExControls, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls;

type
  TfrmFiltroTipMov = class(TfrmBaseConfirmacao)
    lcbTipMov: TcxLookupComboBox;
    lcbNomeTipMov: TcxLookupComboBox;
    lcbFilial: TcxLookupComboBox;
    lcbNomeFilial: TcxLookupComboBox;
    Label1: TLabel;
    Label3: TLabel;
    btnOficial: TJvXPButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure lcbNomeFilialPropertiesChange(Sender: TObject);
    procedure lcbTipMovPropertiesEditValueChanged(Sender: TObject);
    procedure lcbNomeTipMovPropertiesEditValueChanged(Sender: TObject);
    procedure lcbFilialPropertiesEditValueChanged(Sender: TObject);
    procedure lcbNomeFilialPropertiesEditValueChanged(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure lcbTipMovClick(Sender: TObject);
    procedure btnOficialClick(Sender: TObject);
  private
    { Private declarations }
    procedure AlteraConexoes(Oficial : boolean);
    procedure AlteraSQL(Oficial : boolean);
  public
    Function fAcaoOk:boolean; override;
    Function fAcaoCancelar:boolean; override;
  end;

var
  frmFiltroTipMov: TfrmFiltroTipMov;

implementation

{$R *.dfm}

uses udmMovimentos,untFuncoes, untVisaoMovimentos, untPrincipal, udmPrincipal;

procedure TfrmFiltroTipMov.AlteraConexoes(Oficial : boolean);
var
  i : integer;
begin
  AlteraSQL(Oficial);
  dmMovimentos.lOficial := Oficial;
  for i := dmMovimentos.ComponentCount -1 downto 0 do
  begin
    if (dmMovimentos.Components[i] is TSQLDataSet) then
    begin
      if oficial then
        (dmMovimentos.Components[i] as TSQLDataSet).SQLConnection := dmPrincipal.Oficial
      else
        (dmMovimentos.Components[i] as TSQLDataSet).SQLConnection := dmPrincipal.Conn;
    end;

    if (dmMovimentos.Components[i] is TSimpleDataSet ) then
    begin
      if oficial then
      begin
        if (dmMovimentos.Components[i] as TSimpleDataSet ).Name <> 'sdsTipMov' then

        (dmMovimentos.Components[i] as TSimpleDataSet ).Connection := dmPrincipal.Oficial
      end
      else
        (dmMovimentos.Components[i] as TSimpleDataSet ).Connection := dmPrincipal.Conn;
    end;

  end;
end;

procedure TfrmFiltroTipMov.btnOficialClick(Sender: TObject);
begin
  AlteraConexoes(true);
  btnConfirmarClick(sender);
end;

function TfrmFiltroTipMov.fAcaoCancelar: boolean;
begin
  result := true;
  frmPrincipal.bFiltroOK := False;
  FreeAndNil(dmMovimentos);
end;

function TfrmFiltroTipMov.fAcaoOk: boolean;
var
  erro, txt :string;
  sCodCCusto,sSQL :string;
  qAux: TSQLQuery;
begin
  result := true;
  erro := '';
//  sCodCcusto := CarregaCCustoUsuario;
  //
  if (lcbtipmov.Text = '') then
    erro := erro + 'Informar o Tipo de Movimento;'+#13;
  if (lcbfilial.Text = '') then
    erro := erro + 'Informar a Filial;'+#13;
  //
  if (erro <> '') then
  begin
    MessageDlg(Erro+'Corrija os erros acima e tente novamente.', mtInformation, [mbOK], 0);
    result := false;
  end
  else
  begin
    dmMovimentos.sqlMov.CommandText := dmMovimentos.sqlPad + ' AND A.CODTMV = ' + QuotedStr(lcbTipMov.Text) +
    ' AND A.CODFILIAL = ' + lcbFilial.Text;

    if sCodCCusto <> '' then
      dmMovimentos.sqlMov.CommandText :=  dmMovimentos.sqlMov.CommandText + ' AND ( A.CODCCUSTO  IN (' + sCodCCusto + ') OR A.CODCCUSTO IS NULL)';

    dmMovimentos.sCodTmv := lcbTipMov.Text;
    dmMovimentos.sCodFilial := lcbFilial.Text;
    frmPrincipal.bFiltroOK := True;
    dmMovimentos.sCodTmvExtra := '';

    CriaQuery(qAux);

    sSQL := ' SELECT VALORSTR FROM MPARAMETRO (NOLOCK) WHERE PARAMETRO = ''NUCLEUSTIPOMOVCOMPRA2'' ' +
            ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) ;

    qAux.Close;
    qAux.SQL.Text := sSQL;
    qAux.Open;

    if not qAux.IsEmpty then
      dmMovimentos.sCodTmvExtra := qAux.Fields[0].AsString;

    FreeAndNil(qAux);
  end;

end;

procedure TfrmFiltroTipMov.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmFiltroTipMov := NIL;
end;

procedure TfrmFiltroTipMov.FormCreate(Sender: TObject);
begin
  inherited;
  if dmMovimentos = nil then
  begin
    Application.CreateForm(TdmMovimentos,dmMovimentos);
    dmMovimentos.lOficial := false;
  end;
end;

procedure TfrmFiltroTipMov.FormShow(Sender: TObject);
begin
  inherited;
  lcbTipMov.SetFocus;
  AlteraConexoes(false);
end;

procedure TfrmFiltroTipMov.lcbFilialPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  lcbNomeFilial.EditValue := lcbFilial.EditValue;
end;

procedure TfrmFiltroTipMov.lcbNomeFilialPropertiesChange(Sender: TObject);
begin
  inherited;
  lcbFilial.EditValue := lcbNomeFilial.EditValue;
end;

procedure TfrmFiltroTipMov.lcbNomeFilialPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  lcbFilial.EditValue := lcbNomeFilial.EditValue;
end;

procedure TfrmFiltroTipMov.lcbNomeTipMovPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  lcbTipMov.EditValue := lcbNomeTipMov.EditValue;
end;

procedure TfrmFiltroTipMov.lcbTipMovClick(Sender: TObject);
begin
  if lcbTipMov.EditValue = '2.1.15' then
    btnOficial.Visible := true
  else
    btnOficial.Visible := false;
end;

procedure TfrmFiltroTipMov.lcbTipMovPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  lcbNomeTipMov.EditValue := lcbTipMov.EditValue;
end;

procedure TfrmFiltroTipMov.AlteraSQL(Oficial: boolean);
begin
  with dmMovimentos do
  begin
    if Oficial then
      sqlMov.CommandText := ' SELECT  A.CODCOLIGADA, A.IDMOV, A.CODFILIAL, A.DATAEMISSAO, A.CODTMV,A.IDNAT,N.CODNAT,N.NOME NATUREZA, '+
                            ' A.CODLOC,L.NOME LOCALEST,A.NUMEROMOV, A.SERIE,A.DATACRIACAO,A.INTEGRAAPLICACAO, A.TIPO, A.STATUS, A.DATASAIDA, '+
                            ' A.DATAMOVIMENTO, A.CODUSUARIO, A.OBSERVACAO,  A.DATACANCELAMENTOMOV, '+
                            ' A.CODCFO, A.CODCOLCFO, A.FRETECIFOUFOB, A.VALORBRUTO,A.VALORBRUTOORIG, A.VALOROUTROS, A.VALORLIQUIDO,A.VALORBRUTOINTERNO, '+
                            ' F.NOME CLIENTE,F.CGCCFO CPF,A.CODMOEVALORLIQUIDO, A.CODTRA,T.NOME TRANSPORTADORA, A.CODCPG,C.NOME CONDPAG, '+
                            ' A.CODTB1FLX,FTB1.DESCRICAO PLANOFINANC,A.CODCCUSTO,GCCUSTO.NOME CCUSTO,CODCOLCFOAUX, CODCFOAUX,DATAENTREGA, '+
                            ' CASE WHEN (SELECT IDMOV FROM TMOVAPROVA WHERE TMOVAPROVA.IDMOV = A.IDMOV AND TMOVAPROVA.CODCOLIGADA = A.CODCOLIGADA) > 0 THEN ''A'' '+
                            ' ELSE ''N'' END APROVACAO, A.USUARIOCRIACAO,VALORFRETE,VALORDESC,VALORDESP,VALORSEGURO,VALOREXTRA2,CODMENDESCONTO,CODMENFRETE,CODMENDESPESA, '+
                            ' A.CODTB5FAT, TTB5.DESCRICAO ROMANEIO, A.PRAZOENTREGA, '+
                            ' 0 INTEGRADO, A.PLACA, A.CODRPR,  F.CAMPOLIVRE CAMINHAO, F.NOMEFANTASIA NOMEFANTASIA '+
                            ' FROM TMOV A '+
                            ' LEFT JOIN FCFO F ON F.CODCOLIGADA = A.CODCOLCFO AND F.CODCFO = A.CODCFO '+
                            ' LEFT JOIN TLOC L ON L.CODLOC = A.CODLOC AND L.CODCOLIGADA = A.CODCOLIGADA AND L.CODFILIAL = A.CODFILIAL '+
                            ' LEFT JOIN TCPG C ON C.CODCPG = A.CODCPG AND C.CODCOLIGADA = A.CODCOLIGADA '+
                            ' LEFT JOIN TTRA T ON T.CODTRA = A.CODTRA AND T.CODCOLIGADA = A.CODCOLIGADA '+
                            ' LEFT JOIN DNATUREZA N ON N.IDNAT = A.IDNAT AND N.CODCOLIGADA = A.CODCOLIGADA '+
                            ' LEFT JOIN FTB1 ON FTB1.CODTB1FLX = A.CODTB1FLX AND FTB1.CODCOLIGADA = A.CODCOLIGADA '+
                            ' LEFT JOIN GCCUSTO ON GCCUSTO.CODCCUSTO = A.CODCCUSTO AND GCCUSTO.CODCOLIGADA = A.CODCOLIGADA '+
                            ' LEFT JOIN TMOVCOMPL CPL ON CPL.IDMOV = A.IDMOV AND CPL.CODCOLIGADA = A.CODCOLIGADA '+
                            ' LEFT JOIN TTB5 ON TTB5.CODCOLIGADA = A.CODCOLIGADA AND TTB5.CODTB5FAT = A.CODTB5FAT '+
                            ' WHERE A.CODCOLIGADA =:CODCOLIGADA '
    else
      sqlMov.CommandText := ' SELECT  A.CODCOLIGADA, A.IDMOV, A.CODFILIAL, A.DATAEMISSAO, A.CODTMV,A.IDNAT,N.CODNAT,N.NOME NATUREZA, '+
                            ' A.CODLOC,L.NOME LOCALEST,A.NUMEROMOV, A.SERIE,A.DATACRIACAO,A.INTEGRAAPLICACAO, A.TIPO, A.STATUS, A.DATASAIDA, '+
                            ' A.DATAMOVIMENTO, A.CODUSUARIO, A.OBSERVACAO,  A.DATACANCELAMENTOMOV, '+
                            ' A.CODCFO, A.CODCOLCFO, A.FRETECIFOUFOB, A.VALORBRUTO,A.VALORBRUTOORIG, A.VALOROUTROS, A.VALORLIQUIDO,A.VALORBRUTOINTERNO, '+
                            ' F.NOME CLIENTE,F.CGCCFO CPF,A.CODMOEVALORLIQUIDO, A.CODTRA,T.NOME TRANSPORTADORA, A.CODCPG,C.NOME CONDPAG, '+
                            ' A.CODTB1FLX,FTB1.DESCRICAO PLANOFINANC,A.CODCCUSTO,GCCUSTO.NOME CCUSTO,CODCOLCFOAUX, CODCFOAUX,DATAENTREGA, '+
                            ' CASE WHEN (SELECT IDMOV FROM TMOVAPROVA WHERE TMOVAPROVA.IDMOV = A.IDMOV AND TMOVAPROVA.CODCOLIGADA = A.CODCOLIGADA) > 0 THEN ''A'' '+
                            ' ELSE ''N'' END APROVACAO, A.USUARIOCRIACAO,VALORFRETE,VALORDESC,VALORDESP,VALORSEGURO,VALOREXTRA2,CODMENDESCONTO,CODMENFRETE,CODMENDESPESA, '+
                            ' A.CODTB5FAT, TTB5.DESCRICAO ROMANEIO, A.PRAZOENTREGA, '+
                            ' CASE WHEN ( '+
                            '			SELECT X.IDMOVORIGEM FROM CRMINTEGRACAO X (NOLOCK) '+
                            '			WHERE X.CODCOLORIGEM = A.CODCOLIGADA AND X.IDMOVORIGEM = A.IDMOV '+
                            ' ) > 0 THEN 1 ELSE 0 END INTEGRADO, A.PLACA, A.CODRPR,  F.CAMPOLIVRE CAMINHAO, F.NOMEFANTASIA NOMEFANTASIA '+
                            ' FROM TMOV A '+
                            ' LEFT JOIN FCFO F ON F.CODCOLIGADA = A.CODCOLCFO AND F.CODCFO = A.CODCFO '+
                            ' LEFT JOIN TLOC L ON L.CODLOC = A.CODLOC AND L.CODCOLIGADA = A.CODCOLIGADA AND L.CODFILIAL = A.CODFILIAL '+
                            ' LEFT JOIN TCPG C ON C.CODCPG = A.CODCPG AND C.CODCOLIGADA = A.CODCOLIGADA '+
                            ' LEFT JOIN TTRA T ON T.CODTRA = A.CODTRA AND T.CODCOLIGADA = A.CODCOLIGADA '+
                            ' LEFT JOIN DNATUREZA N ON N.IDNAT = A.IDNAT AND N.CODCOLIGADA = A.CODCOLIGADA '+
                            ' LEFT JOIN FTB1 ON FTB1.CODTB1FLX = A.CODTB1FLX AND FTB1.CODCOLIGADA = A.CODCOLIGADA '+
                            ' LEFT JOIN GCCUSTO ON GCCUSTO.CODCCUSTO = A.CODCCUSTO AND GCCUSTO.CODCOLIGADA = A.CODCOLIGADA '+
                            ' LEFT JOIN TMOVCOMPL CPL ON CPL.IDMOV = A.IDMOV AND CPL.CODCOLIGADA = A.CODCOLIGADA '+
                            ' LEFT JOIN TTB5 ON TTB5.CODCOLIGADA = A.CODCOLIGADA AND TTB5.CODTB5FAT = A.CODTB5FAT '+
                            ' WHERE A.CODCOLIGADA =:CODCOLIGADA ';

    sqlPad := sqlMov.CommandText;
  end;
end;

end.
