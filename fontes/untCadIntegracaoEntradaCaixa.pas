unit untCadIntegracaoEntradaCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkiniMaginary,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, Vcl.StdCtrls, Vcl.DBCtrls, JvExControls,
  JvXPCore, JvXPButtons, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls,
  Data.FMTBcd, Datasnap.DBClient, Datasnap.Provider, Data.SqlExpr, cxContainer,
  Vcl.Mask, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Data.DBXMSSQL, Vcl.Menus, SimpleDS;

type
  TfrmCadIntegracaoEntradaCaixa = class(TForm)
    pTopo: TPanel;
    Panel1: TPanel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    btnGravar: TJvXPButton;
    btnCancelar: TJvXPButton;
    Label3: TLabel;
    DBText1: TDBText;
    DBText2: TDBText;
    Label4: TLabel;
    GroupBox1: TGroupBox;
    lblDescricao: TLabel;
    edtEntrada: TEdit;
    sqlConf: TSQLDataSet;
    sqlConfCODCOLIGADA: TIntegerField;
    sqlConfIDMOV: TIntegerField;
    sqlConfIDPRD: TIntegerField;
    sqlConfSEQ: TIntegerField;
    sqlConfCODAUXILIAR: TStringField;
    sqlConfPESO: TFMTBCDField;
    sqlConfSEQCONF: TIntegerField;
    sqlConfCODUND: TStringField;
    sqlConfRECCREATEDBY: TStringField;
    sqlConfRECCREATEDON: TSQLTimeStampField;
    sqlConfRECMODIFIEDBY: TStringField;
    sqlConfRECMODIFIEDON: TSQLTimeStampField;
    dspConf: TDataSetProvider;
    dsConf: TDataSource;
    cdsConf: TClientDataSet;
    cdsConfCODCOLIGADA: TIntegerField;
    cdsConfIDMOV: TIntegerField;
    cdsConfIDPRD: TIntegerField;
    cdsConfSEQ: TIntegerField;
    cdsConfCODAUXILIAR: TStringField;
    cdsConfPESO: TFMTBCDField;
    cdsConfCODUND: TStringField;
    cdsConfRECCREATEDBY: TStringField;
    cdsConfRECCREATEDON: TSQLTimeStampField;
    cdsConfRECMODIFIEDBY: TStringField;
    cdsConfRECMODIFIEDON: TSQLTimeStampField;
    cdsConfSEQCONF: TIntegerField;
    cdsConfULTIMO: TAggregateField;
    cxGrid1DBTableView1SEQ: TcxGridDBColumn;
    cxGrid1DBTableView1CODAUXILIAR: TcxGridDBColumn;
    cxGrid1DBTableView1PESO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cdsConfSEQUENCIAL: TAggregateField;
    cdsConfSOMAPESOS: TAggregateField;
    sqlConfDESCRICAO: TStringField;
    cdsConfDESCRICAO: TStringField;
    jvItens: TJvCaptionPanel;
    lcbProd: TcxDBLookupComboBox;
    Label1: TLabel;
    lcbProd2: TcxDBLookupComboBox;
    Label2: TLabel;
    Label5: TLabel;
    dbCaixa: TDBEdit;
    dbQtde: TDBEdit;
    btnSalvarItem: TJvXPButton;
    btnCancelarItem: TJvXPButton;
    sqlPRD: TSimpleDataSet;
    sqlPRDIDPRD: TIntegerField;
    sqlPRDCODIGOAUXILIAR: TStringField;
    sqlPRDDESCRICAO: TStringField;
    popItens: TPopupMenu;
    Incluso1: TMenuItem;
    Excluso1: TMenuItem;
    cdsTemp: TClientDataSet;
    cdsTempIDPRD: TIntegerField;
    cdsTempCAIXA: TIntegerField;
    cdsTempQTDE: TFloatField;
    dtsTemp: TDataSource;
    dtsPRD: TDataSource;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtEntradaKeyPress(Sender: TObject; var Key: Char);
    procedure btnGravarClick(Sender: TObject);
    procedure cdsConfNewRecord(DataSet: TDataSet);
    procedure btnCancelarItemClick(Sender: TObject);
    procedure Incluso1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnSalvarItemClick(Sender: TObject);
    procedure Excluso1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure lcbProdKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    ultimo : integer;

    procedure descricao;
    procedure SetaMovimento;
    //
    function ConfereItemPedido(sCodigoAuxiliar : String): boolean;
    function ConfereQtdeApontada:Double;
    function ConfereQtdeProduto(nIdPrd:integer): boolean;
  public
    { Public declarations }
  end;

var
  frmCadIntegracaoEntradaCaixa: TfrmCadIntegracaoEntradaCaixa;

implementation

uses udmMovimentos, untFuncoes, udmPrincipal;

{$R *.dfm}

procedure TfrmCadIntegracaoEntradaCaixa.btnCancelarClick(Sender: TObject);
begin
  self.Close;
end;

procedure TfrmCadIntegracaoEntradaCaixa.btnCancelarItemClick(Sender: TObject);
begin
  jvItens.Visible := false;
end;

procedure TfrmCadIntegracaoEntradaCaixa.btnGravarClick(Sender: TObject);
var
  total:double;
  peso : String;
begin
  if not (cdsConf.IsEmpty) then
  begin
    if (cdsConf.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao excluir registro')
    else
    begin
      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := ' SELECT SUM(PESO) PESO, IDPRD '+
                                         ' FROM ZTCONFERENCIA           '+
                                         ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                                         ' AND IDMOV ='+ dmMovimentos.cdsMovIDMOV.AsString +
                                         ' GROUP BY IDPRD ';
      dmPrincipal.sqlAux1.Open;
      if not (dmPrincipal.sqlAux1.IsEmpty) then
      begin
        dmPrincipal.sqlAux1.First;
        while not dmPrincipal.sqlAux1.Eof do
        begin
          peso := StringReplace(dmPrincipal.sqlAux1.FieldByName('PESO').AsString,'.', '', [rfReplaceAll, rfIgnoreCase]);
          peso := StringReplace(peso,',', '.', [rfReplaceAll, rfIgnoreCase]);

          SQLExecute(' UPDATE TITMMOV SET QTDUNDPEDIDO = ' + peso +
                     ' WHERE CODCOLIGADA = '+ intToStr(fGetColigada) +
                     ' AND IDMOV = '+ dmMovimentos.cdsMovIDMOV.AsString +
                     ' AND IDPRD = '+ dmPrincipal.sqlAux1.FieldByName('IDPRD').AsString );

          dmPrincipal.sqlAux1.Next;
        end;
      end;

      ShowMessage('Pesos gravados com sucesso!');

      if Ultimo = dmMovimentos.cdsSelecionadosIDMOV.AsInteger then
        self.Close
      else
      begin
        dmMovimentos.cdsSelecionados.Next;
        setaMovimento;
      end;
    end;
  end;
end;

procedure TfrmCadIntegracaoEntradaCaixa.btnSalvarItemClick(Sender: TObject);
var
  codigoAuxiliar : String;
begin
  if cdsTemp.State in ([dsEdit, dsInsert]) then
    cdsTemp.Post;

  if not (cdsTempIDPRD.AsInteger > 0) then
  begin
    showMessage('Produto não informado.');
    exit;
  end;

  if not (cdsTempQTDE.AsFloat > 0) then
  begin
    showMessage('Quantidade não informada.');
    exit;
  end;

  if (cdsConfULTIMO.Value <> null) then
  begin
    if not ConfereQtdeProduto(cdsTempIDPRD.AsInteger) then
    begin
      ShowMessage('Já foram lançadas todas as caixas desse produto!');
      edtEntrada.Clear;
      exit;
    end;
  end;

  dmPrincipal.sqlAux1.Close;
  dmPrincipal.sqlAux1.CommandText := ' SELECT CODIGOAUXILIAR '+
                                     ' FROM TPRD WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                                     ' AND IDPRD ='+ cdsTempIDPRD.AsString;
  dmPrincipal.sqlAux1.Open;
  if not (dmPrincipal.sqlAux1.IsEmpty) then
    codigoAuxiliar := dmPrincipal.sqlAux1.FieldByName('CODIGOAUXILIAR').AsString;


  cdsConf.Append;
  cdsConfCODCOLIGADA.AsInteger := fGetColigada;
  cdsConfIDMOV.AsInteger := dmMovimentos.cdsMovIDMOV.AsInteger;
  cdsConfIDPRD.AsInteger := cdsTempIDPRD.AsInteger;
  cdsConfSEQ.AsInteger := cdsTempCAIXA.AsInteger;
  cdsConfCODAUXILIAR.AsString := codigoAuxiliar;
  cdsConfPESO.AsFloat := cdsTempQTDE.AsFloat;
  cdsConfCODUND.AsString := 'CX';
  cdsConfRECCREATEDBY.AsString := fGetNomeUsuario;
  cdsConfRECCREATEDON.AsDateTime := date;
  cdsConfRECMODIFIEDBY.AsString := fGetNomeUsuario;
  cdsConfRECMODIFIEDON.AsDateTime := date;
  cdsConf.Post;

  cdsConf.ApplyUpdates(0);

  cdsConf.Close;
  cdsConf.Open;

  jvItens.Visible := false;

  if edtEntrada.CanFocus then
    edtEntrada.SetFocus;

  descricao;
end;

procedure TfrmCadIntegracaoEntradaCaixa.cdsConfNewRecord(DataSet: TDataSet);
begin
  if cdsConfSEQUENCIAL.Value = null then
    cdsConfSEQCONF.AsInteger := 1
  else
    cdsConfSEQCONF.AsInteger := cdsConfSEQUENCIAL.Value + 1;
end;

function TfrmCadIntegracaoEntradaCaixa.ConfereItemPedido(
  sCodigoAuxiliar: String): boolean;
var
  sqlAuxiliar : TSQLQuery;
begin
  CriaQuery(sqlAuxiliar);
  sqlAuxiliar.SQL.Clear;
  sqlAuxiliar.SQL.Add(' SELECT A.NSEQITMMOV '+
                      ' FROM TITMMOV A      '+
                      ' INNER JOIN TPRD B ON A.CODCOLIGADA = B.CODCOLIGADA AND A.IDPRD = B.IDPRD '+
                      ' WHERE A.CODCOLIGADA ='+ IntToStr(fGetColigada) +
                      '  AND A.IDMOV ='+ dmMovimentos.cdsMovIDMOV.AsString +
                      ' AND B.CODIGOAUXILIAR ='+ QuotedStr(sCodigoAuxiliar) );
  sqlAuxiliar.Open;
  if sqlAuxiliar.IsEmpty then
    result := false
  else
    result := true;

  sqlAuxiliar.Free;
end;

function TfrmCadIntegracaoEntradaCaixa.ConfereQtdeApontada: Double;
var
  sqlAuxiliar : TSQLQuery;
begin
  CriaQuery(sqlAuxiliar);
  sqlAuxiliar.SQL.Clear;
  sqlAuxiliar.SQL.Add (' SELECT SUM(A.QUANTIDADE) QTDE '+
                       ' FROM TITMMOV A                '+
                       ' WHERE A.CODCOLIGADA ='+ intToStr(fGetColigada) +
                       ' AND A.IDMOV ='+ dmMovimentos.cdsMovIDMOV.AsString +
                       ' AND A.CODUND = ''CX'' ');
  sqlAuxiliar.Open;
  if not (sqlAuxiliar.IsEmpty) then
    result := sqlAuxiliar.FieldByName('QTDE').AsFloat
  else
    result := 0;

  sqlAuxiliar.Free;
end;

function TfrmCadIntegracaoEntradaCaixa.ConfereQtdeProduto(
  nIdPrd: integer): boolean;
var
  sqlAuxiliar : TSQLQuery;
  TotalApontado : double;
begin
  CriaQuery(sqlAuxiliar);

  sqlAuxiliar.SQL.Add(' SELECT COUNT(A.SEQ) PESO '+
                      ' FROM ZTCONFERENCIA A '+
                      ' INNER JOIN TPRD B ON A.CODCOLIGADA = B.CODCOLIGADA AND A.IDPRD = B.IDPRD '+
                      ' WHERE A.CODCOLIGADA ='+ intToStr(fGetColigada) +
                      ' AND A.IDMOV ='+ dmMovimentos.cdsMovIDMOV.AsString +
                      ' AND A.CODUND = ''CX'' '+
                      ' AND A.IDPRD = '+ IntToStr(nIdprd) +
                      ' GROUP BY B.IDPRD');
  sqlAuxiliar.Open;
  if not SqlAuxiliar.IsEmpty then
    TotalApontado := sqlAuxiliar.FieldByName('PESO').AsFloat;

  sqlAuxiliar.Close;
  sqlAuxiliar.SQL.Clear;
  sqlAuxiliar.SQL.Add (' SELECT SUM(A.QUANTIDADE) QTDE '+
                       ' FROM TITMMOV A                '+
                       ' WHERE A.CODCOLIGADA ='+ intToStr(fGetColigada) +
                       ' AND A.IDMOV ='+ dmMovimentos.cdsMovIDMOV.AsString +
                       ' AND A.CODUND = ''CX'' '+
                       ' AND A.IDPRD = '+ IntToStr(nIdprd) );
  sqlAuxiliar.Open;
  if TotalApontado >= sqlAuxiliar.FieldByName('QTDE').AsInteger then
    result := false
  else
    result := true;

  sqlAuxiliar.Free;
end;

procedure TfrmCadIntegracaoEntradaCaixa.descricao;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText :=  ' SELECT SUM(A.QUANTIDADE) QTDE '+
                            ' FROM TITMMOV A                '+
                            ' WHERE A.CODCOLIGADA ='+ intToStr(fGetColigada) +
                            ' AND A.IDMOV ='+ dmMovimentos.cdsMovIDMOV.AsString +
                            ' AND A.CODUND = ''CX'' ';
    sqlAux1.Open;

    if not (sqlAux1.IsEmpty) then
    begin
      if (cdsConfULTIMO.Value <> null) and ( cdsConfSOMAPESOS.Value <> null) then
        lblDescricao.Caption := 'Total de Caixas: '+ cdsConfULTIMO.AsString +' / ' + sqlAux1.FieldByName('QTDE').AsString +' - '+
                                FormatFloat('##,###,###0.00', cdsConfSOMAPESOS.Value) +' Kg';
    end
    else
      lblDescricao.Caption := '';
  end;
end;

procedure TfrmCadIntegracaoEntradaCaixa.edtEntradaKeyPress(Sender: TObject;
  var Key: Char);
var

  TotalApontado : Double;
begin
  if key =#13 then
  begin
    if edtEntrada.Text <> '' then
    begin
      with dmPrincipal do
      begin
        sqlAux1.Close;
        sqlAux1.CommandText :=' SELECT A.LOTE CODIGOAUXILIAR, A.SEQ, B.CODIGOAUXILIAR, A.PESO1,       '+
                              ' B.CODUNDCONTROLE, B.IDPRD                                             '+
                              ' FROM ZTINTEGRACAO A                                                   '+
                              ' INNER JOIN TPRD B ON A.LOTE = B.CODIGOAUXILIAR                        '+
                              ' WHERE A.SEQ = '+ QuotedStr(edtEntrada.Text)                            +
                              ' AND A.SEQ NOT IN (SELECT SEQ FROM ZTCONFERENCIA )                     ';
        sqlAux1.Open;
        if not (sqlAux1.IsEmpty) then
        begin

          //confere se item está no pedido.
          if not ConfereItemPedido(sqlAux1.FieldByName('CODIGOAUXILIAR').AsString) then
          begin
            ShowMessage('Produto informado não está no movimento!');
            edtEntrada.Clear;
            exit;
          end;

          //confere se a quantidade apontada já está maior que a qtde de caixas.
          if (cdsConfULTIMO.Value <> null) then
          begin
            if cdsConfULTIMO.Value >= ConfereQtdeApontada then
            begin
              ShowMessage('Já foram lançadas todas as caixas desse pedido!');
              edtEntrada.Clear;
              exit;
            end;
          end;

          //confere se a quantidade apontada de cada produto corresponde a do pedido
          if (cdsConfULTIMO.Value <> null) then
          begin
            if not ConfereQtdeProduto(sqlAux1.FieldByName('IDPRD').AsInteger) then
            begin
              ShowMessage('Já foram lançadas todas as caixas desse produto!');
              edtEntrada.Clear;
              exit;
            end;
          end;

          cdsConf.Append;
          cdsConfCODCOLIGADA.AsInteger := fGetColigada;
          cdsConfIDMOV.AsInteger := dmMovimentos.cdsMovIDMOV.AsInteger;
          cdsConfIDPRD.AsInteger := sqlAux1.FieldByName('IDPRD').AsInteger;
          cdsConfSEQ.AsInteger := sqlAux1.FieldByName('SEQ').AsInteger;
          cdsConfCODAUXILIAR.AsString := sqlAux1.FieldByName('CODIGOAUXILIAR').AsString;
          cdsConfPESO.AsFloat := sqlAux1.FieldByName('PESO1').AsFloat;
          cdsConfCODUND.AsString := sqlAux1.FieldByName('CODUNDCONTROLE').AsString;
          cdsConfRECCREATEDBY.AsString := fGetNomeUsuario;
          cdsConfRECCREATEDON.AsDateTime := date;
          cdsConfRECMODIFIEDBY.AsString := fGetNomeUsuario;
          cdsConfRECMODIFIEDON.AsDateTime := date;
          cdsConf.Post;

          cdsConf.ApplyUpdates(0);
          edtEntrada.Clear;
        end
        else
        begin
          ShowMessage('Peso não localizado!');
          edtEntrada.Clear;
        end;
      end;
    end;
    descricao;

    cdsConf.Close;
    sqlConf.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    sqlConf.ParamByName('IDMOV').AsInteger := dmMovimentos.cdsMovIDMOV.AsInteger;
    cdsConf.Open;
  end;
end;

procedure TfrmCadIntegracaoEntradaCaixa.Excluso1Click(Sender: TObject);
begin
  cdsConf.Delete;
  cdsConf.ApplyUpdates(0);
  descricao;
end;

procedure TfrmCadIntegracaoEntradaCaixa.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  dmMovimentos.cdsSelecionados.Close;
  frmCadIntegracaoEntradaCaixa := nil;
  Action := caFree;
end;

procedure TfrmCadIntegracaoEntradaCaixa.FormCreate(Sender: TObject);
begin
  cdsTemp.CreateDataSet;
end;

procedure TfrmCadIntegracaoEntradaCaixa.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = 38 then
  begin
    dmMovimentos.cdsSelecionados.Prior;
    setaMovimento;
  end;

  if Key = 40 then
  begin
    dmMovimentos.cdsSelecionados.Next;
    SetaMovimento;
  end;

  if Key = VK_ESCAPE then
  begin
    if Application.MessageBox('Deseja Gravar os pesos ? ','CRM',MB_YESNO + MB_ICONQUESTION) = IDYES then
      btnGravarClick(sender)
    else
      self.Close;
  end;

end;

procedure TfrmCadIntegracaoEntradaCaixa.FormShow(Sender: TObject);
begin
  dmMovimentos.cdsSelecionados.Last;
  ultimo := dmMovimentos.cdsSelecionadosIDMOV.AsInteger;
  dmMovimentos.cdsSelecionados.First;

  setaMovimento;

  if edtEntrada.CanFocus then
    edtEntrada.SetFocus;
end;

procedure TfrmCadIntegracaoEntradaCaixa.Incluso1Click(Sender: TObject);
begin
  sqlPRD.Close;
  sqlPRD.DataSet.Params[0].AsInteger := dmMovimentos.cdsMovCODCOLIGADA.AsInteger;
  sqlPRD.DataSet.Params[1].AsInteger := dmMovimentos.cdsMovIDMOV.AsInteger;
  sqlPRD.Open;

  cdsTemp.Append;
  jvItens.Visible := true;
  if lcbProd.CanFocus then
    lcbProd.SetFocus;
end;

procedure TfrmCadIntegracaoEntradaCaixa.lcbProdKeyPress(Sender: TObject;
  var Key: Char);
begin
  If key = #13 then
  Begin
    //se for, passa o foco para o próximo campo, zerando o valor da variável Key
    Key:= #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;
end;

procedure TfrmCadIntegracaoEntradaCaixa.SetaMovimento;
begin
  dmMovimentos.cdsMov.Locate('IDMOV',dmMovimentos.cdsSelecionadosIDMOV.AsInteger ,[]);

  cdsConf.Close;
  sqlConf.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
  sqlConf.ParamByName('IDMOV').AsInteger := dmMovimentos.cdsMovIDMOV.AsInteger;
  cdsConf.Open;

  descricao;

  if edtEntrada.CanFocus then
    edtEntrada.SetFocus;
end;

end.
