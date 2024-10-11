unit untCadMovimentos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkiniMaginary, cxStyles, dateUtils,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, Data.DB,
  cxDBData, Vcl.DBCtrls, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxGroupBox,
  cxRadioGroup, cxDBEdit, JvExMask, JvToolEdit, JvDBControls, Vcl.Mask,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox,SQLExpr,ShellAPi,DBXCommon, cxNavigator;

type
  TfrmCadMovimentos = class(TfrmBaseCad)
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    PageControl3: TPageControl;
    TabSheet2: TTabSheet;
    Label4: TLabel;
    DBText2: TDBText;
    Label16: TLabel;
    DBText7: TDBText;
    gbitens: TGroupBox;
    Panel5: TPanel;
    btnEditPed: TJvXPButton;
    btnAddPed: TJvXPButton;
    btnExcluiPed: TJvXPButton;
    btAltColunaPed: TJvXPButton;
    BtnSalvColunaPed: TJvXPButton;
    TabSheet3: TTabSheet;
    Panel3: TPanel;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    DBText1: TDBText;
    Label5: TLabel;
    DBText3: TDBText;
    Label6: TLabel;
    dbtxtSerie: TDBText;
    Label17: TLabel;
    dbtxtNumMov: TDBText;
    GroupBox2: TGroupBox;
    Label7: TLabel;
    DBText5: TDBText;
    Label8: TLabel;
    DBText6: TDBText;
    Panel7: TPanel;
    GroupBox3: TGroupBox;
    DBText9: TDBText;
    GroupBox4: TGroupBox;
    lblCondPag: TLabel;
    DBEdt_CodCPG: TDBEdit;
    DBEdtCondPag_Nome: TDBEdit;
    v: TGroupBox;
    cxDBRadioGroup1: TcxDBRadioGroup;
    GroupBox6: TGroupBox;
    DBText10: TDBText;
    DBEdtSerie: TDBEdit;
    dbEdtNumMov: TDBEdit;
    gbHistorico: TGroupBox;
    DBMemo1: TDBMemo;
    lblForn: TLabel;
    DBEdtCli_Nome: TDBEdit;
    DBedt_CodCFO: TDBEdit;
    lblDataEntrega: TLabel;
    dbDataEntrega: TJvDBDateEdit;
    GroupBox7: TGroupBox;
    DBMemo2: TDBMemo;
    TabTributos: TTabSheet;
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
    OpenDialog1: TOpenDialog;
    lblCNPJ: TLabel;
    DBText_CGCCFO: TDBText;
    btnInclusaoRapida: TJvXPButton;
    Label12: TLabel;
    dbedt_CODTB5FAT: TDBEdit;
    DBEdtTTB5_DESCRICAO: TDBEdit;
    dbDataEmissao: TJvDBDateEdit;
    Label11: TLabel;
    dbEdt_CodLoc: TDBEdit;
    DBEdtLocEst_Nome: TDBEdit;
    Label9: TLabel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1NSEQITMMOV: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGOPRD: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGrid1DBTableView1CODUND: TcxGridDBColumn;
    cxGrid1DBTableView1QUANTIDADE: TcxGridDBColumn;
    cxGrid1DBTableView1PRECOUNITARIO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORTOTALITEM: TcxGridDBColumn;
    cxGrid1DBTableView1QUANTIDADEARECEBER: TcxGridDBColumn;
    cxGrid1DBTableView1QUANTIDADEORIGINAL: TcxGridDBColumn;
    cxGrid1DBTableView1CODNAT: TcxGridDBColumn;
    cxGrid1DBTableView1NATUREZA: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1CODIGOAUXILIAR: TcxGridDBColumn;
    cxGrid1DBTableView1QTDUNDPEDIDO: TcxGridDBColumn;
    Label13: TLabel;
    dbPrazoEntrega: TDBEdit;
    Label14: TLabel;
    dbPlaca: TDBEdit;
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
    procedure dbedt_CODTB1FLXExit(Sender: TObject);
    procedure DBEdt_CODCCUSTOExit(Sender: TObject);
    procedure dbedtFreteExit(Sender: TObject);
    procedure dbEdtDescontoExit(Sender: TObject);
    procedure dbEdtDespesaExit(Sender: TObject);
    procedure dbEdtSeguroExit(Sender: TObject);
    procedure dbEdtCRTCExit(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnInclusaoRapidaClick(Sender: TObject);
    procedure dbedt_CODTB5FATExit(Sender: TObject);
    procedure dbDataEntregaExit(Sender: TObject);
    procedure dbPrazoEntregaExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    qtdeItem : double;

    procedure pAbreFormItens;
    procedure pSetaDireitos; override;
    //
    procedure pNovo; override;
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
  frmCadMovimentos: TfrmCadMovimentos;

implementation

uses udmMovimentos,untPrincipal,untFuncoes, untcadItmMovimentos, untColunasGrid,untVisaoMovimentos,
     udmPrincipal, untConfirmacaoItem;

{$R *.dfm}

{ TfrmCadMovimentos }


procedure TfrmCadMovimentos.DBEdt_CodCPGExit(Sender: TObject);
begin
  inherited;
   if TDBEdit(Sender).Modified then
    Pesquisa(dmMovimentos.cdsMov,'TCPG','CODCPG',['CODCPG','CONDPAG'],['CODCPG','NOME'],['Código','Nome'], '', Sender);

  DBEdt_CodCPG.Modified := false;
  DBEdtCondPag_Nome.Modified := false;
end;

procedure TfrmCadMovimentos.dbEdt_CodLocExit(Sender: TObject);
begin
  inherited;
   if TDBEdit(Sender).Modified then
    Pesquisa(dmMovimentos.cdsMov,'TLOC','CODLOC',['CODLOC','LOCALEST'],['CODLOC','NOME'],['Código','Nome'], 'AND CODFILIAL = '+ dmMovimentos.cdsMovCODFILIAL.AsString, Sender);

  dbEdt_CodLoc.Modified := false;
  DBEdtLocEst_Nome.Modified := false;
end;

procedure TfrmCadMovimentos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadMovimentos := nil;

  if dmMovimentos.cdsItmMov.IsEmpty then
    if Application.MessageBox('O Movimento será Excluido por falta de Itens. Confirma ?','CRM',MB_OKCANCEL + MB_ICONQUESTION) = IDOK then
      pExcluir
    else
     Abort;
end;

procedure TfrmCadMovimentos.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmMovimentos.cdsMov;
  frmVisaoMovimentos.CarregaParametros(dmMovimentos.sCodTmv);
  MontaLayout;
end;

procedure TfrmCadMovimentos.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key =  VK_F2 then
    btnInclusaoRapidaClick(sender);

  if (Shift = [ssCtrl]) and (Key = 78) then
    btnAdicionarClick(sender);
end;

procedure TfrmCadMovimentos.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
  dmMovimentos.cdsMovAfterScroll(dmMovimentos.cdsMov);

  if dbDataEmissao.CanFocus then
    dbDataEmissao.SetFocus;

  CarregarGrid(cxGrid1DBTableView1, Self.Name);

end;


function TfrmCadMovimentos.fValidaCampos: boolean;
var
  erro :string;
begin
  result := true;
  erro := '';

  if dbDataEmissao.Date <= 0 then
    erro := erro + 'Informar a Data de Emissão;'+#13;

   if (frmVisaoMovimentos.bEditaNumMov) and (dbEdtNumMov.Text = '')  then
     erro := erro + 'Informar o Número do Movimento;'+#13;

   if (frmVisaoMovimentos.bEditaSerie) and (DBEdtSerie.Text = '')  then
     erro := erro + 'Informar a Série;'+#13;

   if (DBedt_CodCFO.Visible) and (DBedt_CodCFO.Text = '') then
     erro := erro + 'Informar o Cliente;'+#13;

  if (erro <> '') then
  begin
    MessageDlg(Erro+'Corrija os erros acima e tente novamente.', mtInformation, [mbOK], 0);
    result := false;
  end;
end;

procedure TfrmCadMovimentos.MontaLayout;
begin
{  lblProjeto.Visible :=  (frmVisaoMovimentos.iIntegraSolum = 1) or (frmVisaoMovimentos.iIntegraSolum = 2);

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
                            (frmVisaoMovimentos.bEditaCRTC);   }
end;

procedure TfrmCadMovimentos.pCancelar;
begin
  inherited;
  with dmMovimentos.cdsMov do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadMovimentos.pEditar;
begin
  inherited;
  with dmMovimentos.cdsMov do
    if (FieldByName('IDMOV').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadMovimentos.pExcluir;
begin
  frmVisaoMovimentos.btnExcluirClick(nil);
end;


function TfrmCadMovimentos.pGravar: Boolean;
var
   bInclusao :Boolean;
   qAux :TSQLQuery;
   sCodTmv,sSQL :String;
begin
  result := false;
  with dmMovimentos.cdsMov do
  begin
    if VerificaNumNota then
    begin
      bInclusao := State = dsInsert;
      Post;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao incluir registro');

      if dmMovimentos.cdsMovHistorico.State in [dsInsert,dsEdit] then
       dmMovimentos.cdsMovHistorico.Post;

      if dmMovimentos.cdsMovCompl.State in [dsInsert,dsEdit] then
         dmMovimentos.cdsMovCompl.Post;

      dmMovimentos.cdsMovHistorico.ApplyUpdates(0);
      dmMovimentos.cdsMovCompl.ApplyUpdates(0);

      // Inclui Movimento Extra
      if dmMovimentos.sCodTmvExtra = dmMovimentos.sCodTmv then
        dmMovimentos.IncluiMovExtra;


      result := true;
    end;
  end;
end;

procedure TfrmCadMovimentos.pNovo;
begin
  inherited;
  with dmMovimentos.cdsMov do
    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else //if State in [dsInactive] then
      raise Exception.Create('Erro ao criar registro');

  if dbDataEmissao.CanFocus then
    dbDataEmissao.SetFocus;
end;



procedure TfrmCadMovimentos.pRefresh;
var
  chv :Integer;
begin
  inherited;
  with dmMovimentos.cdsMov do
  begin
    chv := FieldByName('IDMOV').AsInteger;
    Close;
    Open;
    Locate('IDMOV', chv, []);
  end;
end;

procedure TfrmCadMovimentos.pSetaDireitos;
begin
  inherited;
 btnAdicionar.Enabled := frmprincipal.A01902.Enabled;
  btnEditar.Enabled := frmprincipal.A01903.Enabled;
  dmMovimentos.dsMov.AutoEdit := frmprincipal.A01903.Enabled;
  btnExcluir.Enabled := frmprincipal.A01904.Enabled;
  btnConfirmar.Enabled := frmprincipal.A01901.Enabled;
end;

procedure TfrmCadMovimentos.RecalculaTotal;
begin
   if dmMovimentos.cdsItmMov.IsEmpty then
    Exit;

   if not (dmMovimentos.cdsMov.State in [dsEdit, dsInsert]) then
    dmMovimentos.cdsMov.Edit;

   dmMovimentos.cdsMovVALORBRUTO.AsFloat := dmMovimentos.cdsItmMovTOTALITEM.Value;
   dmMovimentos.cdsMovVALORLIQUIDO.AsFloat := dmMovimentos.cdsItmMovTOTALITEM.Value - dmMovimentos.cdsMovVALORDESC.AsFloat
   + (dmMovimentos.cdsMovVALORFRETE.AsFloat + dmMovimentos.cdsMovVALORDESP.AsFloat +
   dmMovimentos.cdsMovVALORSEGURO.AsFloat + dmMovimentos.cdsMovVALOREXTRA2.AsFloat);
   dmMovimentos.cdsMovVALORBRUTOINTERNO.AsFloat := dmMovimentos.cdsMovVALORBRUTO.AsFloat;
   dmMovimentos.cdsMovVALOROUTROS.AsFloat := dmMovimentos.cdsMovVALORBRUTO.AsFloat;
end;

function TfrmCadMovimentos.VerificaNumNota: Boolean;
var
  qAux :TSQLQuery;
  sSQL :String;
begin
  Result := False;
  CriaQuery(qAux);
  sSQL := ' SELECT IDMOV FROM TMOV WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
          ' AND SERIE = ' + QuotedStr(dmMovimentos.cdsMovSERIE.AsString) +
          ' AND NUMEROMOV = ' + QuotedStr(dmMovimentos.cdsMovNUMEROMOV.AsString) +
          ' AND IDMOV <> ' + dmMovimentos.cdsMovIDMov.AsString ;

  if dmMovimentos.cdsMovCODCFOAUX.AsString = '' then
     sSQL := sSQL + ' AND CODCFOAUX = NULL AND CODCOLCFOAUX = NULL '
  else
  begin
    sSQL := sSQL + ' AND CODCFOAUX = ' + QuotedStr(dmMovimentos.cdsMovCODCFOAUX.AsString) +
    ' AND CODCOLCFOAUX = ' + dmMovimentos.cdsMovCODCOLCFOAUX.AsString;
  end;

          if dmMovimentos.cdsMovCODCFO.AsString <> '' then
          begin
            sSQL :=  sSQL  + ' AND CODCFO = ' + QuotedStr(dmMovimentos.cdsMovCODCFO.AsString) +
                    ' AND CODCOLCFO = ' + dmMovimentos.cdsMovCODCOLCFO.AsString;
          end;

  qAux.SQL.Text :=  sSQL;
  qAux.Open;

  if not qAux.IsEmpty then
    Application.MessageBox('Número do Movimento já Existente.Verifique!','CRM',mb_ok + MB_ICONWARNING)
  else
    Result := True;

  FreeAndNil(qAux);
end;

procedure TfrmCadMovimentos.dbedt_CODTB1FLXExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmMovimentos.cdsMov,'FTB1','CODTB1FLX',['CODTB1FLX','PLANOFINANC'],['CODTB1FLX','DESCRICAO'],['Código','Nome'], ' AND PERMITELANC = 1 AND ATIVO = 1', Sender);
end;

procedure TfrmCadMovimentos.dbedt_CODTB5FATExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmMovimentos.cdsMov,'TTB5','CODTB5FAT',['CODTB5FAT','ROMANEIO'],['CODTB5FAT','DESCRICAO'],['Código','Nome'], ' ', Sender);

  dbedt_CODTB5FAT.Modified := false;
  DBEdtTTB5_DESCRICAO.Modified := false;

end;

procedure TfrmCadMovimentos.dbPrazoEntregaExit(Sender: TObject);
begin
  if (dmMovimentos.cdsMovDATAENTREGA.AsDateTime > 0)  and (dmMovimentos.cdsMovDATAEMISSAO.AsDateTime > 0) then
  begin
    if dmMovimentos.cdsMov.State in [dsEdit, dsInsert] then
      dmMovimentos.cdsMovDATAEMISSAO.AsDateTime := dmMovimentos.cdsMovDATAEMISSAO.AsDateTime +
                                                    DaysBetween(dmMovimentos.cdsMovDATAEMISSAO.AsDateTime,
                                                                dmMovimentos.cdsMovDATAENTREGA.AsDateTime);
  end;
end;

procedure TfrmCadMovimentos.btAltColunaPedClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
  frmColunasGrid.grid := cxGrid1DBTableView1;
  frmColunasGrid.ShowModal;
end;

procedure TfrmCadMovimentos.btnAddPedClick(Sender: TObject);
begin
  inherited;
  dmMovimentos.cdsMovBeforeEdit(dmMovimentos.cdsMov);
  if fValidaCampos then
  begin
    pAbreFormItens;
    if dmMovimentos.cdsItmMov.State <> dsBrowse then
      frmCadItmMovimentos.btnCancelarClick(self);
     frmCadItmMovimentos.btnAdicionarClick(self);
  end;
end;

procedure TfrmCadMovimentos.btnEditPedClick(Sender: TObject);
begin
  inherited;
  if not dmMovimentos.cdsItmMov.IsEmpty then
    pAbreFormItens;
end;

procedure TfrmCadMovimentos.btnExcluiPedClick(Sender: TObject);
begin
  inherited;
  with dmMovimentos.cdsItmMov do
  if (FieldByName('IDMOV').AsInteger > 0) then
  begin
    Delete;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao excluir registro')
  end;
end;

procedure TfrmCadMovimentos.btnExcluirClick(Sender: TObject);
begin
  pExcluir;
end;

procedure TfrmCadMovimentos.btnInclusaoRapidaClick(Sender: TObject);
var
  sPesquisa : String;
  verifica : boolean;
begin
  verifica := true;

  if (dmMovimentos.cdsMov.State in [dsEdit, dsInsert]) then
    verifica := pGravar;

  if (verifica) then
  begin
    Application.CreateForm(TfrmConfirmacaoItem, frmConfirmacaoItem);
    frmConfirmacaoItem.ShowModal;

    RecalculaTotal;
  end;
end;

procedure TfrmCadMovimentos.BtnSalvColunaPedClick(Sender: TObject);
begin
  inherited;
    SalvarGrid(cxGrid1DBTableView1,self.Name);
end;

procedure TfrmCadMovimentos.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  inherited;
  if btnEditPed.Enabled then
    btnEditPedClick(nil);
end;

procedure TfrmCadMovimentos.dbDataEntregaExit(Sender: TObject);
begin
  if (dmMovimentos.cdsMovDATAENTREGA.AsDateTime > 0)  and (dmMovimentos.cdsMovDATAEMISSAO.AsDateTime > 0) then
  begin
    if dmMovimentos.cdsMov.State in [dsEdit, dsInsert] then
      dmMovimentos.cdsMovPRAZOENTREGA.AsInteger := DaysBetween(dmMovimentos.cdsMovDATAEMISSAO.AsDateTime, dmMovimentos.cdsMovDATAENTREGA.AsDateTime);
  end;
end;

procedure TfrmCadMovimentos.dbEdtCRTCExit(Sender: TObject);
begin
  inherited;
  RecalculaTotal;
end;

procedure TfrmCadMovimentos.dbEdtDescontoExit(Sender: TObject);
begin
  inherited;
  RecalculaTotal;
end;

procedure TfrmCadMovimentos.dbEdtDespesaExit(Sender: TObject);
begin
  inherited;
  RecalculaTotal;
end;

procedure TfrmCadMovimentos.dbedtFreteExit(Sender: TObject);
begin
  inherited;
  RecalculaTotal;
end;

procedure TfrmCadMovimentos.dbEdtNumMovExit(Sender: TObject);
begin
  inherited;
  if dbEdtNumMov.field.EditMask <> '' then
   dmMovimentos.cdsMovNUMEROMOV.AsString :=  ZerosEsq(Trim(dbEdtNumMov.Text),Length(dbEdtNumMov.field.EditMask));
end;

procedure TfrmCadMovimentos.dbEdtSeguroExit(Sender: TObject);
begin
  inherited;
  RecalculaTotal;
end;

procedure TfrmCadMovimentos.DBEdt_CODCCUSTOExit(Sender: TObject);
var
 sWhere,sCodCCusto :String;
begin
  inherited;
   if TDBEdit(Sender).Modified then
   begin

     sWhere := ' AND PERMITELANC = ''T'' AND ATIVO = ''T''';

     if (sCodCCusto <> '') then
      sWhere := sWhere + ' AND CODCCUSTO IN (' + sCodCCusto + ')';

     Pesquisa(dmMovimentos.cdsMov,'GCCUSTO','CODCCUSTO',['CODCCUSTO','CCUSTO'],['CODCCUSTO','NOME'],['Código','Nome'], sWhere, Sender);
   end;
end;

procedure TfrmCadMovimentos.DBedt_CodCFOExit(Sender: TObject);
var
  sWhere :String;
begin
  inherited;
  if DbEdt_CodCFO.Text <> '' then
  begin
    if TDBEdit(Sender).Modified then
     Pesquisa(dmMovimentos.cdsMov,'FCFO','CODCFO',['CODCFO','CLIENTE','CODCOLCFO','CPF'],['CODCFO','NOME','CODCOLIGADA','CGCCFO'],['Código','Nome','I','CNPJ'], ' AND PAGREC IN (1, 2, 3) ', Sender);

    DbEdt_CodCFO.Modified := false;
    DBEdtCli_Nome.Modified := false;

    if dmMovimentos.cdsMovCODCFO.AsString <> '' then
    begin
      with dmPrincipal, sqlAux1 do
      begin
        close;
        CommandText := ' SELECT CODCPGVENDA CODCPG                                  '+
                       ' FROM TCPGFCFO                                              '+
                       ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada)                +
                       ' AND CODCOLCFO ='+ dmMovimentos.cdsMovCODCOLCFO.AsString     +
                       ' AND CODCFO ='+ QuotedStr(dmMovimentos.cdsMovCODCFO.AsString );
        open;
        if not isEmpty then
        begin
          if (dmMovimentos.cdsMov.State in [dsEdit, dsInsert]) then
          begin
            dmMovimentos.cdsMovCODCPG.AsString := fieldByName('CODCPG').AsString;
            Pesquisa(dmMovimentos.cdsMov,'TCPG','CODCPG',['CODCPG','CONDPAG'],['CODCPG','NOME'],['Código','Nome'], '', DBEdt_CodCPG);
          end;
        end;

        close;
        CommandText := ' SELECT CODRPR '+
                       ' FROM FCFODEF  '+
                       ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                       ' AND CODCFO ='+ QuotedStr(dmMovimentos.cdsMovCODCFO.AsString);
        open;
        if not isEmpty then
        begin
          if (dmMovimentos.cdsMov.State in [dsEdit, dsInsert]) then
            dmMovimentos.cdsMovCODRPR.AsString := fieldByName('CODRPR').AsString;
        end;

      end;
    end;
  end;

  if btnInclusaoRapida.CanFocus then
    btnInclusaoRapida.SetFocus;
end;

procedure TfrmCadMovimentos.pAbreFormItens;
begin
  if (dmMovimentos.cdsMov.State in [dsInsert, dsEdit]) then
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

end.
