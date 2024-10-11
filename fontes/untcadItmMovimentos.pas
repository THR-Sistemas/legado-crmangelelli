unit untcadItmMovimentos;

interface

uses
 Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkiniMaginary, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, Data.DB,
  cxDBData, Vcl.DBCtrls, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxGroupBox,
  cxRadioGroup, cxDBEdit, JvExMask, JvToolEdit, JvDBControls, Vcl.Mask,SQLExpr;

type
  TfrmCadItmMovimentos = class(TfrmBaseCad)
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    DBMemo1: TDBMemo;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    dbedt_CodigoAuxiliar: TDBEdit;
    dbEdt_NomeFantasia: TDBEdit;
    dbedtQtde: TDBEdit;
    dbedtUnd: TDBEdit;
    DBEdit6: TDBEdit;
    dbedtPrcUnitario: TDBEdit;
    dbDataEntrega: TJvDBDateEdit;
    gbCCusto: TGroupBox;
    DBEdt_CodCCusto: TDBEdit;
    DbedtCusto_Nome: TDBEdit;
    lblQtdeOrig: TLabel;
    dbedtQtdeOrig: TDBEdit;
    gbNatureza: TGroupBox;
    dbedt_CodNat: TDBEdit;
    DbedtNatureza_Nome: TDBEdit;
    dbedtQtdeUndPedido: TDBEdit;
    Label6: TLabel;
    GroupBox2: TGroupBox;
    dbedt_CampoLivre: TDBEdit;
    tsClassificacao: TTabSheet;
    GroupBox3: TGroupBox;
    dbedt_CODTB2FAT: TDBEdit;
    DbedtCODTB2FAT_Descricao: TDBEdit;
    GroupBox4: TGroupBox;
    dbedt_CODTB3FAT: TDBEdit;
    DbedtCODTB3FAT_Descricao: TDBEdit;
    GroupBox5: TGroupBox;
    dbedt_CODTB4FAT: TDBEdit;
    DbedtCODTB4FAT_Descricao: TDBEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbedt_CodigoAuxiliarExit(Sender: TObject);
    procedure DBEdt_CodCCustoExit(Sender: TObject);
    procedure dbedtQtdeExit(Sender: TObject);
    procedure dbedt_CodNatExit(Sender: TObject);
    procedure dbedt_CODTB2FATExit(Sender: TObject);
    procedure dbedt_CODTB3FATExit(Sender: TObject);
    procedure dbedt_CODTB4FATExit(Sender: TObject);
  private
    { Private declarations }
  public
    procedure CalculaTotalItem;
    procedure CalculaTotalMov;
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

  end;

var
  frmCadItmMovimentos: TfrmCadItmMovimentos;

implementation

uses udmMovimentos,untPrincipal,untFuncoes,untCadMovimentos,untVisaoMovimentos;

{$R *.dfm}

{ TfrmCadItmMovimentos }



procedure TfrmCadItmMovimentos.CalculaTotalMov;
begin
   if not (dmMovimentos.cdsMov.State in [dsEdit, dsInsert]) then
    dmMovimentos.cdsMov.Edit;

   dmMovimentos.cdsMovVALORBRUTO.AsFloat := dmMovimentos.cdsItmMovTOTALITEM.Value;
   dmMovimentos.cdsMovVALORLIQUIDO.AsFloat := dmMovimentos.cdsItmMovTOTALITEM.Value -
   dmMovimentos.cdsMovVALORDESC.AsFloat + (dmMovimentos.cdsMovVALORFRETE.AsFloat + dmMovimentos.cdsMovVALORDESP.AsFloat +
   dmMovimentos.cdsMovVALORSEGURO.AsFloat + dmMovimentos.cdsMovVALOREXTRA2.AsFloat);
   dmMovimentos.cdsMovVALORBRUTOINTERNO.AsFloat := dmMovimentos.cdsMovVALORBRUTO.AsFloat;
   dmMovimentos.cdsMovVALOROUTROS.AsFloat := dmMovimentos.cdsMovVALORBRUTO.AsFloat;

   if Assigned(frmCadMovimentos) then
     frmCadMovimentos.btnConfirmarClick(nil);
end;

procedure TfrmCadItmMovimentos.dbedtQtdeExit(Sender: TObject);
begin
  inherited;
  CalculaTotalItem;
end;

procedure TfrmCadItmMovimentos.DBEdt_CodCCustoExit(Sender: TObject);
var
 sWhere,sCodCCusto :String;
begin
  inherited;
   if TDBEdit(Sender).Modified then
   begin

     sWhere := ' AND PERMITELANC = ''T'' AND ATIVO = ''T''';

     if (sCodCCusto <> '') then
      sWhere := sWhere + ' AND CODCCUSTO IN (' + sCodCCusto + ')';

     Pesquisa(dmMovimentos.cdsItmMov,'GCCUSTO','CODCCUSTO',['CODCCUSTO','CCUSTO'],['CODCCUSTO','NOME'],['Código','Nome'], sWhere, Sender);
   end;

  DBEdt_CODCCUSTO.Modified := false;
  DBEdtCusto_NOME.Modified := false;
end;


procedure TfrmCadItmMovimentos.dbedt_CodigoAuxiliarExit(Sender: TObject);
var
  sWhere :String;
begin
  inherited;
  if TDBEdit(Sender).Modified then
  begin
    sWhere := ' AND INATIVO = 0  ';

    if frmVisaoMovimentos.sTipoItem <> 'A' then
      sWhere := sWhere +  '  AND TIPO = ' + QuotedStr(frmVisaoMovimentos.sTipoItem);

    Pesquisa(dmMovimentos.cdsItmMov,'TPRD','IDPRD',['CODIGOAUXILIAR','NOMEFANTASIA','CODUND','IDPRD','CODTB2FAT','CODTB3FAT', 'CODIGOPRD'],['CODIGOAUXILIAR','NOMEFANTASIA','CODUNDCONTROLE','IDPRD','CODTB2FAT','CODTB3FAT', 'CODIGOPRD'],['Código Auxiliar','Descrição','Unidade','I','I','I','Código'],sWhere,Sender);
  end;


  if (dmMovimentos.cdsItmMovCODUND.AsString = '') and (dbedt_CodigoAuxiliar.Text <> '') then
  begin
    Application.MessageBox('Item sem Unidade de Medida.Verifique o Cadastro do Produto!','CRM',mb_ok + mb_iconerror);
    dbedt_CodigoAuxiliar.field.AsString := '';
    dbEdt_NomeFantasia.field.AsString := '';
  end;

  dbedt_CodigoAuxiliar.Modified := false;
  dbEdt_NomeFantasia.Modified := false;
end;

procedure TfrmCadItmMovimentos.dbedt_CodNatExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
      Pesquisa(dmMovimentos.cdsItmMov,'DNATUREZA','IDNAT',['CODNAT','NATUREZA','IDNAT'],['CODNAT','NOME','IDNAT'],['Código','Descrição','I'],' AND ATIVO = 1 ',Sender);

  dbedt_CodNat.Modified := false;
  DbedtNatureza_Nome.Modified := false;
end;

procedure TfrmCadItmMovimentos.dbedt_CODTB2FATExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
      Pesquisa(dmMovimentos.cdsItmMov,'TTB2','CODTB2FAT',['CODTB2FAT','TB2DESC'],['CODTB2FAT','DESCRICAO'],['Código','Descrição','I'],' AND INATIVO = 0 ',Sender);

  dbedt_CODTB2FAT.Modified := false;
  DbedtCODTB2FAT_Descricao.Modified := false;
end;

procedure TfrmCadItmMovimentos.dbedt_CODTB3FATExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
      Pesquisa(dmMovimentos.cdsItmMov,'TTB3','CODTB3FAT',['CODTB3FAT','TB3DESC'],['CODTB3FAT','DESCRICAO'],['Código','Descrição','I'],' AND INATIVO = 0 ',Sender);

  dbedt_CODTB3FAT.Modified := false;
  DbedtCODTB3FAT_Descricao.Modified := false;
end;

procedure TfrmCadItmMovimentos.dbedt_CODTB4FATExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
      Pesquisa(dmMovimentos.cdsItmMov,'TTB4','CODTB3FAT',['CODTB4FAT','TB4DESC'],['CODTB4FAT','DESCRICAO'],['Código','Descrição','I'],' AND INATIVO = 0 ',Sender);

  dbedt_CODTB4FAT.Modified := false;
  DbedtCODTB4FAT_Descricao.Modified := false;
end;

procedure TfrmCadItmMovimentos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadItmMovimentos := nil;
end;

procedure TfrmCadItmMovimentos.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmMovimentos.cdsItmMov;
  MontaLayout;
end;

procedure TfrmCadItmMovimentos.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
  dbedtQtdeOrig.Visible := (dmMovimentos.cdsMovSTATUS.AsString = 'G') or   (dmMovimentos.cdsMovSTATUS.AsString = 'F');
  lblQtdeOrig.Visible   := (dmMovimentos.cdsMovSTATUS.AsString = 'G') or   (dmMovimentos.cdsMovSTATUS.AsString = 'F');
end;


function TfrmCadItmMovimentos.fValidaCampos: boolean;
var
  erro :string;
begin
  result := true;
  erro := '';
  if (dbedt_CodigoAuxiliar.Text = '') then
    erro := erro + 'Informar o Produto;'+#13;
  if (dbedtQtde.Text = '') then
    erro := erro + 'Informar a Quantidade;'+#13;
  if (dbedtQtde.field.Value = 0) then
    erro := erro + 'Informar uma quantidade maior que 0;'+#13;
  if (dbedtPrcUnitario.Text = '') then
    erro := erro + 'Informar o Preço Unitário;'+#13;

  if dbDataEntrega.Date <= 0 then
    erro := erro + 'Informar a Data de Entrega;'+#13;

  if (dbedtPrcUnitario.field.Value = 0) and not (frmVisaoMovimentos.bAceitaPrcZero) then
    erro := erro + 'Informar um Preço Maior que 0;'+#13;

   if (dbedtUnd.Text = '') then
    erro := erro + 'Informar a Unidade no Cadastro do Produto Selecionado;'+#13;

  if (frmVisaoMovimentos.bEditaCCustoItem) and (DBEdt_CodCCusto.Text = '')  then
     erro := erro + 'Informar a Centro de Custo;'+#13;

  if (frmVisaoMovimentos.bEditaNatItm) and (dbedt_CodNat.Text = '')  then
     erro := erro + 'Informar a Natureza;'+#13;

  if (erro <> '') then
  begin
    MessageDlg(Erro+'Corrija os erros acima e tente novamente.', mtInformation, [mbOK], 0);
    result := false;
  end;
end;

procedure TfrmCadItmMovimentos.MontaLayout;
begin
  gbCCusto.Visible := frmVisaoMovimentos.bEditaCCustoItem;

  gbNatureza.Visible := frmVisaoMovimentos.bEditaNatItm;
end;

procedure TfrmCadItmMovimentos.pCancelar;
begin
  inherited;
  with dmMovimentos.cdsItmMov do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadItmMovimentos.pEditar;
begin
  inherited;
  with dmMovimentos.cdsItmMov do
    if (FieldByName('NSEQITMMOV').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadItmMovimentos.pExcluir;
begin
  inherited;
  with dmMovimentos.cdsItmMov do
    if (FieldByName('NSEQITMMOV').AsInteger > 0) then
    begin
      Delete;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao excluir registro');
    end;
end;


function TfrmCadItmMovimentos.pGravar: Boolean;
begin
  result := false;
  with dmMovimentos.cdsItmMov do
  begin
    CalculaTotalItem;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');

    if dmMovimentos.cdsItmMovHistorico.State in [dsInsert,dsEdit]  then
      dmMovimentos.cdsItmMovHistorico.Post;

    if (dmMovimentos.cdsItmMovHistorico.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir Histórico do Item');

    result := true;
    CalculaTotalMov;
  end;
end;

procedure TfrmCadItmMovimentos.pNovo;
begin
  inherited;
  with dmMovimentos.cdsItmMov do
    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else //if State in [dsInactive] then
      raise Exception.Create('Erro ao criar registro');
end;



procedure TfrmCadItmMovimentos.pRefresh;
var
  chv :Integer;
begin
  inherited;
  with dmMovimentos.cdsItmMov do
  begin
    chv := FieldByName('NSEQITMMOV').AsInteger;
    Close;
    Open;
    Locate('NSEQITMMOV', chv, []);
  end;
end;

procedure TfrmCadItmMovimentos.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A01902.Enabled;
  btnEditar.Enabled := frmprincipal.A01903.Enabled;
  dmMovimentos.dsMov.AutoEdit := frmprincipal.A01903.Enabled;
  btnExcluir.Enabled := frmprincipal.A01904.Enabled;
  btnConfirmar.Enabled := frmprincipal.A01901.Enabled;
end;

procedure TfrmCadItmMovimentos.CalculaTotalItem;
begin
  if not (dmMovimentos.cdsItmMov.State in [dsEdit, dsInsert]) then
    dmMovimentos.cdsItmMov.Edit;

   dmMovimentos.cdsItmMovVALORTOTALITEM.AsFloat :=dmMovimentos.cdsItmMovQUANTIDADE.AsFloat * dmMovimentos.cdsItmMovPRECOUNITARIO.AsFloat ;
   dmMovimentos.cdsItmMovQUANTIDADEORIGINAL.AsFloat := dmMovimentos.cdsItmMovQUANTIDADE.AsFloat;
   dmMovimentos.cdsItmMovQUANTIDADETOTAL.AsFloat := dmMovimentos.cdsItmMovQUANTIDADE.AsFloat;
   dmMovimentos.cdsItmMovQUANTIDADEARECEBER.AsFloat := dmMovimentos.cdsItmMovQUANTIDADE.AsFloat;

end;





end.
