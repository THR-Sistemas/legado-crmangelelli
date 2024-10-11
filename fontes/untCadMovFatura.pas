unit untCadMovFatura;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, dxSkinsCore, dxSkiniMaginary, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, Data.DB, cxDBData, cxContainer,
  Vcl.DBCtrls, cxGroupBox, cxRadioGroup, cxDBEdit, JvExMask, JvToolEdit,
  JvDBControls, Vcl.Mask, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxCheckBox,SQLExpr,DBXCommon,
  cxDBLookupComboBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxNavigator;

type
  TfrmCadMovFatura = class(TfrmBaseCad)
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    gbitens: TGroupBox;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1NSEQITMMOV: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGOPRD: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGrid1DBTableView1CODUND: TcxGridDBColumn;
    cxGrid1DBTableView1QUANTIDADE: TcxGridDBColumn;
    cxGrid1DBTableView1PRECOUNITARIO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORTOTALITEM: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    Panel5: TPanel;
    PageControl3: TPageControl;
    TabSheet2: TTabSheet;
    Panel3: TPanel;
    Panel7: TPanel;
    GroupBox3: TGroupBox;
    DBText9: TDBText;
    GroupBox4: TGroupBox;
    lblCondPag: TLabel;
    lblForn: TLabel;
    DBEdt_CodCPG: TDBEdit;
    DBEdtCondPag_Nome: TDBEdit;
    DBEdtCli_Nome: TDBEdit;
    DBedt_CodCFO: TDBEdit;
    GroupBox5: TGroupBox;
    cxDBRadioGroup1: TcxDBRadioGroup;
    TabSheet3: TTabSheet;
    cxGrid1DBTableView1SEL: TcxGridDBColumn;
    cxGrid1DBTableView1QTDEFATURAR: TcxGridDBColumn;
    gbadicionais: TGroupBox;
    GroupBox6: TGroupBox;
    DBText10: TDBText;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    DBText1: TDBText;
    Label5: TLabel;
    DBText3: TDBText;
    Label6: TLabel;
    dbtxtSerie: TDBText;
    Label17: TLabel;
    dbtxtNumMov: TDBText;
    DBEdtSerie: TDBEdit;
    dbEdtNumMov: TDBEdit;
    GroupBox2: TGroupBox;
    Label7: TLabel;
    DBText5: TDBText;
    Label8: TLabel;
    DBText6: TDBText;
    cxGrid1DBTableView1QUANTIDADEORIGINAL: TcxGridDBColumn;
    cxGrid1DBTableView1CODNAT: TcxGridDBColumn;
    cxGrid1DBTableView1NATUREZA: TcxGridDBColumn;
    btAltColunaPed: TJvXPButton;
    BtnSalvColunaPed: TJvXPButton;
    lblDataEntrega: TLabel;
    dbDataEntrega: TJvDBDateEdit;
    GroupBox7: TGroupBox;
    DBMemo2: TDBMemo;
    gbHistorico: TGroupBox;
    DBMemo1: TDBMemo;
    TabTributos: TTabSheet;
    GroupBox9: TGroupBox;
    lblMensFrete: TLabel;
    lblMensDesconto: TLabel;
    lblMensDespesa: TLabel;
    dblcbMensCodFrete: TcxDBLookupComboBox;
    dblcbMensDescFrete: TcxDBLookupComboBox;
    dblcbMensCodDespesa: TcxDBLookupComboBox;
    dblcbMensDescDespesa: TcxDBLookupComboBox;
    dblcbMensCodDesconto: TcxDBLookupComboBox;
    dblcbMensDescDesconto: TcxDBLookupComboBox;
    GroupBox8: TGroupBox;
    lblFrete: TLabel;
    lblDesconto: TLabel;
    lblDespesa: TLabel;
    lblSeguro: TLabel;
    lblCRTC: TLabel;
    dbedtFrete: TDBEdit;
    dbEdtDespesa: TDBEdit;
    dbEdtSeguro: TDBEdit;
    dbEdtCRTC: TDBEdit;
    dbEdtDesconto: TDBEdit;
    DBText_CGCCFO: TDBText;
    lblCNPJ: TLabel;
    dbDataEmissao: TJvDBDateEdit;
    Label11: TLabel;
    DBEdtTTB5_DESCRICAO: TDBEdit;
    dbedt_CODTB5FAT: TDBEdit;
    Label12: TLabel;
    dbEdt_CodLoc: TDBEdit;
    DBEdt_LocalEst: TDBEdit;
    Label9: TLabel;
    Label13: TLabel;
    dbPrazoEntrega: TDBEdit;
    procedure DBedt_CodCFOExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBEdt_CodCPGExit(Sender: TObject);
    procedure dbEdt_CodLocExit(Sender: TObject);
    procedure btnAddPedClick(Sender: TObject);
    procedure btnEditPedClick(Sender: TObject);
    procedure btnExcluiPedClick(Sender: TObject);
    procedure btAltColunaPedClick(Sender: TObject);
    procedure BtnSalvColunaPedClick(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure dbEdtNumMovExit(Sender: TObject);
    procedure dbedtFreteExit(Sender: TObject);
    procedure dbedt_CODTB5FATExit(Sender: TObject);
  private
    { Private declarations }
  public
     procedure pAbreFormItens;
    procedure pSetaDireitos; override;
    //
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    //--
    Function fValidaCampos :boolean; override;
    Function pGravar:Boolean; override;
    procedure pCancelar; override;
    procedure MontaLayout;
    procedure RecalculaTotal;
    function VerificaNumNota :Boolean;
  end;

var
  frmCadMovFatura: TfrmCadMovFatura;

implementation

uses udmMovFatura,untPrincipal,untFuncoes, untcadItmMovimentos, untColunasGrid,untVisaoMovimentos,
     udmMovimentos,udmPrincipal;

{$R *.dfm}

{ TfrmCadMovFatura }


procedure TfrmCadMovFatura.DBEdt_CodCPGExit(Sender: TObject);
begin
  inherited;
   if TDBEdit(Sender).Modified then
    Pesquisa(dmMovFatura.cdsMov,'TCPG','CODCPG',['CODCPG','CONDPAG'],['CODCPG','NOME'],['Código','Nome'], '', Sender);

  DBEdt_CodCPG.Modified := false;
  DBEdtCondPag_Nome.Modified := false;
end;

procedure TfrmCadMovFatura.dbEdt_CodLocExit(Sender: TObject);
begin
  inherited;
   if TDBEdit(Sender).Modified then
    Pesquisa(dmMovFatura.cdsMov,'TLOC','CODLOC',['CODLOC','LOCALEST'],['CODLOC','NOME'],['Código','Nome'], '', Sender);

  dbEdt_CodLoc.Modified := false;
  DBEdt_LocalEst.Modified := false;
end;

procedure TfrmCadMovFatura.dbedt_CODTB5FATExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmMovimentos.cdsMov,'TTB5','CODTB5FAT',['CODTB5FAT','ROMANEIO'],['CODTB5FAT','DESCRICAO'],['Código','Nome'], ' ', Sender);

  dbedt_CODTB5FAT.Modified := false;
  DBEdtTTB5_DESCRICAO.Modified := false;
end;

procedure TfrmCadMovFatura.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadMovFatura := nil;
  FreeAndNil(dmMovFatura);
end;

procedure TfrmCadMovFatura.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmMovFatura.cdsMov;
  frmVisaoMovimentos.CarregaParametros(dmMovFatura.sCodTmv);
  MontaLayout;
  dmMovFatura.sdsNatureza.Close;
  dmMovFatura.sdsNatureza.DataSet.Params[0].AsInteger := fgetColigada;
  dmMovFatura.sdsNatureza.Open;
end;

procedure TfrmCadMovFatura.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
end;


function TfrmCadMovFatura.fValidaCampos: boolean;
var
  erro :string;
begin
  result := true;
  erro := '';
  if (dbEdt_CodLoc.Text = '') then
    erro := erro + 'Informar o Local de Estoque;'+#13;

  if (DBEdt_CodCPG.Visible) and (DBEdt_CodCPG.Text = '') then
    erro := erro + 'Informar a Condição de Pagamento;'+#13;

  if dbDataEmissao.Date <= 0 then
    erro := erro + 'Informar a Data de Emissão;'+#13;

   if (frmVisaoMovimentos.bEditaNumMov) and (dmMovFatura.cdsMovNUMEROMOV.AsString = '')  then
     erro := erro + 'Informar o Número do Movimento;'+#13;

   if (frmVisaoMovimentos.bEditaSerie) and (dmMovFatura.cdsMovSERIE.AsString = '')  then
     erro := erro + 'Informar a Série;'+#13;

   if (DBedt_CodCFO.Visible) and (DBedt_CodCFO.Text = '') then
     erro := erro + 'Informar o Fornecedor;'+#13;

   if (frmVisaoMovimentos.bEditaEntrega) and (dbDataEntrega.Date <= 0) then
     erro := erro + 'Informar o Data de Entrega;'+#13;

{   if TabCompl.TabVisible then
   begin

    if (dbdtDataEng.Text = '') and (dbdtDataEng.Visible) then
       erro := erro + 'Informar a Data do Engenheiro;'+#13;
   end;
 }


  if (erro <> '') then
  begin
    MessageDlg(Erro+'Corrija os erros acima e tente novamente.', mtInformation, [mbOK], 0);
    result := false;
  end;
end;

procedure TfrmCadMovFatura.MontaLayout;
begin
{  dbedtPrj_Descricao.Visible := (frmVisaoMovimentos.iIntegraSolum = 1) or (frmVisaoMovimentos.iIntegraSolum = 2);

  lblCondPag.Visible := frmVisaoMovimentos.bUtiCondPag;
  DBEdt_CodCPG.Visible := frmVisaoMovimentos.bUtiCondPag;
  DBEdtCondPag_Nome.Visible := frmVisaoMovimentos.bUtiCondPag;

  lblForn.Visible := frmVisaoMovimentos.bEditaForn;
  DBedt_CodCFO.Visible := frmVisaoMovimentos.bEditaForn;
  DBEdtCli_Nome.Visible := frmVisaoMovimentos.bEditaForn;
  lblCNPJ.Visible :=  frmVisaoMovimentos.bEditaForn;
  DbText_CGCCFO.Visible := frmVisaoMovimentos.bEditaForn;
  lblPlanFinanc.Visible :=  frmVisaoMovimentos.bEditaPlanFinanc;
  dbedt_CODTB1FLX.Visible := frmVisaoMovimentos.bEditaPlanFinanc;
  DBEdtFTB1_DESCRICAO.Visible := frmVisaoMovimentos.bEditaPlanFinanc;
  DBEdt_CODCCUSTO.Visible := frmVisaoMovimentos.bEditaCCusto;
  DBEdtCusto_NOME.Visible := frmVisaoMovimentos.bEditaCCusto;
  lblCCusto.Visible := frmVisaoMovimentos.bEditaCCusto;
  dbDataEntrega.Visible := frmVisaoMovimentos.bEditaEntrega;
  lblDataEntrega.Visible := frmVisaoMovimentos.bEditaEntrega;

  // Frete
  lblFrete.Visible := frmVisaoMovimentos.bEditaFrete;
  dbedtFrete.visible := frmVisaoMovimentos.bEditaFrete;
  lblMensFrete.Visible := frmVisaoMovimentos.bEditaFrete;
  dblcbMensCodFrete.Visible := frmVisaoMovimentos.bEditaFrete;
  dblcbMensDescFrete.Visible := frmVisaoMovimentos.bEditaFrete;

  //Desconto
  lblDesconto.Visible := frmVisaoMovimentos.bEditaDesc;
  dbEdtDesconto.visible := frmVisaoMovimentos.bEditaDesc;
  lblMensDesconto.Visible := frmVisaoMovimentos.bEditaDesc;
  dblcbMensCodDesconto.Visible := frmVisaoMovimentos.bEditaDesc;
  dblcbMensDescDesconto.Visible := frmVisaoMovimentos.bEditaDesc;

  //Despesa
  lblDespesa.Visible := frmVisaoMovimentos.bEditaDesp;
  dbEdtDespesa.visible := frmVisaoMovimentos.bEditadesp;
  lblMensDespesa.Visible := frmVisaoMovimentos.bEditadesp;
  dblcbMensCodDespesa.Visible := frmVisaoMovimentos.bEditadesp;
  dblcbMensDescDespesa.Visible := frmVisaoMovimentos.bEditadesp;

  //Seguro
  lblSeguro.Visible := frmVisaoMovimentos.bEditaSeguro;
  dbEdtSeguro.visible := frmVisaoMovimentos.bEditaSeguro;

  //CRTC
  lblCRTC.Visible := frmVisaoMovimentos.bEditaCRTC;
  dbEdtCRTC.visible := frmVisaoMovimentos.bEditaCRTC;

  gbNatureza.Visible := frmVisaoMovimentos.bEditaNatMov;
  dbEdtNumMov.Visible := frmVisaoMovimentos.bEditaNumMov;
  DBEdtSerie.Visible := frmVisaoMovimentos.bEditaSerie;
  TabCompl.TabVisible := frmVisaoMovimentos.bCamposCompl;

  TabTributos.TabVisible := (frmVisaoMovimentos.bEditaFrete) or (frmVisaoMovimentos.bEditaDesc) or
                            (frmVisaoMovimentos.bEditaDesp) or (frmVisaoMovimentos.bEditaSeguro) or
                            (frmVisaoMovimentos.bEditaCRTC);  }
end;

procedure TfrmCadMovFatura.pCancelar;
begin
  inherited;
  with dmMovFatura.cdsMov do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
    close;
end;

procedure TfrmCadMovFatura.pEditar;
begin
  inherited;
  with dmMovFatura.cdsMov do
    if (FieldByName('IDMOV').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadMovFatura.pExcluir;
begin
  inherited;
  with dmMovFatura.cdsMov do
    if (FieldByName('IDMOV').AsInteger > 0) then
    begin
      Delete;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao excluir registro');
    end;
end;


function TfrmCadMovFatura.pGravar: Boolean;
var
 QtdeTotal,TotalMov :Double;
 sSQL :String;
 trans: TDBXTransaction;
 qAux :TSQLQuery;
 I,iSeq :Integer;
 sIdMov :String;



 procedure AtualizaStatus;
 begin
   sSQL := ' SELECT SUM(QUANTIDADE) FROM TITMMOV (NOLOCK) ' +
           ' WHERE IDMOV = ' + sIdMov;

   qAux.SQL.Text := sSQL;
   qAux.Open;

   if qAux.Fields[0].AsFloat = 0 then
   begin
     sSQL :=  '  UPDATE TMOV  SET STATUS = ''F'' ' +
              '  WHERE IDMOV = '  + sIdMov +
              '  AND CODCOLIGADA = ' + IntToStr(fGetColigada);

      SQLExecute(sSQL);
   end
   else
   begin
     sSQL :=  '  UPDATE TMOV  SET STATUS = ''G'' ' +
              '  WHERE IDMOV = '  + sIdMov +
              '  AND CODCOLIGADA = ' + IntToStr(fGetColigada);

     SQLExecute(sSQL);
   end;
 end;

 procedure GravaRelac (IdMovOrig,IdMovDest:Integer);
 var
   IdProcesso :Integer;
 begin
   sSQL := ' SELECT ISNULL(MAX(IDPROCESSO),0) + 1 FROM TMOVRELAC (NOLOCK) ' +
           ' WHERE CODCOLORIGEM = ' + IntToStr(fGetColigada);

   qAux.SQL.Text := sSQL;
   qAux.Open;

   IdProcesso := qAux.Fields[0].AsInteger;


   sSQL := ' INSERT INTO TMOVRELAC (IDMOVORIGEM,CODCOLORIGEM,IDMOVDESTINO,CODCOLDESTINO,TIPORELAC,IDPROCESSO) '  +
           ' VALUES (' + IntToStr(IdMovOrig) + ',' + IntToStr(fGetColigada) + ',' + IntToStr(IdMovDest) + ',' +
             IntToStr(fGetColigada) + ',''P'',' + IntToStr(IdProcesso) + ')';

   SQLExecute(sSQL);
 end;

 procedure GravaItensRelac;
 begin
   With dmMovFatura do
   begin
     cdsItmMov.first;
     while not cdsItmMov.Eof do
     begin
       sSQL := ' INSERT INTO TITMMOVRELAC (IDMOVORIGEM,NSEQITMMOVORIGEM,CODCOLORIGEM,IDMOVDESTINO, ' +
               ' NSEQITMMOVDESTINO,CODCOLDESTINO,QUANTIDADE ) '  +
               ' VALUES (' + cdsItmMovIDMOVOrigem.AsString + ',' + cdsItmMovNSEQORIGEM.AsString + ',' +
               IntToStr(fGetColigada) + ',' + cdsItmMovIDMOV.AsString + ',' + cdsItmMovNSEQITMMOV.AsString + ',' +
               IntToStr(fGetColigada) + ',' + StringReplace(cdsItmMovQUANTIDADE.AsString,',','.',[]) + ')';

       SQLExecute(sSQL);
       cdsItmMov.Next;
     end;
   end;
 end;


begin
  result := false;

  if VerificaNumNota then
  begin

    with dmMovFatura do
    begin
     try
        trans := dmPrincipal.Conn.BeginTransaction(TDBXIsolations.ReadCommitted);
        cdsItmMov.DisableControls;

        if not cdsItmMov.Locate('SEL',1,[]) then
        begin
          Application.MessageBox('Selecione pelo Menos 1 Item para Concluir o Recebimento','CRM',mb_ok + MB_ICONWARNING);
          Abort;
        end;

        cdsItmMov.First;

        iSeq := 1;

        while not cdsItmMov.Eof do
        begin
          QtdeTotal := 0;

          if (cdsItmMovSEL.AsInteger = 1) and (cdsItmMovQTDEFATURAR.AsFloat > 0) then
          begin
            if cdsItmMovIDNAT.IsNull and frmVisaoMovimentos.bEditaNatItm then
            begin
              Application.MessageBox(PWideChar('Item ' + cdsItmMovNSEQITMMOV.AsString + ' sem Natureza.Verifique!!'),'CRM',mb_ok + MB_ICONWARNING);
              Abort;
            end;

            QtdeTotal := cdsItmMovQUANTIDADE.AsFloat - cdsItmMovQTDEFATURAR.AsFloat;
            cdsItmMov.Edit;
            cdsItmMovQUANTIDADE.AsFloat := cdsItmMovQTDEFATURAR.AsFloat;
            cdsItmMovQUANTIDADEARECEBER.AsFloat := cdsItmMovQTDEFATURAR.AsFloat;
            cdsItmMovQUANTIDADETOTAL.AsFloat :=  cdsItmMovQTDEFATURAR.AsFloat;
            cdsItmMovQUANTIDADEORIGINAL.AsFloat :=  cdsItmMovQTDEFATURAR.AsFloat;
            cdsItmMovVALORTOTALITEM.AsFloat := cdsItmMovQTDEFATURAR.AsFloat * cdsItmMovPRECOUNITARIO.AsFloat;
            cdsItmMovNSEQITMMOV.AsInteger := iSeq;

            // Atualiza a quantidade dos Itens do Pedido Original
            sSQL := ' UPDATE TITMMOV SET QUANTIDADE = ' + StringReplace(FloattoStr(QtdeTotal),',','.',[]) +  ',' +
                    ' QUANTIDADEARECEBER = ' +  StringReplace(FloattoStr(QtdeTotal),',','.',[]) + ',' +
                    ' VALORTOTALITEM = ' +   StringReplace(FloattoStr(QtdeTotal * cdsItmMovPRECOUNITARIO.AsFloat ),',','.',[]) +
                    ' WHERE IDMOV = ' + cdsItmMovIdMovOrigem.AsString  + ' AND NSEQITMMOV= ' + cdsItmMovNSEQORIGEM.AsString +
                    ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

            SQLExecute(sSQL);
            TotalMov := QtdeTotal + TotalMov;

            cdsItmMov.Post;
            iSeq := iSeq + 1;
            cdsItmMov.Next;
          end
          else
          begin
            if cdsItmMov.RecNo = cdsItmMov.RecordCount then
            begin
              cdsItmMov.Delete;
              break;
            end
            else
              cdsItmMov.Delete;
          end;
        end;

        cdsMovVALORLIQUIDO.AsFloat := cdsItmMovTOTALITEM.Value;
        cdsMovVALORBRUTO.AsFloat :=   cdsItmMovTOTALITEM.Value;

        RecalculaTotal;

        // Atualiza o Movimento Original
        sSQL := '  UPDATE TMOV  SET VALORLIQUIDO  = (SELECT SUM (VALORTOTALITEM) FROM TITMMOV I ' +
                '  WHERE I.IDMOV = TMOV.IDMOV AND I.CODCOLIGADA = TMOV.CODCOLIGADA), ' +
                '  VALORBRUTO  = (SELECT SUM (VALORTOTALITEM) FROM TITMMOV I  WHERE I.IDMOV = TMOV.IDMOV ' +
                '  AND I.CODCOLIGADA = TMOV.CODCOLIGADA)  WHERE TMOV.IDMOV IN (' + dmMovimentos.sID + ')' +
                '  AND TMOV.CODCOLIGADA = ' + IntToStr(fGetColigada);

        SQLExecute(sSQL);

        sSQL := '  UPDATE TMOV  SET VALOROUTROS = VALORLIQUIDO,VALORBRUTOINTERNO = VALORBRUTO '+
                '  WHERE TMOV.IDMOV IN (' + dmMovimentos.sID + ')' +
                '  AND TMOV.CODCOLIGADA = ' + IntToStr(fGetColigada);

        SQLExecute(sSQL);

        CriaQuery(qAux);


        cdsItmMov.EnableControls;
        cdsMov.Post;

       { if (cdsMov.ApplyUpdates(0) > 0) then
          raise Exception.Create('Erro ao incluir registro');

        if (cdsItmMov.ApplyUpdates(0) > 0) then
          raise Exception.Create('Erro ao incluir os Itens');    }
        cdsMov.ApplyUpdates(0);
        cdsItmMov.ApplyUpdates(0);


        if dmMovFatura.cdsMovHistorico.State in [dsInsert,dsEdit] then
          dmMovFatura.cdsMovHistorico.Post;

      { if (dmMovFatura.cdsMovHistorico.ApplyUpdates(0) > 0) then
          raise Exception.Create('Erro ao incluir Histórico');       }

       dmMovFatura.cdsMovHistorico.ApplyUpdates(0);

       if dmMovFatura.cdsMovCompl.State in [dsInsert,dsEdit] then
         dmMovFatura.cdsMovCompl.Post;

       cdsMovCompl.ApplyUpdates(0);


       if dmMovFatura.cdsItmMovHistorico.State in [dsInsert,dsEdit] then
        dmMovFatura.cdsItmMovHistorico.Post;

       cdsItmMovHistorico.ApplyUpdates(0);


        for I := 1 to Length(dmMovimentos.sID) do
        begin
          if dmMovimentos.sID[i] = ',' then
          begin
            AtualizaStatus;
            GravaRelac(StrToInt(sIdMov),dmMovFatura.cdsMovIDMOV.AsInteger);
            sIdMov := '';
          end
          else
            sIDMov := sIdMov + dmMovimentos.sID[i];

          if i = Length(dmMovimentos.sID)then
          begin
            AtualizaStatus;
            GravaRelac(StrToInt(sIdMov),dmMovFatura.cdsMovIDMOV.AsInteger);
          end
        end;

        GravaItensRelac;


        result := true;
        dmPrincipal.Conn.CommitFreeAndNil(trans);
        Application.MessageBox('Processo realizado com Sucesso !!','CRM',mb_ok + MB_ICONINFORMATION);
        Close;
        frmVisaoMovimentos.btnAtualizarClick(nil);
     Except on e: exception do
     begin
       dmPrincipal.Conn.RollbackFreeAndNil(trans);
       cdsItmMov.EnableControls;
       raise Exception.Create(E.Message);
     end
     end;
    end;
  end;
end;


procedure TfrmCadMovFatura.pRefresh;
var
  chv :Integer;
begin
  inherited;
  with dmMovFatura.cdsMov do
  begin
    chv := FieldByName('IDMOV').AsInteger;
    Close;
    Open;
    Locate('IDMOV', chv, []);
  end;
end;

procedure TfrmCadMovFatura.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A01902.Enabled;
  btnEditar.Enabled := frmprincipal.A01903.Enabled;
  dmMovFatura.dsMov.AutoEdit := frmprincipal.A01903.Enabled;
  btnExcluir.Enabled := frmprincipal.A01904.Enabled;
  btnConfirmar.Enabled := frmprincipal.A01901.Enabled;
end;


procedure TfrmCadMovFatura.RecalculaTotal;
begin
   if dmMovFatura.cdsItmMov.IsEmpty then
    Exit;

   if not (dmMovFatura.cdsMov.State in [dsEdit, dsInsert]) then
    dmMovFatura.cdsMov.Edit;

   dmMovFatura.cdsMovVALORBRUTO.AsFloat := dmMovFatura.cdsItmMovTOTALITEM.Value;
   dmMovFatura.cdsMovVALORLIQUIDO.AsFloat := dmMovFatura.cdsItmMovTOTALITEM.Value - dmMovFatura.cdsMovVALORDESC.AsFloat + (dmMovFatura.cdsMovVALORFRETE.AsFloat + dmMovFatura.cdsMovVALORDESP.AsFloat +
   dmMovFatura.cdsMovVALORSEGURO.AsFloat + dmMovFatura.cdsMovVALOREXTRA2.AsFloat);
   dmMovFatura.cdsMovVALORBRUTOINTERNO.AsFloat := dmMovFatura.cdsMovVALORBRUTO.AsFloat;
   dmMovFatura.cdsMovVALOROUTROS.AsFloat := dmMovFatura.cdsMovVALORBRUTO.AsFloat;
end;

procedure TfrmCadMovFatura.btAltColunaPedClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
  frmColunasGrid.grid := cxGrid1DBTableView1;
  frmColunasGrid.ShowModal;
end;

procedure TfrmCadMovFatura.btnAddPedClick(Sender: TObject);
begin
  inherited;
  if fValidaCampos then
  begin
    pAbreFormItens;
    if dmMovFatura.cdsItmMov.State <> dsBrowse then
      frmCadItmMovimentos.btnCancelarClick(self);
     frmCadItmMovimentos.btnAdicionarClick(self);
  end;
end;

procedure TfrmCadMovFatura.btnEditPedClick(Sender: TObject);
begin
  inherited;
  if not dmMovFatura.cdsItmMov.IsEmpty then
    pAbreFormItens;
end;

procedure TfrmCadMovFatura.btnExcluiPedClick(Sender: TObject);
begin
  inherited;
  with dmMovFatura.cdsItmMov do
  if (FieldByName('IDMOV').AsInteger > 0) then
  begin
    Delete;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao excluir registro')
  end;
end;

procedure TfrmCadMovFatura.BtnSalvColunaPedClick(Sender: TObject);
begin
  inherited;
    SalvarGrid(cxGrid1DBTableView1,self.Name);
end;


procedure TfrmCadMovFatura.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  inherited;
  btnEditPedClick(nil);
end;


procedure TfrmCadMovFatura.dbedtFreteExit(Sender: TObject);
begin
  inherited;
  RecalculaTotal;
end;

procedure TfrmCadMovFatura.dbEdtNumMovExit(Sender: TObject);
begin
  inherited;
   if dbEdtNumMov.field.EditMask <> '' then
    dmMovFatura.cdsMovNUMEROMOV.AsString :=  ZerosEsq(Trim(dbEdtNumMov.Text),Length(dbEdtNumMov.field.EditMask));
end;

procedure TfrmCadMovFatura.DBedt_CodCFOExit(Sender: TObject);
begin
  inherited;
 if TDBEdit(Sender).Modified then
    Pesquisa(dmMovFatura.cdsMov,'FCFO','CODCFO',['CODCFO','CLIENTE','CODCOLCFO','CPF'],['CODCFO','NOME','CODCOLIGADA','CGCCFO'],['Código','Nome','I','CNPJ'], ' AND PAGREC IN (2,3) ', Sender);

  DbEdt_CodCFO.Modified := false;
  DBEdtCli_Nome.Modified := false;
end;



procedure TfrmCadMovFatura.pAbreFormItens;
begin
  if (dmMovFatura.cdsMov.State in [dsInsert, dsEdit]) then
    pGravar;

  if frmCadItmMovimentos <> nil then
  begin
     frmCadItmMovimentos.Show
  end
  else
  begin
    Application.CreateForm(TfrmCadItmMovimentos,  frmCadItmMovimentos);
     frmCadItmMovimentos.Show;
  end;
end;

function TfrmCadMovFatura.VerificaNumNota: Boolean;
var
  qAux :TSQLQuery;
  sSQL :String;
begin
  Result := False;
  CriaQuery(qAux);
  sSQL := ' SELECT IDMOV FROM TMOV WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
          ' AND SERIE = ' + QuotedStr(dmMovFatura.cdsMovSERIE.AsString) +
          ' AND NUMEROMOV = ' + QuotedStr(dmMovFatura.cdsMovNUMEROMOV.AsString);

  if dmMovFatura.cdsMovCODCFOAUX.AsString = '' then
     sSQL := sSQL + ' AND CODCFOAUX = NULL AND CODCOLCFOAUX = NULL '
  else
  begin
    sSQL := sSQL + ' AND CODCFOAUX = ' + QuotedStr(dmMovFatura.cdsMovCODCFOAUX.AsString) +
    ' AND CODCOLCFOAUX = ' + dmMovFatura.cdsMovCODCOLCFOAUX.AsString;
  end;

  qAux.SQL.Text :=  sSQL;
  qAux.Open;

  if not qAux.IsEmpty then
    Application.MessageBox('Número do Movimento já Existente.Verifique!','CRM',mb_ok + MB_ICONWARNING)
  else
    Result := True;

  FreeAndNil(qAux);
end;

end.
