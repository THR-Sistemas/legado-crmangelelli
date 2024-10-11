unit untVisaoMovimentos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkiniMaginary,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  Data.DB, cxDBData, Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ComCtrls, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, JvLabel,
  Vcl.ExtCtrls,SqlExpr, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.Menus,
  cxGridCustomPopupMenu, cxGridPopupMenu,DBXCommon,udmPrincipal, cxImageComboBox,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxSplitter, JvSplitter,
  JvNetscapeSplitter, cxButtons, cxNavigator, JvMenus, Vcl.ImgList;

type
  TfrmVisaoMovimentos = class(TfrmBaseVisao)
    btnReceber: TJvXPButton;
    lcbTipMov: TcxLookupComboBox;
    lcbNomeTipMov: TcxLookupComboBox;
    PopupMenu1: TPopupMenu;
    Rastreamento1: TMenuItem;
    Splitter: TJvNetscapeSplitter;
    Panel5: TPanel;
    Panel4: TPanel;
    JvLabel3: TJvLabel;
    JvXPButton1: TJvXPButton;
    btnCarregaGridItens: TJvXPButton;
    JvXPButton3: TJvXPButton;
    JvXPButton4: TJvXPButton;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1NSEQITMMOV: TcxGridDBColumn;
    cxGridDBTableView1CODIGOPRD: TcxGridDBColumn;
    cxGridDBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGridDBTableView1QUANTIDADE: TcxGridDBColumn;
    cxGridDBTableView1PRECOUNITARIO: TcxGridDBColumn;
    cxGridDBTableView1VALORTOTALITEM: TcxGridDBColumn;
    cxGridDBTableView1CODUND: TcxGridDBColumn;
    cxGridDBTableView1CODCCUSTO: TcxGridDBColumn;
    cxGridDBTableView1CCUSTO: TcxGridDBColumn;
    cxGridDBTableView1DATAEMISSAO: TcxGridDBColumn;
    cxGridDBTableView1DATAENTREGA: TcxGridDBColumn;
    cxGridDBTableView1TAREFA: TcxGridDBColumn;
    cxGridDBTableView1CODNAT: TcxGridDBColumn;
    cxGridDBTableView1NATUREZA: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    btnImprimir: TJvXPButton;
    cxGrid1DBTableView1IDMOV: TcxGridDBColumn;
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1CODFILIAL: TcxGridDBColumn;
    cxGrid1DBTableView1DATAEMISSAO: TcxGridDBColumn;
    cxGrid1DBTableView1CODTMV: TcxGridDBColumn;
    cxGrid1DBTableView1CODLOC: TcxGridDBColumn;
    cxGrid1DBTableView1NUMEROMOV: TcxGridDBColumn;
    cxGrid1DBTableView1SERIE: TcxGridDBColumn;
    cxGrid1DBTableView1DATACRIACAO: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIOCRIACAO: TcxGridDBColumn;
    cxGrid1DBTableView1INTEGRAAPLICACAO: TcxGridDBColumn;
    cxGrid1DBTableView1TIPO: TcxGridDBColumn;
    cxGrid1DBTableView1DATASAIDA: TcxGridDBColumn;
    cxGrid1DBTableView1DATAMOVIMENTO: TcxGridDBColumn;
    cxGrid1DBTableView1CODUSUARIO: TcxGridDBColumn;
    cxGrid1DBTableView1OBSERVACAO: TcxGridDBColumn;
    cxGrid1DBTableView1DATACANCELAMENTOMOV: TcxGridDBColumn;
    cxGrid1DBTableView1CODCFO: TcxGridDBColumn;
    cxGrid1DBTableView1CODCOLCFO: TcxGridDBColumn;
    cxGrid1DBTableView1FRETECIFOUFOB: TcxGridDBColumn;
    cxGrid1DBTableView1VALORBRUTO: TcxGridDBColumn;
    cxGrid1DBTableView1VALOROUTROS: TcxGridDBColumn;
    cxGrid1DBTableView1VALORLIQUIDO: TcxGridDBColumn;
    cxGrid1DBTableView1CLIENTE: TcxGridDBColumn;
    cxGrid1DBTableView1CPF: TcxGridDBColumn;
    cxGrid1DBTableView1CODMOEVALORLIQUIDO: TcxGridDBColumn;
    cxGrid1DBTableView1CODTRA: TcxGridDBColumn;
    cxGrid1DBTableView1CODCPG: TcxGridDBColumn;
    cxGrid1DBTableView1LOCALEST: TcxGridDBColumn;
    cxGrid1DBTableView1CONDPAG: TcxGridDBColumn;
    cxGrid1DBTableView1TRANSPORTADORA: TcxGridDBColumn;
    cxGrid1DBTableView1IDNAT: TcxGridDBColumn;
    cxGrid1DBTableView1CODNAT: TcxGridDBColumn;
    cxGrid1DBTableView1NATUREZA: TcxGridDBColumn;
    cxGrid1DBTableView1VALORBRUTOINTERNO: TcxGridDBColumn;
    cxGrid1DBTableView1CODTB1FLX: TcxGridDBColumn;
    cxGrid1DBTableView1PLANOFINANC: TcxGridDBColumn;
    cxGrid1DBTableView1CODCCUSTO: TcxGridDBColumn;
    cxGrid1DBTableView1CCUSTO: TcxGridDBColumn;
    cxGrid1DBTableView1CODCOLCFOAUX: TcxGridDBColumn;
    cxGrid1DBTableView1CODCFOAUX: TcxGridDBColumn;
    cxGrid1DBTableView1DATAENTREGA: TcxGridDBColumn;
    cxGrid1DBTableView1APROVACAO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORFRETE: TcxGridDBColumn;
    cxGrid1DBTableView1VALORDESC: TcxGridDBColumn;
    cxGrid1DBTableView1VALORDESP: TcxGridDBColumn;
    cxGrid1DBTableView1VALORSEGURO: TcxGridDBColumn;
    cxGrid1DBTableView1VALOREXTRA2: TcxGridDBColumn;
    cxGrid1DBTableView1CODMENDESCONTO: TcxGridDBColumn;
    cxGrid1DBTableView1CODMENFRETE: TcxGridDBColumn;
    cxGrid1DBTableView1CODMENDESPESA: TcxGridDBColumn;
    cxGrid1DBTableView1VALORBRUTOORIG: TcxGridDBColumn;
    btnAlteracaoGlobal: TJvXPButton;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    btnIntegrar: TJvXPButton;
    cxGrid1DBTableView1INTEGRADO: TcxGridDBColumn;
    cxImageList1: TcxImageList;
    btnEstornar: TJvXPButton;
    cxGridDBTableView1QTDUNDPEDIDO: TcxGridDBColumn;
    cxGrid1DBTableView1STATUS: TcxGridDBColumn;
    pnlPesos: TPanel;
    btnEntradaPeso: TJvXPButton;
    btnEntradaCaixa: TJvXPButton;
    cxGrid1DBTableView1CAMINHAO: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn;
    labOficial: TLabel;
    cxGridDBTableView1CODIGOAUXILIAR: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnReceberClick(Sender: TObject);
    procedure lcbTipMovPropertiesEditValueChanged(Sender: TObject);
    procedure lcbNomeTipMovPropertiesEditValueChanged(Sender: TObject);
    procedure Rastreamento1Click(Sender: TObject);
    procedure cxGrid1DBTableView1APROVACAOGetCellHint(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      ACellViewInfo: TcxGridTableDataCellViewInfo; const AMousePos: TPoint;
      var AHintText: TCaption; var AIsHintMultiLine: Boolean;
      var AHintTextRect: TRect);
    procedure JvXPButton4Click(Sender: TObject);
    procedure JvXPButton1Click(Sender: TObject);
    procedure btnCarregaGridItensClick(Sender: TObject);
    procedure JvXPButton3Click(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnAlteracaoGlobalClick(Sender: TObject);
    procedure btnEntradaPesoClick(Sender: TObject);
    procedure btnIntegrarClick(Sender: TObject);
    procedure btnEstornarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnEntradaCaixaClick(Sender: TObject);
  private
    procedure pSetaDireitos; override;
    //
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    //--
    procedure pAbrirTela;
    //--
    procedure pMenuPopup(X, Y : integer; Menu :TPopupMenu);
    function fBuscaSerie(sCodtmv: String; lSegundaBase : boolean = false) : String;
    function fBuscaNumeroMov(sSerie : String; lSegundaBase : boolean = false) : String;
    procedure pInsereTMOV(iIdMov : integer; sNumeroMov, sSerie, sCodtmv: String; lSegundaBase : boolean = false);
    procedure pInsereTMOVHISTORICO(iIdMov : integer; sHistoricoCurto, sHistoricoLongo: String; lSegundaBase : boolean = false);
    procedure pInsereTITMMOV(iIdMov : integer; lSegundaBase : boolean = false);
    procedure pInsereTITMMOVHISTORICO(iIdMov : integer; lSegundaBase : boolean = false);
    procedure pInsereTMOVRELAC(iIdmovOrigem, iIdmovDestino : integer);
    procedure pInsereCRMINTEGRACAO(iIdmovOrigem, iIdMovDestino : integer);
    procedure pAtualizaDados(iIdMov : integer);
    function fTrataTipoCampo(sTipo : String ;sValor: Variant) : String;
    procedure pEstornaIntegracao(iIdmov : integer);
    procedure pCamposOficial;

  public
    iIntegraSolum :Integer;
    bEditaCCustoItem,bEditaNatItm,bEditaNatMov,
    bEditaSerie,bEditaNumMov,bUtiCondPag,
    bAceitaPrcZero,bEditaForn,bCamposCompl,
    bEditaPlanFinanc,bEditaCCusto,bEditaEntrega,
    bEditaDesc,bEditaFrete,bEditaDesp,bEditaSeguro,
    bEditaCRTC,bEditaVencto,bUsaAprovacao,bMaterial,
    bAtendimento,bEntrega,bCorreto,bCargaTranp,
    bAlmoxarife,bDataAlmoxarife,bEngenheiro,bDataEngenheiro :Boolean;
    sTipoItem,sBuscaNumMov :String;
    sNomeRel :String;

    procedure CarregaParametros(CodTmv :String);

  end;

var
  frmVisaoMovimentos: TfrmVisaoMovimentos;

implementation

uses untCadMovimentos, udmMovimentos, untFuncoes, untPrincipal, untFiltroTipMov,untFiltroTipMovFat,untRastreamento,
  untColunasGrid, untSelecionaRelatorio, untAlteracaoGlobal, untCadIntegracaoEntrada, untCadIntegracaoEntradaCaixa,
  udmMovFatura;

{$R *.dfm}

{ TfrmVisaoMovimentos }

procedure TfrmVisaoMovimentos.CarregaParametros(CodTmv :String);
var
  qAux :TSQLQuery;
  sSQL :String;
begin
  CriaQuery(qAux);
  sSQL := ' SELECT ISNULL(VERPRJTRF,0),EDITACCUSTO,EDITANATIT,ISNULL(ACEITAPRECOZERO,0), ' +
          ' USARAPROVACAO FROM TITMTMV WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
          ' AND CODTMV = ' + QuotedStr(CodTmv);

  qAux.SQL.Text := sSQL;
  qAux.Open;


  iIntegraSolum := qAux.Fields[0].AsInteger;
  bEditaCCustoItem := qAux.Fields[1].AsInteger = 1;
  bEditaNatItm := qAux.Fields[2].AsInteger = 2;
  bAceitaPrcZero :=  qAux.Fields[3].AsInteger = 1;
  bUsaAprovacao :=  qAux.Fields[4].AsInteger = 1;


  qAux.Close;
  sSQL := ' SELECT EDICAONATUREZA,EDICAOSERIE,EDICAONUMEROMOV,EDICAOCONDPGTO,' +
          ' TIPOEMITENTE,TIPODESTIN,ISNULL(EDICAOTB1FLXMOV,0),ISNULL(EDITACCUSTO,0),EDICAOENTREGA,' +
          ' ISNULL(EDICAODESCMOV,0),ISNULL(EDICAOFRETE,0),ISNULL(EDICAODESPMOV,0),ISNULL(EDICAOSEGURO,0),ISNULL(EDICAOEXTRA2,0), ' +
          ' ISNULL(TIPOIDENTIFIC,''A''),BUSCARNUMEROMOV FROM TTMV WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
          ' AND CODTMV = ' + QuotedStr(CodTmv);

  qAux.SQL.Text := sSQL;
  qAux.Open;

  bEditaNatMov :=  qAux.Fields[0].AsString = 'E';
  bEditaSerie  :=  qAux.Fields[1].AsString = 'E';
  bEditaNumMov :=  qAux.Fields[2].AsString = 'E';
  bUtiCondPag  :=  qAux.Fields[3].AsString = 'E';
  bEditaForn   := not ((qAux.Fields[4].AsString = 'E') and  (qAux.Fields[5].AsString = 'E'));
  bEditaPlanFinanc :=  qAux.Fields[6].AsInteger = 1;
  bEditaCCusto     :=  qAux.Fields[7].AsInteger = 1;
  bEditaEntrega    := qAux.Fields[8].AsString = 'E';
  bEditaDesc       :=  qAux.Fields[9].AsInteger = 1;
  bEditaFrete := qAux.Fields[10].AsInteger = 1;
  bEditaDesp :=  qAux.Fields[11].AsInteger = 1;
  bEditaSeguro :=  qAux.Fields[12].AsInteger = 1;
  bEditaCRTC :=  qAux.Fields[13].AsInteger = 1;
  sTipoItem :=  qAux.Fields[14].AsString;
  sBuscaNumMov := qAux.Fields[15].AsString;

  CriaQuery(qAux);
  sSQL := ' SELECT EDITARCCOMPLMOVSEPARADO,CAMPOSCOMPLMOVVISIVEIS FROM TTMVEXT WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
          ' AND CODTMV = ' + QuotedStr(CodTmv);

  qAux.SQL.Text := sSQL;
  qAux.Open;

  bCamposCompl :=  qAux.Fields[0].AsInteger = 1;
  bEditaVencto := EstaContido('VENCTO',qAux.Fields[1].AsString);
  bMaterial :=  EstaContido('TMATERIAL',qAux.Fields[1].AsString);
  bAtendimento := EstaContido('TATENDIMENTO',qAux.Fields[1].AsString);
  bEntrega :=  EstaContido('TPONTUALIDADE',qAux.Fields[1].AsString);
  bCorreto :=  EstaContido('TCORRETONFS',qAux.Fields[1].AsString);
  bCargaTranp := EstaContido('TCARGAETRANSPORTE',qAux.Fields[1].AsString);
  bAlmoxarife := EstaContido('ALMOXARIFE',qAux.Fields[1].AsString);
  bDataAlmoxarife := EstaContido('DATAALMOX',qAux.Fields[1].AsString);
  bEngenheiro := EstaContido('ENGENHEIRO',qAux.Fields[1].AsString);
  bDataEngenheiro := EstaContido('DATAENGEN',qAux.Fields[1].AsString);


  FreeAndNil(qAux);
end;

procedure TfrmVisaoMovimentos.cxGrid1DBTableView1APROVACAOGetCellHint(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  ACellViewInfo: TcxGridTableDataCellViewInfo; const AMousePos: TPoint;
  var AHintText: TCaption; var AIsHintMultiLine: Boolean;
  var AHintTextRect: TRect);
begin
  inherited;
  AHintText := VarToStr(ARecord.DisplayTexts[Sender.Index]);
  AIsHintMultiLine := True;
end;

procedure TfrmVisaoMovimentos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if frmCadMovimentos <> nil then
    frmCadMovimentos.Close;
  frmVisaoMovimentos := nil;
  FreeAndNil(dmmovimentos);
end;

procedure TfrmVisaoMovimentos.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmMovimentos.cdsMov;
  sqlPad := dmMovimentos.sqlMov;
  Tabela := 'TMOV';
end;

procedure TfrmVisaoMovimentos.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
    btnAdicionarClick(sender);

  if Key =  VK_F2 then
    btnEntradaPesoClick(sender);

  if Key =  VK_F3 then
    btnEntradaCaixaClick(sender);
end;

procedure TfrmVisaoMovimentos.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  lcbTipMov.EditValue := dmMovimentos.sCodTmv;
  btnCarregaGridItensClick(nil);
  cxGrid1DBTableView1APROVACAO.Visible := bUsaAprovacao;
  pCamposOficial;
end;


function TfrmVisaoMovimentos.fTrataTipoCampo(sTipo : String ;sValor: Variant): String;
begin
  if sValor = null then
    sValor := 'NULL'
  // numeric
  else if sTipo = 'FMTBcdField' then
  begin
    sValor := StringReplace(sValor, '.', '', [rfReplaceAll, rfIgnoreCase]);
    sValor := StringReplace(sValor, ',', '.', [rfReplaceAll, rfIgnoreCase]);
  end
  // datetime
  else if sTipo = 'SQLTimeStamp' then
    sValor := QuotedStr(FormatDateTime('MM/DD/YYYY', sValor))
  // varchar
  else if sTipo = 'String' then
    sValor := QuotedStr(sValor);

  result := sValor;
end;

procedure TfrmVisaoMovimentos.JvXPButton1Click(Sender: TObject);
begin
  inherited;
  SalvarGrid(cxGridDBTableView1,self.Name);
end;

procedure TfrmVisaoMovimentos.btnIntegrarClick(Sender: TObject);
var
  chv, i, iIdmov: integer;
  sCodtmv, sSQL, sSerie, sNumeroMov, sAliasBase, sErro : String;
  qAux, qryQtde : TSQLQuery;
  sPeso, sQtde : String;
begin
  dmMovimentos.sID := '';

  if Application.MessageBox(PWideChar('Confirma a integração dos Movimentos Selecionados ?'),'CRM',mb_yesno + MB_ICONQUESTION) = idyes then
  begin
    if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
    begin
      Application.MessageBox('Não Existem Registros Selecionados.', 'CRMi', MB_ICONWARNING or MB_OK);
      Exit;
    end;

    sErro := '';

    for i:= 0 to cxGrid1DBTableView1.DataController.GetSelectedCount - 1 do
    begin
      chv :=cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
      dmMovimentos.cdsMov.Locate('IDMOV',chv,[]);

      if (dmMovimentos.cdsMovSTATUS.AsString <> 'A') and (dmMovimentos.cdsMovSTATUS.AsString <> 'G') then
      begin
        Application.MessageBox(PWideChar('Status do Movimento ' + dmMovimentos.cdsMovNUMEROMOV.AsString +  ' Inválido para Integração !!'),'CRM',mb_ok + MB_ICONWARNING);
        if sErro = '' then
          sErro := dmMovimentos.cdsMovNUMEROMOV.AsString
        else
          sErro := sErro +', '+ dmMovimentos.cdsMovNUMEROMOV.AsString;
        Continue;
      end;

      if (dmMovimentos.cdsMovCODTMV.AsString <> '2.1.15') then
      begin
        Application.MessageBox(PWideChar('Status do Movimento ' + dmMovimentos.cdsMovNUMEROMOV.AsString +  ' Inválido para Integração !!'),'CRM',mb_ok + MB_ICONWARNING);
        if sErro = '' then
          sErro := dmMovimentos.cdsMovNUMEROMOV.AsString
        else
          sErro := sErro +', '+ dmMovimentos.cdsMovNUMEROMOV.AsString;
        Continue;
      end;

      if (dmMovimentos.cdsMovINTEGRADO.AsInteger > 0) then
      begin
        Application.MessageBox(PWideChar('Status do Movimento ' + dmMovimentos.cdsMovNUMEROMOV.AsString +  ' Inválido para Integração !!'),'CRM',mb_ok + MB_ICONWARNING);
        if sErro = '' then
          sErro := dmMovimentos.cdsMovNUMEROMOV.AsString
        else
          sErro := sErro +', '+ dmMovimentos.cdsMovNUMEROMOV.AsString;
        Continue;
      end;

      sSerie := '';
      sNumeroMov := '';
      sCodtmv := dmMovimentos.cdsMovCODTMV.AsString;

      if sCodtmv <> '' then
      begin
        sSerie := fBuscaSerie(sCodtmv, true);
        sNumeroMov := fBuscaNumeroMov(sSerie, true);
        iIdmov := GeraCodigo('IDMOV', 'T', fGetColigada, true);

        //alimentando TMOV
        pInsereTMOV(iIdmov, sNumeroMov, sSerie, sCodtmv, true);
        //alimentando TMOVHISTORICO
        pInsereTMOVHISTORICO(iIdmov, '',dmMovimentos.cdsMovHistoricoHISTORICOLONGO.AsString, true);
        //alimentando TITMMOV
        pInsereTITMMOV(iIdmov, true);
        //alimentando TITMMOVHISTORICO
        pInsereTITMMOVHISTORICO(iIdmov, true);
        //alimentando CRMINTEGRACAO
        pInsereCRMINTEGRACAO(dmMovimentos.cdsMovIDMOV.AsInteger, iIdmov);

        // Trocando as qtdes pelos pesos.
        dmMovimentos.cdsItmMov.First;
        CriaQuery(qryQtde, true);
        while not dmMovimentos.cdsItmMov.Eof do
        begin
          sQtde := StringReplace(dmMovimentos.cdsItmMovQUANTIDADE.AsString, '.', '', [rfReplaceAll, rfIgnoreCase]);
          sQtde := StringReplace(sQtde, ',', '.', [rfReplaceAll, rfIgnoreCase]);

          sPeso := StringReplace(dmMovimentos.cdsItmMovQTDUNDPEDIDO.AsString, '.', '', [rfReplaceAll, rfIgnoreCase]);
          sPeso := StringReplace(sPeso, ',', '.', [rfReplaceAll, rfIgnoreCase]);

          if (sQtde <> '') and (sPeso <> '') then
          begin
            qryQtde.Close;
            qryQtde.SQL.Text := ' UPDATE TITMMOV SET QUANTIDADE='+ sPeso +', '+
                                ' QUANTIDADEARECEBER = '+ sPeso +', '+
                                ' QUANTIDADEORIGINAL = '+ sPeso +', '+
                                ' QUANTIDADETOTAL = '+ sPeso +', '+
                                ' QTDUNDPEDIDO ='+ sQtde +
                                ' WHERE CODCOLIGADA ='+ intToStr(fGetColigada) +
                                ' AND IDMOV ='+ IntToStr(iIdmov) +
                                ' AND NSEQITMMOV ='+ IntToStr(dmMovimentos.cdsItmMovNSEQITMMOV.AsInteger);
            try
              qryQtde.ExecSQL();
            except
             on E: Exception do ShowMessage(E.Message);
            end;
          end;
          dmMovimentos.cdsItmMov.Next;
        end;
        qryQtde.Free;
      end;

    end;

    if sErro = '' then
      ShowMessage('Movimentos integrados com sucesso!')
    else
      Application.MessageBox(PWideChar('Os Movimentos ' + sErro +  ' não foram integrados !'),'CRM',mb_ok + MB_ICONWARNING);
  end;
  pRefresh;
end;

procedure TfrmVisaoMovimentos.btnAlteracaoGlobalClick(Sender: TObject);
begin
  if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
  begin
    Application.MessageBox('Não Existem Registros Selecionados.', 'CRMi', MB_ICONWARNING or MB_OK);
    Exit;
  end;

  Application.CreateForm(TfrmAlteracaoGlobal, frmAlteracaoGlobal);
  frmAlteracaoGlobal.ShowModal;
end;

procedure TfrmVisaoMovimentos.btnImprimirClick(Sender: TObject);
var
   sID,sSQL :String;
   i,chv :Integer;
   sCodCCusto :String;
   qAux :TSQLQUery;

begin
  inherited;
  if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
  begin
    Application.MessageBox('Não Existem Registros Selecionados.', 'CRMi', MB_ICONWARNING or MB_OK);
    Exit;
  end;

  sCodCCusto := '';

  CriaQuery(qAux);

  for i:= 0 to cxGrid1DBTableView1.DataController.GetSelectedCount - 1 do
  begin
    chv :=cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
    dmMovimentos.cdsMov.Locate('IDMOV',chv,[]);

    sSQL := ' SELECT IDMOV FROM TMOVCOMPL (NOLOCK) WHERE IDMOV = '+ dmMovimentos.cdsMovIDMOV.AsString +
            ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

    qAux.Close;
    qAux.SQL.Text := sSQL;
    qAux.Open;

    if qAux.IsEmpty then
    begin
      sSQL := ' INSERT INTO TMOVCOMPL (CODCOLIGADA,IDMOV,ROMAIMP) VALUES ' +
              '(' + IntToStr(fGetColigada) + ',' + dmMovimentos.cdsMovIDMOV.AsString + ',0)' ;
      SQLExecute(sSQL);
    end;


    if (sCodCCusto <> '') and (sCodCCUsto <>  dmMovimentos.cdsMovCODCCUSTO.AsString) then
    begin
      Application.MessageBox('Foram Selecionados Movimentos com Centro de Custo diferentes.Verifique!','CRM',mb_ok + mb_iconWarning);
      Abort;
    end;

    sCodCCusto := dmMovimentos.cdsMovCODCCUSTO.AsString;


    if sID <> '' then
      sID := sID + ',';

    sID := sID + INTTOSTR( dmMovimentos.cdsMovIDMOV.AsInteger );
  end;

  sNomeRel := '';

  pAbreCadastro(TfrmSelecionaRelatorio,frmSelecionaRelatorio);

  if sNomeRel <> '' then
    CarregaRelatorio(sNomeRel,['CODCOLIGADA'],[IntToStr(fGetColigada)],sID);


  if sNomeRel = 'Romaneio de Notas Fiscais' then
  begin
    sSQL := ' UPDATE TMOVCOMPL SET ROMAIMP = 1 WHERE IDMOV IN(' + siD + ')'  +
            ' AND CODCOLIGADA = ' + IntToStr(fgetColigada) ;
    SQLExecute(sSQL);
  end;

  if sNomeRel <> '' then
    btnAtualizarClick(nil);
end;

procedure TfrmVisaoMovimentos.btnCarregaGridItensClick(Sender: TObject);
begin
  inherited;
  CarregarGrid(cxGridDBTableView1,self.Name);
end;

procedure TfrmVisaoMovimentos.btnEntradaPesoClick(Sender: TObject);
begin
  Application.CreateForm(TfrmCadIntegracaoEntrada, frmCadIntegracaoEntrada);
  frmCadIntegracaoEntrada.ShowModal;
end;

procedure TfrmVisaoMovimentos.JvXPButton3Click(Sender: TObject);
begin
  inherited;
  CarregarGridPadrao(cxGridDBTableView1);
end;

procedure TfrmVisaoMovimentos.JvXPButton4Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
  frmColunasGrid.grid := cxGridDBTableView1;
  frmColunasGrid.ShowModal;
end;

procedure TfrmVisaoMovimentos.btnEstornarClick(Sender: TObject);
var
  chv, i, iIdmov: integer;
  sCodtmv, sSQL, sSerie, sNumeroMov, sAliasBase, sErro : String;
  qAux : TSQLQuery;
begin
  inherited;
  dmMovimentos.sID := '';

  if Application.MessageBox(PWideChar('Confirma o estorno dos Movimentos Selecionados ?'),'CRM',mb_yesno + MB_ICONQUESTION) = idyes then
  begin
    if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
    begin
      Application.MessageBox('Não Existem Registros Selecionados.', 'CRMi', MB_ICONWARNING or MB_OK);
      Exit;
    end;

    sErro := '';

    for i:= 0 to cxGrid1DBTableView1.DataController.GetSelectedCount - 1 do
    begin
      chv :=cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
      dmMovimentos.cdsMov.Locate('IDMOV',chv,[]);

      if (dmMovimentos.cdsMovINTEGRADO.AsInteger = 0) then
      begin
        Application.MessageBox(PWideChar('Status do Movimento ' + dmMovimentos.cdsMovNUMEROMOV.AsString +  ' Inválido para estorno !!'),'CRM',mb_ok + MB_ICONWARNING);
        if sErro = '' then
          sErro := dmMovimentos.cdsMovNUMEROMOV.AsString
        else
          sErro := sErro +', '+ dmMovimentos.cdsMovNUMEROMOV.AsString;
        Continue;
      end;

      pEstornaIntegracao(dmMovimentos.cdsMovIDMOV.AsInteger);
    end;

    if sErro = '' then
      ShowMessage('Movimentos Estornados com sucesso!')
    else
      Application.MessageBox(PWideChar('Os Movimentos ' + sErro +  ' não foram estornados !'),'CRM',mb_ok + MB_ICONWARNING);
  end;
  pRefresh;
end;

procedure TfrmVisaoMovimentos.btnEntradaCaixaClick(Sender: TObject);
var
  i, chv : integer;
begin
  if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
  begin
    Application.MessageBox('Não Existem Registros Selecionados.', 'CRMi', MB_ICONWARNING or MB_OK);
    Exit;
  end;

  dmMovimentos.cdsSelecionados.CreateDataSet;

  for i:= 0 to cxGrid1DBTableView1.DataController.GetSelectedCount - 1 do
  begin
    chv :=cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
    dmMovimentos.cdsMov.Locate('IDMOV',chv,[]);
    dmMovimentos.cdsSelecionados.Append;
    dmMovimentos.cdsSelecionadosIDMOV.AsInteger := chv;
    dmMovimentos.cdsSelecionados.Post;
  end;

  Application.CreateForm(TfrmCadIntegracaoEntradaCaixa, frmCadIntegracaoEntradaCaixa);
  frmCadIntegracaoEntradaCaixa.ShowModal;
end;

procedure TfrmVisaoMovimentos.btnReceberClick(Sender: TObject);
var
  chv, i, iIdmov: integer;
  sCodtmv, sSQL, sSerie, sNumeroMov, sErro : String;
  qAux : TSQLQuery;

begin
  inherited;
  dmMovimentos.sID := '';

  dmPrincipal.sqlAux1.Close;
  dmPrincipal.sqlAux1.CommandText := ' SELECT CODTMVPED   '+
                                     ' FROM TTMV          '+
                                     ' WHERE CODTMV ='+ QuotedStr(dmMovimentos.sCodTmv) +
                                     ' AND CODCOLIGADA ='+ IntToStr(fGetColigada) ;
  dmPrincipal.sqlAux1.Open;
  if not (dmPrincipal.sqlAux1.IsEmpty) then
    sCodtmv := dmPrincipal.sqlAux1.FieldByName('CODTMVPED').AsString;


  if Application.MessageBox(PWideChar('Confirma o Faturamento dos Movimentos Selecionados ?'),'CRM',mb_yesno + MB_ICONQUESTION) = idyes then
  begin
    if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
    begin
      Application.MessageBox('Não Existem Registros Selecionados.', 'CRMi', MB_ICONWARNING or MB_OK);
      Exit;
    end;

    for i:= 0 to cxGrid1DBTableView1.DataController.GetSelectedCount - 1 do
    begin
      chv :=cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
      dmMovimentos.cdsMov.Locate('IDMOV',chv,[]);

      if (dmMovimentos.cdsMovSTATUS.AsString <> 'A') and (dmMovimentos.cdsMovSTATUS.AsString <> 'G') then
      begin
        Application.MessageBox(PWideChar('Status do Movimento ' + dmMovimentos.cdsMovNUMEROMOV.AsString +  ' Inválido para Faturamento !!'),'CRM',mb_ok + MB_ICONWARNING);
        if sErro = '' then
          sErro := dmMovimentos.cdsMovNUMEROMOV.AsString
        else
          sErro := sErro +', '+ dmMovimentos.cdsMovNUMEROMOV.AsString;
        Continue;
      end;

      sSerie := '';
      sNumeroMov := '';

      if sCodtmv <> '' then
      begin

        sSerie := fBuscaSerie(sCodtmv);
        sNumeroMov := fBuscaNumeroMov(sSerie);
        iIdmov := GeraCodigo('IDMOV', 'T', fGetColigada);

        //alimentando TMOV
        pInsereTMOV(iIdmov, sNumeroMov, sSerie, sCodtmv);
        //alimentando TMOVHISTORICO
        pInsereTMOVHISTORICO(iIdmov, '',dmMovimentos.cdsMovHistoricoHISTORICOLONGO.AsString);
        //alimentando TITMMOV
        pInsereTITMMOV(iIdmov);
        //alimentando TITMMOVHISTORICO
        pInsereTITMMOVHISTORICO(iIdmov);
        //alimentando TMOVRELAC
        pInsereTMOVRELAC(dmMovimentos.cdsMovIDMOV.AsInteger, iIdmov);
        //atualiza Status e quantidades do movimento
        pAtualizaDados(dmMovimentos.cdsMovIDMOV.AsInteger);

      end;

    end;
    if sErro = '' then
      ShowMessage('Movimentos faturados com sucesso!')
    else
      Application.MessageBox(PWideChar('Os Movimentos ' + sErro +  ' não foram faturados !'),'CRM',mb_ok + MB_ICONWARNING);
  end;
  pRefresh;
end;


procedure TfrmVisaoMovimentos.lcbNomeTipMovPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
   lcbTipMov.EditValue := lcbNomeTipMov.EditValue;
end;

procedure TfrmVisaoMovimentos.lcbTipMovPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  lcbNomeTipMov.EditValue := lcbTipMov.EditValue;
  btnAtualizarClick(nil);
  CarregaParametros(dmMovimentos.sCodTmv);
end;

procedure TfrmVisaoMovimentos.pAbrirTela;
begin
  pAbreCadastro(TfrmCadMovimentos,frmCadMovimentos);
end;

procedure TfrmVisaoMovimentos.pAtualizaDados(iIdMov: integer);
var
  qAux : TSQLQuery;
begin
  CriaQuery(qAux);
  qAux.SQL.Text := ' UPDATE TMOV SET STATUS = ''F'' '+
                   ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                   ' AND IDMOV ='+ intToStr(iIdMov);
  try
    qAux.ExecSQL()
  except
   on E: Exception do ShowMessage(E.Message);
  end;


  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Text := ' UPDATE TITMMOV SET QUANTIDADECONCLUIDA = QUANTIDADEORIGINAL '+
                   ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                   ' AND IDMOV ='+ IntToStr(iIdMov);
  try
    qAux.ExecSQL()
  except
   on E: Exception do ShowMessage(E.Message);
  end;

end;

procedure TfrmVisaoMovimentos.pCamposOficial;
begin
  btnReceber.Visible  := not (dmMovimentos.lOficial);
  btnIntegrar.Visible := not (dmMovimentos.lOficial);
  btnEstornar.Visible := not (dmMovimentos.lOficial);
  btnImprimir.Visible := not (dmMovimentos.lOficial);
  labOficial.Visible := (dmMovimentos.lOficial);
  labOficial.Left := 6;
  btnEntradaPeso.Visible := not (dmMovimentos.lOficial);
  btnEntradaCaixa.Visible := not (dmMovimentos.lOficial);
  btnAdicionar.Visible := not (dmMovimentos.lOficial);
end;

function TfrmVisaoMovimentos.fBuscaNumeroMov(sSerie: String; lSegundaBase : boolean = false): String;
var
  qAux : TSQLQuery;
  sSQL : String;
begin
  if (length(sSerie) < 3) then
    sSerie := sSerie +' '+'00000'
  else
    sSerie := sSerie +'00000';

  if frmVisaoMovimentos.sBuscaNumMov = 'F' then
    sSerie := sSerie + dmMovimentos.cdsMovCODFILIAL.AsString
  else
    sSerie := sSerie + '0';

  result := ZerosEsq(inttostr(GeraCodigo(sSerie, 'T', fGetColigada, lSegundaBase)), 6);
end;

function TfrmVisaoMovimentos.fBuscaSerie(sCodtmv: String; lSegundaBase : boolean = false): String;
var
  qAux : TSQLQuery;
  sSQL : String;
begin
  CriaQuery(qAux, lSegundaBase);
  sSQL := ' SELECT DISTINCT SERIE '+
          ' FROM TMOV  '+
          ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
          ' AND CODTMV ='+ QuotedStr(sCodtmv) +
          ' AND SERIE IS NOT NULL ';
  qAux.SQL.Text := sSQL;
  qAux.Open;
  if not qAux.IsEmpty then
    result := qAux.FieldByName('SERIE').AsString
  else
    result := '';
  qAux.Free;
end;

procedure TfrmVisaoMovimentos.pEditar;
begin
  inherited;
  if (dmMovimentos.cdsMov.RecNo <= 0) then
    Exit;

  pAbrirTela;
  pRefresh;
end;

procedure TfrmVisaoMovimentos.pEstornaIntegracao(iIdmov: integer);
var
  qAux, qAux2 :TSQLQuery;
  sSQL, sIdmov :String;
begin
  CriaQuery(qAux2);
  // buscamos o movimento que foi integrado na base oficial
  sSQL := ' SELECT IDMOVDESTINO '+
          ' FROM CRMINTEGRACAO  '+
          ' WHERE CODCOLORIGEM ='+ intToStr(fGetColigada) +
          ' AND IDMOVORIGEM ='+ IntToStr(iIdmov);
  qAux2.SQL.Text := sSQL;
  qAux2.Open;

  if qAux2.FieldByName('IDMOVDESTINO').AsInteger > 0 then
  begin
    sIdmov := qAux2.FieldByName('IDMOVDESTINO').AsString;

    CriaQuery(qAux, true);

    // verificamos se o mesmo não foi faturado para frente.
    qAux.Close;
    sSQL := ' SELECT * FROM TMOVRELAC WHERE CODCOLORIGEM ='+ IntToStr(fGetColigada) +
            ' AND IDMOVORIGEM ='+ sIdmov;
    qAux.SQL.Text := sSQL;
    qAux.Open;
    if qAux.IsEmpty then
    begin

      qAux.Close;
      sSQL := ' DELETE FROM TITMMOVHISTORICO WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
              ' AND IDMOV ='+ sIdmov;
      qAux.SQL.Text := sSQL;
      try
       qAux.ExecSQL();
      Except on e: Exception do
        ShowMessage(e.Message);
      end;

      qAux.Close;
      sSQL := ' DELETE FROM TITMMOV WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
              ' AND IDMOV ='+ sIdmov;
      qAux.SQL.Text := sSQL;
      try
       qAux.ExecSQL();
      Except on e: Exception do
        ShowMessage(e.Message);
      end;

      qAux.Close;
      sSQL := ' DELETE FROM TMOVHISTORICO WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
              ' AND IDMOV ='+ sIdmov;
      qAux.SQL.Text := sSQL;
      try
       qAux.ExecSQL();
      Except on e: Exception do
        ShowMessage(e.Message);
      end;


      qAux.Close;
      sSQL := ' DELETE FROM TMOV WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
              ' AND IDMOV ='+ sIdmov;
      qAux.SQL.Text := sSQL;
      try
       qAux.ExecSQL();
      Except on e: Exception do
        ShowMessage(e.Message);
      end;

      qAux2.Close;
      sSQL := ' DELETE FROM CRMINTEGRACAO WHERE CODCOLDESTINO ='+ IntToStr(fGetColigada) +
              ' AND IDMOVDESTINO ='+ sIdmov;
      qAux2.SQL.Text := sSQL;
      try
       qAux2.ExecSQL();
      Except on e: Exception do
        ShowMessage(e.Message);
      end;
    end;
  end;
  qAux.Free;
  qAux2.Free;
end;

procedure TfrmVisaoMovimentos.pExcluir;
var
  sSQL,sIdMov :String;
  IdMovOrigem,iNSeqOrigem,IdLan,IdNec,IdPedido :Integer;
  trans: TDBXTransaction;
  qAux :TSQLQuery;
begin
  inherited;
  with dmMovimentos.cdsMov do
  begin
    if fieldbyname('STATUS').AsString <> 'A' then
    begin
      Application.MessageBox('Não é Possível Excluir este Movimento. Verifique seu Status !! ','CRM',mb_ok + mb_iconwarning);
      Exit;
    end;


    sIdMov := fieldbyname('IDMOV').AsString;

    CriaQuery(qAux);
    sSQL := ' SELECT IDMOV FROM TCCOTACAOITMMOV WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
    qAux.SQL.Text := sSQL;
    qAux.Open;

    if not qAux.IsEmpty then
    begin
      Application.MessageBox('Movimento esta em Cotação e não pode ser Excluído!','CRM', + mb_ok + mb_iconWarning);
      FreeAndNil(qAux);
      Abort;
    end;


    try
      trans := dmPrincipal.Conn.BeginTransaction(TDBXIsolations.ReadCommitted);

      qAux.Close;
      sSQL :=  ' SELECT IDMOVORIGEM FROM TMOVRELAC WHERE IDMOVDESTINO = ' + sIDMov + ' AND CODCOLDESTINO = ' + IntToStr(fGetColigada);
      qAux.SQL.Text := sSQL;
      qAux.Open;

      if not qAux.IsEmpty then
      begin
        IdMovOrigem := qAux.Fields[0].AsInteger;

        dmMovimentos.cdsItmMov.DisableControls;
        dmMovimentos.cdsItmMov.First;

        while not dmMovimentos.cdsItmMov.Eof do
        begin
          sSQL := ' SELECT NSEQITMMOVORIGEM FROM TITMMOVRELAC WHERE IDMOVDESTINO = ' + sIDMov  +
                  ' AND NSEQITMMOVDESTINO = ' + dmMovimentos.cdsItmMovNSEQITMMOV.AsString  +
                  ' AND CODCOLDESTINO = ' + IntToStr(fGetColigada);

          qAux.Close;
          qAux.SQL.Text := sSQL;
          qAux.Open;

          if not qAux.IsEmpty then
            iNSeqOrigem := qAux.Fields[0].AsInteger;

          sSQl := ' UPDATE TITMMOV SET QUANTIDADEARECEBER = QUANTIDADEARECEBER + ' + StringReplace(dmMovimentos.cdsItmMovQUANTIDADE.AsString,',','.',[]) +
                  ' ,QUANTIDADE = QUANTIDADE + ' + StringReplace(dmMovimentos.cdsItmMovQUANTIDADE.AsString,',','.',[]) +
                  ' WHERE IDMOV = ' + IntToStr(IdMovOrigem) + ' AND NSEQITMMOV = ' + IntToStr(iNSeqOrigem) +
                  ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

          SQLExecute(sSQL);
          dmMovimentos.cdsItmMov.Next;
        end;

        dmMovimentos.cdsItmMov.EnableControls;

        sSQL := ' SELECT IDMOV FROM TITMMOV WHERE (QUANTIDADETOTAL <> QUANTIDADEARECEBER) AND IDMOV = ' + IntToStr(IdMovOrigem)  +
                ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

        qAux.Close;
        qAux.SQL.Text := sSQL;
        qAux.Open;

        if qAux.IsEmpty then
          sSQL := ' UPDATE TMOV SET STATUS = ''A'',VALORBRUTO = VALORBRUTO + ' + Decimal(dmMovimentos.cdsMovVALORBRUTO.AsFloat) +
                  ' ,VALORLIQUIDO = VALORLIQUIDO + ' +  Decimal(dmMovimentos.cdsMovVALORLIQUIDO.AsFloat) +
                  ' ,VALOROUTROS = VALOROUTROS + ' + Decimal(dmMovimentos.cdsMovVALOROUTROS.AsFloat) +
                  ' ,VALORBRUTOINTERNO = VALORBRUTOINTERNO + ' + Decimal(dmMovimentos.cdsMovVALORBRUTOINTERNO.AsFloat) +
                  ' WHERE IDMOV = ' + IntToStr(IdMovOrigem)  +
                  ' AND CODCOLIGADA = ' + IntToStr(fGetColigada)
        else
          sSQL := ' UPDATE TMOV SET STATUS = ''G'',VALORBRUTO = VALORBRUTO + ' + Decimal(dmMovimentos.cdsMovVALORBRUTO.AsFloat) +
                  ' ,VALORLIQUIDO = VALORLIQUIDO + ' +  Decimal(dmMovimentos.cdsMovVALORLIQUIDO.AsFloat) +
                  ' ,VALOROUTROS = VALOROUTROS + ' + Decimal(dmMovimentos.cdsMovVALOROUTROS.AsFloat) +
                  ' ,VALORBRUTOINTERNO = VALORBRUTOINTERNO + ' + Decimal(dmMovimentos.cdsMovVALORBRUTOINTERNO.AsFloat) +
                  ' WHERE IDMOV = ' + IntToStr(IdMovOrigem)  +
                  ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

        SQLExecute(sSQL);
      end;

      // Verifica se tem dados de Inclusao pelo Ressuprimento

      sSQL := ' SELECT IDPEDIDO FROM MNECESSIDADEMAT WHERE IDNECESSIDADE IN (SELECT IDNECESSIDADE FROM MITEMPEDIDOMATERIAL ' +
              ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND IDMOV = ' + sIDMov + ') AND CODCOLIGADA = ' + IntToStr(fGetColigada);

      qAux.Close;
      qAux.SQL.Text := sSQL;
      qAux.Open;

      if not qAux.IsEmpty then
      begin
        IdPedido := qAux.Fields[0].AsInteger;

        sSQL := ' DELETE FROM MITEMPEDIDOMATERIAL WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
        SQLExecute(sSQL);

        sSQL := ' DELETE FROM MNECESSIDADEMAT WHERE IDPEDIDO = ' + IntToStr(IdPedido) + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
        SQLExecute(sSQL);

        sSQL := ' DELETE FROM MPEDIDOMAT WHERE IDPEDIDO = ' + IntToStr(IdPedido) + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
        SQLExecute(sSQL);
      end;

       // Verifica se tem dados de Pedido Extra

      sSQL := ' SELECT IDPEDIDOEXTRA FROM MITEMPEDIDOMATEXTRA ' +
              ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND IDMOV = ' + sIDMov ;

      qAux.Close;
      qAux.SQL.Text := sSQL;
      qAux.Open;

      if not qAux.IsEmpty then
      begin
        IdPedido := qAux.Fields[0].AsInteger;

        sSQL := ' DELETE FROM MITEMPEDIDOMATEXTRA WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
        SQLExecute(sSQL);

        sSQL := ' DELETE FROM MPEDIDOMATEXTRA WHERE IDPEDIDOEXTRA = ' + IntToStr(IdPedido) + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
        SQLExecute(sSQL);
      end;



      sSQL := ' DELETE FROM TMOVCOMPL WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);

      sSQL := ' DELETE FROM TMOVHISTORICO WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);

      sSQL := ' DELETE FROM TITMMOVHISTORICO WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);

      sSQL := ' DELETE FROM TITMMOVCOMPL WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);

      sSQL := ' DELETE FROM TITMMOVRELAC WHERE IDMOVDESTINO = ' + sIDMov + ' AND CODCOLDESTINO = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);

      sSQL := ' DELETE FROM TMOVRELAC WHERE IDMOVDESTINO = ' + sIDMov + ' AND CODCOLDESTINO = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);

      sSQL := ' DELETE FROM TMOVAPROVA WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);

      sSQL := ' DELETE FROM TMOVRATCCU WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);

      sSQL := ' DELETE FROM TITMMOVRATCCU WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);

      sSQL := ' DELETE FROM TMOVFISCAL WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);

      sSQL := ' DELETE FROM TITMMOVFISCAL WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);

      sSQL := ' DELETE FROM TCITMORCAMENTO WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);


      sSQL := ' DELETE FROM TTRBMOV WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);

      sSQL := ' DELETE FROM TTRBITMAGRUPADO WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);


      qAux.Close;
      sSQL := ' SELECT IDLAN FROM FLAN WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
      qAux.SQL.Text := sSQL;
      qAux.Open;

      While not qAux.Eof do
      begin
        IdLan := qAux.fields[0].AsInteger;

        sSQL := ' DELETE FROM FLANCOMPL WHERE IDLAN = ' + IntToStr(IdLan) + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
        SQLExecute(sSQL);

        sSQL := ' DELETE FROM TMOVLAN WHERE IDLAN = ' + IntToStr(IdLan) + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
        SQLExecute(sSQL);

        sSQL := ' DELETE FROM FLANRATCCU WHERE IDLAN = ' + IntToStr(IdLan) + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
        SQLExecute(sSQL);

        sSQL := ' DELETE FROM FLAN WHERE IDLAN = ' + IntToStr(IdLan) + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
        SQLExecute(sSQL);
        qAux.Next;
      end;

      sSQL := ' DELETE FROM TITMMOV WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);

      sSQL := ' DELETE FROM TCTRCMOV WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);

      sSQL := ' DELETE FROM TMOVTRANSP WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);

      sSQL := ' DELETE FROM TNFE WHERE IDMOV = ' + sIDMov + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
      SQLExecute(sSQL);

    Delete;
    ApplyUpdates(0);

    dmPrincipal.Conn.CommitFreeAndNil(trans);
    Except on e: Exception do
    begin
      dmPrincipal.Conn.RollbackFreeAndNil(trans);
      FreeAndNil(qAux);
      raise Exception.Create(E.Message);
    end;
    end;
    btnAtualizarClick(nil);
    FreeAndNil(qAux);
  end;
end;

procedure TfrmVisaoMovimentos.pInsereCRMINTEGRACAO(iIdmovOrigem,
  iIdMovDestino: integer);
var
  qAux : TSQLQuery;
begin
  CriaQuery(qAux);
  qAux.SQL.Text := ' INSERT INTO CRMINTEGRACAO ( '+
                   ' IDMOVORIGEM, CODCOLORIGEM, IDMOVDESTINO, CODCOLDESTINO,  '+
                   ' USUARIOINTEGRACAO , DATAINTEGRACAO) VALUES ( '+
                   intToStr(iIdmovOrigem) +', '+ IntToStr(fGetColigada) +', '+
                   intToStr(iIdmovDestino) +', '+ IntToStr(fGetColigada) +', '+
                   QuotedStr(fGetNomeUsuario) +', '+ QuotedStr(FormatDateTime('MM/DD/YYYY', now)) +')';
  try
    qAux.ExecSQL;
  except
    on E: Exception do ShowMessage(E.Message);
  end;

  qAux.Free;
end;
{
procedure TfrmVisaoMovimentos.pInsereFLAN(iIdmov: integer);
var
  iIdLan :integer;
  sNumeroDocumento, sSQL : String;
  qAux : TSQLQuery;
begin
  CriaQuery(qAux);

  iIdLan := GeraCodigo('IDLAN', 'F', fGetColigada);
  sNumeroDocumento := dmMovimentos.cdsMovNUMEROMOV.AsString +'/01';

  sSQL := ' INSERT INTO FLAN (         '+
          ' CODCOLIGADA,               '+
          ' IDLAN,                     '+
          ' NUMERODOCUMENTO,           '+
          ' NFOUDUP,                   '+
          ' CLASSIFICACAO,             '+
          ' PAGREC,                    '+
          ' STATUSLAN,                 '+
          ' CODAPLICACAO,              '+
          ' IDMOV,                     '+
          ' DATACRIACAO,               '+
          ' DATAVENCIMENTO,            '+
          ' DATAEMISSAO,               '+
          ' DATAPREVBAIXA,             '+
          ' VALORORIGINAL,             '+
          ' CODCOLCFO,                 '+
          ' CODCFO,                    '+
          ' CODCOLCXA,                 '+
          ' CODCXA,                    '+
          ' CODTDO,                    '+
          ' CODFILIAL,                 '+
          ' SERIEDOCUMENTO,            '+
          ' TIPOCONTABILLAN,           '+
          ' CODMOEVALORORIGINAL,       '+
          ' LIBAUTORIZADA,             '+
          ' STATUSEXPORTACAO,          '+
          ' NUMLOTECONTABIL,           '+
          ' STATUSEXTRATO,             '+
          ' CNABACEITE,                '+
          ' CNABSTATUS,                '+
          ' REEMBOLSAVEL,              '+
          ' USUARIO,                   '+
          ' CODRPR,                    '+
          ' BAIXAAUTORIZADA,           '+
          ' TEMCHEQUEPARCIAL,          '+
          ' JAIMPRIMIU,                '+
          ' NUMBLOQUEIOS,              '+
          ' USUARIOCRIACAO,            '+
          ' DATAALTERACAO,             '+
          ' ALTERACAOBLOQUEADA,        '+
          ' APLICFORMULA,              '+
          ' IDHISTORICO,               '+
          ' STATUSDDA,                 '+
          ' BAIXAPENDENTE,             '+
          ' STATUSAVP,                 '+
          ' MODELOCONTABILIZACAO,      '+
          ' MODELOCONTABILIZACAOBAIXA, '+
          ' STATUSORCAMENTO,           '+
          ' MODOCALCULOBX ) VALUES( '+
IntToStr(fGetColigada) +','+   //CODCOLIGADA
IntToStr(iIdlan) +','+         // IDLAN
QuotedStr(sNumeroDocumento) +','+  // NUMERODOCUMENTO
'0, '+ // NFOUDUP
'0, '+ // CLASSIFICACAO
'1, '+ // PAGREC
'0, '+ // STATUSLAN
' ''T'' ,'+ //CODAPLICACAO
dmMovimentos.cdsMovIDMOV.AsString +','+ //IDMOV
QuotedStr(FormatDateTime('MM/DD/YYYY', dmMovimentos.cdsMovDATACRIACAO.AsDateTime)) +','+ //DATACRIACAO
QuotedStr(FormatDateTime('MM/DD/YYYY', dmMovimentos.cdsMovDATAEMISSAO.AsDateTime)) +','+ // DATAVENCIMENTO
QuotedStr(FormatDateTime('MM/DD/YYYY', dmMovimentos.cdsMovDATAEMISSAO.AsDateTime)) +','+ //DATAEMISSAO,
DATAPREVBAIXA,
VALORORIGINAL,
CODCOLCFO,
CODCFO,
CODCOLCXA,
CODCXA,
CODTDO = 'VAL',
CODFILIAL = 9,
SERIEDOCUMENTO = 'POV',
TIPOCONTABILLAN = 0,
CODMOEVALORORIGINAL = 'R$',
LIBAUTORIZADA = 0,
STATUSEXPORTACAO = 0,
NUMLOTECONTABIL = 0,
STATUSEXTRATO = 0,
CNABACEITE = 0,
CNABSTATUS = 0,
REEMBOLSAVEL = 0,
USUARIO,
CODRPR,
BAIXAAUTORIZADA = 1,
TEMCHEQUEPARCIAL = 0,
JAIMPRIMIU = 0,
NUMBLOQUEIOS = 0,
USUARIOCRIACAO,
DATAALTERACAO,
ALTERACAOBLOQUEADA = 0,
APLICFORMULA = 'F',
IDHISTORICO = 15341,
STATUSDDA = 0,
BAIXAPENDENTE = 0,
STATUSAVP = 0,
MODELOCONTABILIZACAO = 0,
MODELOCONTABILIZACAOBAIXA = 0,
STATUSORCAMENTO = 0,
MODOCALCULOBX = 0)
end;                }

procedure TfrmVisaoMovimentos.pInsereTITMMOV(iIdMov: integer; lSegundaBase : boolean = false);
var
  qAux : TSQLQuery;
  sSQL, sCampos, sValores : String;
  i: Integer;

begin
  CriaQuery(qAux, lSegundaBase);

  dmMovimentos.cdsItmMov.First;
  while not dmMovimentos.cdsItmMov.Eof do
  begin
    sSQL := '';
    sCampos := '';
    sValores := '';
    sSQL := 'INSERT INTO TITMMOV (';

    // BUSCAMOS TODOS OS NOMES DOS CAMPOS DO CLIENT.
    for i := 0 to Pred(dmMovimentos.cdsItmMov.FieldCount) do
    begin
      if pfinupdate in dmMovimentos.cdsItmMov.Fields[i].ProviderFlags then
      begin

        if sCampos = '' then
          sCampos := dmMovimentos.cdsItmMov.Fields[i].FieldName
        else
          sCampos := sCampos +', '+ dmMovimentos.cdsItmMov.Fields[i].FieldName;

      end;
    end;

    sSQL := sSQL + sCampos +' ) VALUES (';


    // BUSCAMOS TODOS OS VALORES DO MESMO.
    for i := 0 to Pred(dmMovimentos.cdsItmMov.FieldCount) do
    begin
      if pfinupdate in dmMovimentos.cdsItmMov.Fields[i].ProviderFlags then
      begin

        if dmMovimentos.cdsItmMov.Fields[i].FieldName = 'CODCOLIGADA' then
        begin
          if sValores = '' then
            sValores :=  IntToStr(fGetColigada)
          else
            sValores := sValores +', '+ IntToStr(fGetColigada);
        end

        else if dmMovimentos.cdsItmMov.Fields[i].FieldName = 'IDMOV' then
          sValores := sValores +', '+ IntToStr(iIdmov)

        else
          sValores := sValores +', '+ fTrataTipoCampo(FieldTypeNames[dmMovimentos.cdsItmMov.Fields[i].DataType],
                                       dmMovimentos.cdsItmMov.Fields[i].AsVariant);
      end;
    end;

    if sValores <> '' then
      sSQL := sSQL + sValores + ')';

    qAux.SQL.Text := sSQL;

    try
      qAux.ExecSQL();
    except
     on E: Exception do ShowMessage(E.Message);
    end;

    dmMovimentos.cdsItmMov.Next;
  end;

  qAux.Free;
end;

procedure TfrmVisaoMovimentos.pInsereTITMMOVHISTORICO(iIdMov: integer; lSegundaBase : boolean = false);
var
  qAux : TSQLQuery;
begin
  CriaQuery(qAux, lSegundaBase);

  dmMovimentos.cdsItmMov.First;

  while not dmMovimentos.cdsItmMov.Eof do
  begin

    if not (dmMovimentos.cdsItmMovHistorico.IsEmpty) then
    begin
      qAux.SQL.Text := ' INSERT INTO TITMMOVHISTORICO ( '+
                       ' CODCOLIGADA, IDMOV, NSEQITMMOV, HISTORICOLONGO, '+
                       ' RECCREATEDBY, RECCREATEDON, RECMODIFIEDBY, RECMODIFIEDON ) '+
                       ' VALUES ('+ intToStr(fGetColigada) +', '+ intToStr(iIdMov) +', '+
                       dmMovimentos.cdsItmMovNSEQITMMOV.asString +', '+
                       QuotedStr(dmMovimentos.cdsItmMovHistoricoHISTORICOLONGO.AsString) +', '+
                       QuotedStr(fGetNomeUsuario) +', '+ QuotedStr(FormatDateTime('MM/DD/YYYY', Date)) +', '+
                       QuotedStr(fGetNomeUsuario) +', '+ QuotedStr(FormatDateTime('MM/DD/YYYY', Date)) +')';

      try
        qAux.ExecSQL;
      except
        on E: Exception do ShowMessage(E.Message);
      end;

    end;

    dmMovimentos.cdsItmMov.Next;
  end;
  qAux.Free;
end;

procedure TfrmVisaoMovimentos.pInsereTMOV(iIdMov: integer; sNumeroMov,
  sSerie, sCodtmv: String; lSegundaBase : boolean = false);
var
  qAux : TSQLQuery;
  sSQL, sCampos, sValores : String;
  i: Integer;
begin
  CriaQuery(qAux, lSegundaBase);

  sSQL := 'INSERT INTO TMOV (';

  // BUSCAMOS TODOS OS NOMES DOS CAMPOS DO CLIENT.
  for i := 0 to Pred(dmMovimentos.cdsMov.FieldCount) do
  begin
    if pfinupdate in dmMovimentos.cdsMov.Fields[i].ProviderFlags then
    begin

      if sCampos = '' then
        sCampos := dmMovimentos.cdsMov.Fields[i].FieldName
      else
        sCampos := sCampos +', '+ dmMovimentos.cdsMov.Fields[i].FieldName;

    end;
  end;

  if sCampos <> '' then
    sSQL := sSQL + sCampos +') VALUES ( ';

  // BUSCAMOS TODOS OS VALORES DO MESMO.
  for i := 0 to Pred(dmMovimentos.cdsMov.FieldCount) do
  begin
    if pfinupdate in dmMovimentos.cdsMov.Fields[i].ProviderFlags then
    begin

      if dmMovimentos.cdsMov.Fields[i].FieldName = 'CODCOLIGADA' then
      begin
        if sValores = '' then
          sValores :=  IntToStr(fGetColigada)
        else
          sValores := sValores +', '+ IntToStr(fGetColigada);
      end

      else if dmMovimentos.cdsMov.Fields[i].FieldName = 'IDMOV' then
        sValores := sValores +', '+ IntToStr(iIdmov)

      else if dmMovimentos.cdsMov.Fields[i].FieldName = 'SERIE' then
        sValores := sValores +', '+ QuotedStr(sSerie)

      else if dmMovimentos.cdsMov.Fields[i].FieldName = 'NUMEROMOV' then
        sValores := sValores +', '+ QuotedStr(sNumeroMov)

      else if dmMovimentos.cdsMov.Fields[i].FieldName = 'CODTMV' then
        sValores := sValores +', '+ QuotedStr(sCodTmv)

      else
        sValores := sValores +', '+ fTrataTipoCampo(FieldTypeNames[dmMovimentos.cdsMov.Fields[i].DataType],
                                     dmMovimentos.cdsMov.Fields[i].AsVariant);

    end;
  end;

  if sValores <> '' then
    sSQL := sSQL + sValores + ')';

  qAux.SQL.Text := sSQL;

  try
    qAux.ExecSQL();
  except
   on E: Exception do ShowMessage(E.Message);
  end;

  qAux.Free;
  
end;

procedure TfrmVisaoMovimentos.pInsereTMOVHISTORICO(iIdMov: integer; sHistoricoCurto, sHistoricoLongo: String; lSegundaBase : boolean = false);
var
  qAux : TSQLQuery;
begin
  if not (dmMovimentos.cdsMovHistorico.IsEmpty) then
  begin
    CriaQuery(qAux, lSegundaBase);

    qAux.SQL.Text := ' INSERT INTO TMOVHISTORICO ( '+
                     ' CODCOLIGADA, IDMOV, HISTORICOCURTO, HISTORICOLONGO, '+
                     ' RECCREATEDBY, RECCREATEDON, RECMODIFIEDBY, RECMODIFIEDON ) '+
                     ' VALUES ('+ intToStr(fGetColigada) +', '+ intToStr(iIdMov) +', '+
                     QuotedStr(sHistoricoCurto) +', '+ QuotedStr(sHistoricoLongo) +', '+
                     QuotedStr(fGetNomeUsuario) +', '+ QuotedStr(FormatDateTime('MM/DD/YYYY', Date)) +', '+
                     QuotedStr(fGetNomeUsuario) +', '+ QuotedStr(FormatDateTime('MM/DD/YYYY', Date)) +')';

    try
      qAux.ExecSQL;
    except
      on E: Exception do ShowMessage(E.Message);
    end;

    qAux.Free;

  end;

end;

procedure TfrmVisaoMovimentos.pInsereTMOVRELAC(iIdmovOrigem,
  iIdmovDestino: integer);
var
  qAux : TSQLQuery;
begin
  CriaQuery(qAux);
  qAux.SQL.Text := ' INSERT INTO TMOVRELAC ( '+
                   ' IDMOVORIGEM, CODCOLORIGEM, IDMOVDESTINO, CODCOLDESTINO, TIPORELAC, IDPROCESSO, '+
                   ' RECCREATEDBY, RECCREATEDON, RECMODIFIEDBY, RECMODIFIEDON ) VALUES ( '+
                   intToStr(iIdmovOrigem) +', '+ IntToStr(fGetColigada) +', '+
                   intToStr(iIdmovDestino) +', '+ IntToStr(fGetColigada) +', ''P'', 0, '+
                   QuotedStr(fGetNomeUsuario) +', '+ QuotedStr(FormatDateTime('MM/DD/YYYY', Date)) +', '+
                   QuotedStr(fGetNomeUsuario) +', '+ QuotedStr(FormatDateTime('MM/DD/YYYY', Date)) +')';
  try
    qAux.ExecSQL;
  except
    on E: Exception do ShowMessage(E.Message);
  end;

  qAux.Free;
end;

procedure TfrmVisaoMovimentos.pMenuPopup(X, Y: integer; Menu :TPopupMenu);
var
  P1, P2: TPoint;
begin
  P1.X := X;
  P1.Y := Y;
  P2 := ClientToScreen(P1);
  Menu.PopUp(P2.X, P2.Y);
end;

procedure TfrmVisaoMovimentos.pNovo;
begin
  inherited;
  pAbrirTela;
  pRefresh;
end;

procedure TfrmVisaoMovimentos.pRefresh;
var
  chv :Integer;
begin
  inherited;
  chv := -1;
  with dmMovimentos.cdsMov do
  begin
    if Active then
      chv := FieldByName('IDMOV').AsInteger;

    if lcbTipMov.Text <> '' then
    begin
      ScriptPad := StringReplace(ScriptPad,'CODTMV = ' + QuotedStr(dmMovimentos.sCodTmv),'CODTMV = ' + QuotedStr(lcbTipMov.Text),[]);

      if ScriptFiltro <> '' then
      begin
        ScriptFiltro := StringReplace(ScriptFiltro,'CODTMV = ' + QuotedStr(dmMovimentos.sCodTmv),'CODTMV = ' + QuotedStr(lcbTipMov.Text),[]);
        dmMovimentos.sqlMov.CommandText := ScriptFiltro;
      end
      else
       dmMovimentos.sqlMov.CommandText := ScriptPad;


      dmMovimentos.sCodTmv := lcbTipMov.Text;
      dmMovimentos.AplicaMascaraNumMov;
      btnReceber.Enabled := Copy(dmMovimentos.sCodTmv,3,1) = '1';
    end;

    Close;
    Params[0].Value := fGetColigada;
    Open;
    if (chv > -1) then
      Locate('IDMOV', chv, []);
  end;
  pRegistros;
end;

procedure TfrmVisaoMovimentos.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A01902.Enabled;
  btnEditar.Enabled := frmprincipal.A01903.Enabled;
  dmMovimentos.dsMov.AutoEdit := frmprincipal.A01903.Enabled;
  btnExcluir.Enabled := frmprincipal.A01904.Enabled;
  panel1.Enabled := frmprincipal.A01905.Enabled;
  btnImprimir.Enabled := frmPrincipal.A01908.Enabled;
  btnAlteracaoGlobal.Enabled := frmPrincipal.A01909.Enabled;
end;
procedure TfrmVisaoMovimentos.Rastreamento1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmRastreamento,frmrastreamento);
  frmRastreamento.Show;
end;

end.
