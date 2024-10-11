unit untCadIntegracaoEntrada;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkiniMaginary,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  Data.DB, cxDBData, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls, cxSplitter,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls, Datasnap.DBClient, Data.SQLExpr,
  cxNavigator, Data.FMTBcd, Datasnap.Provider, Vcl.Menus, JvExControls,
  JvXPCore, JvXPButtons;

type
  TfrmCadIntegracaoEntrada = class(TForm)
    pFundo: TPanel;
    pItens: TPanel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    Label1: TLabel;
    cxSplitter1: TcxSplitter;
    Panel2: TPanel;
    Label2: TLabel;
    Panel3: TPanel;
    DBText1: TDBText;
    DBText2: TDBText;
    Label4: TLabel;
    Label3: TLabel;
    GroupBox1: TGroupBox;
    dbeCodigo: TDBEdit;
    dbePeso: TDBEdit;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    Panel4: TPanel;
    cdsConferencia: TClientDataSet;
    cdsConferenciaCODIGOAUXILIAR: TStringField;
    cdsConferenciaDESCRICAO: TStringField;
    cdsConferenciaQUANTIDADE: TFloatField;
    cdsConferenciaCODUNDCOMPRA: TStringField;
    cdsConferenciaPESOAPONTADO: TFloatField;
    cdsConferenciaQTDEAPONTADA: TIntegerField;
    dsConferencia: TDataSource;
    cxGrid1DBTableView1CODIGOAUXILIAR: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1QUANTIDADE: TcxGridDBColumn;
    cxGrid1DBTableView1CODUNDCOMPRA: TcxGridDBColumn;
    cxGrid1DBTableView1PESOAPONTADO: TcxGridDBColumn;
    cxGrid1DBTableView1QTDEAPONTADA: TcxGridDBColumn;
    cdsTemp: TClientDataSet;
    dsTemp: TDataSource;
    cdsTempPESO: TFloatField;
    cdsTempCODIGOAUXILIAR: TStringField;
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
    dsConf: TDataSource;
    cxGridDBTableView1SEQ: TcxGridDBColumn;
    cxGridDBTableView1CODAUXILIAR: TcxGridDBColumn;
    cxGridDBTableView1PESO: TcxGridDBColumn;
    cdsConferenciaIDPRD: TIntegerField;
    cdsConferenciaNSEQITMMOV: TIntegerField;
    cdsConfSEQCONF: TIntegerField;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    Panel1: TPanel;
    lblDescricao: TLabel;
    cdsConfULTIMO: TAggregateField;
    PopupMenu1: TPopupMenu;
    Deletar1: TMenuItem;
    btnCancelar: TJvXPButton;
    btnGravar: TJvXPButton;
    cdsConferenciaIDMOV: TIntegerField;
    btnRecarregar: TJvXPButton;
    PopupMenu2: TPopupMenu;
    EditarProduto1: TMenuItem;
    ExcluirProduto1: TMenuItem;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure dbeCodigoExit(Sender: TObject);
    procedure dbeCodigoKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure dbePesoKeyPress(Sender: TObject; var Key: Char);
    procedure cdsConfNewRecord(DataSet: TDataSet);
    procedure Deletar1Click(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnGravarClick(Sender: TObject);
    procedure btnRecarregarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure EditarProduto1Click(Sender: TObject);
    procedure ExcluirProduto1Click(Sender: TObject);
  private
    { Private declarations }
    procedure carregaConferencia;
    procedure descricao;
    function pesoApontado(idmov, idprd : integer): double;
    function qtdeApontado(idmov, idprd : integer): integer;
    function verificaPesos: boolean;
    procedure AtualizaQtde;
  public
    { Public declarations }
  end;

var
  frmCadIntegracaoEntrada: TfrmCadIntegracaoEntrada;

implementation

uses untFuncoes, udmMovimentos, udmPrincipal, untcadItmMovimentos;

{$R *.dfm}

procedure TfrmCadIntegracaoEntrada.btnCancelarClick(Sender: TObject);
begin
  self.Close;
end;

procedure TfrmCadIntegracaoEntrada.btnGravarClick(Sender: TObject);
var
  peso:String;
begin
  if cdsConferencia.State in [dsEdit, dsInsert] then
    cdsConferencia.Post;

  cdsConferencia.filtered := false;
  cdsConferencia.Filter := '';
  cdsConferencia.filtered := true;

  if not (cdsConferencia.IsEmpty) then
  begin
    cdsConferencia.First;
    while not cdsConferencia.Eof do
    begin
      peso := StringReplace(cdsConferenciaPESOAPONTADO.AsString,'.', '', [rfReplaceAll, rfIgnoreCase]);
      peso := StringReplace(peso,',', '.', [rfReplaceAll, rfIgnoreCase]);

      SQLExecute(' UPDATE TITMMOV SET QTDUNDPEDIDO ='+ peso      +
                 ' WHERE CODCOLIGADA = '+ intToStr(fGetColigada) +
                 ' AND IDMOV = '+ cdsConferenciaIDMOV.AsString   +
                 ' AND IDPRD = '+ cdsConferenciaIDPRD.AsString  );

      cdsConferencia.Next;
    end;

    cdsConf.ApplyUpdates(0);
  end;
  ShowMessage('Pesos Gravados com sucesso!');
  self.Close;
end;

procedure TfrmCadIntegracaoEntrada.btnRecarregarClick(Sender: TObject);
begin
  cdsConferencia.EmptyDataSet;
  cdsConferencia.Filter := '';

  cdsConf.Filter := '';

  carregaConferencia;

  cdsConferencia.Close;
  cdsConferencia.Open;

  cdsConf.Close;
  sqlConf.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
  sqlConf.ParamByName('IDMOV').AsInteger := dmMovimentos.cdsMovIDMOV.AsInteger;
  cdsConf.Open;
end;

procedure TfrmCadIntegracaoEntrada.carregaConferencia;
var
  qryConsulta : TSQLQuery;
begin
  CriaQuery(qryConsulta);
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add(' SELECT B.CODIGOAUXILIAR, B.DESCRICAO, A.QUANTIDADE,            '+
                      ' B.CODUNDCONTROLE, A.QTDUNDPEDIDO, A.IDPRD, A.NSEQITMMOV, A.IDMOV '+
                      ' FROM TITMMOV A (NOLOCK)                                        '+
                      ' INNER JOIN TPRD B (NOLOCK) ON A.CODCOLIGADA = B.CODCOLIGADA    '+
                      ' AND A.IDPRD = B.IDPRD                                          '+
                      ' WHERE A.CODCOLIGADA ='+ intToStr(fGetColigada)                  +
                      ' AND A.IDMOV ='+ dmMovimentos.cdsMovIDMOV.AsString               +
                      ' AND B.CODUNDCOMPRA <> ''CX''                                   ');
  qryConsulta.Open;

  if not (qryConsulta.IsEmpty) then
  begin
    qryConsulta.First;
    while not qryConsulta.Eof do
    begin
      cdsConferencia.Append;
      cdsConferenciaCODIGOAUXILIAR.AsString := qryConsulta.FieldByName('CODIGOAUXILIAR').AsString;
      cdsConferenciaDESCRICAO.AsString := qryConsulta.FieldByName('DESCRICAO').AsString;
      cdsConferenciaQUANTIDADE.AsFloat := qryConsulta.FieldByName('QUANTIDADE').AsFloat;
      cdsConferenciaCODUNDCOMPRA.AsString := qryConsulta.FieldByName('CODUNDCONTROLE').AsString;
      cdsConferenciaPESOAPONTADO.AsFloat := pesoApontado(qryConsulta.FieldByName('IDMOV').AsInteger,
                                                         qryConsulta.FieldByName('IDPRD').AsInteger);
      cdsConferenciaQTDEAPONTADA.AsInteger := qtdeApontado(qryConsulta.FieldByName('IDMOV').AsInteger,
                                                           qryConsulta.FieldByName('IDPRD').AsInteger);
      cdsConferenciaIDPRD.AsInteger := qryConsulta.FieldByName('IDPRD').AsInteger;
      cdsConferenciaNSEQITMMOV.AsInteger := qryConsulta.FieldByName('NSEQITMMOV').AsInteger;
      cdsConferenciaIDMOV.AsInteger := qryConsulta.FieldByName('IDMOV').AsInteger;
      cdsConferencia.Post;

      qryConsulta.Next;
    end;
  end;

  qryConsulta.Free;
  descricao;
end;

procedure TfrmCadIntegracaoEntrada.cdsConfNewRecord(DataSet: TDataSet);
begin
  if cdsConfULTIMO.Value = null then
    cdsConfSEQCONF.AsInteger := 1
  else
    cdsConfSEQCONF.AsInteger := cdsConfULTIMO.Value + 1;
end;

procedure TfrmCadIntegracaoEntrada.dbeCodigoExit(Sender: TObject);
begin
  if cdsTempCODIGOAUXILIAR.AsString <> '' then
  begin
    cdsConferencia.Locate('CODIGOAUXILIAR', cdsTempCODIGOAUXILIAR.AsString, []);
  end;

  descricao;
end;

procedure TfrmCadIntegracaoEntrada.dbeCodigoKeyPress(Sender: TObject;
  var Key: Char);
begin
  If key = #13 then
  Begin
    //se for, passa o foco para o próximo campo, zerando o valor da variável Key
    Key:= #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;
end;

procedure TfrmCadIntegracaoEntrada.dbePesoKeyPress(Sender: TObject;
  var Key: Char);
begin
  if key = #13 then
  begin
    if (cdsTemp.State in [dsEdit, dsInsert]) then
      cdsTemp.Post;

    if cdsTempCODIGOAUXILIAR.AsString <> '' then
    begin

      if verificaPesos then
      begin
        ShowMessage('Já foram lançados o total de quantidade para esse produto!');
        exit;
      end;

      if not (cdsConf.State in [dsEdit, dsInsert]) then
        cdsConf.Append;

      cdsConfCODCOLIGADA.AsInteger := fGetColigada;
      cdsConfIDMOV.AsInteger := dmMovimentos.cdsMovIDMOV.AsInteger;
      cdsConfIDPRD.AsInteger := cdsConferenciaIDPRD.AsInteger;
      cdsConfSEQ.AsInteger := cdsConferenciaNSEQITMMOV.AsInteger;
      cdsConfCODAUXILIAR.AsString := cdsConferenciaCODIGOAUXILIAR.AsString;
      cdsConfPESO.AsFloat := cdsTempPESO.AsFloat;
      cdsConfCODUND.AsString := cdsConferenciaCODUNDCOMPRA.AsString;
      cdsConfRECCREATEDBY.AsString := fGetNomeUsuario;
      cdsConfRECCREATEDON.AsDateTime := now;
      cdsConfRECMODIFIEDBY.AsString := fGetNomeUsuario;
      cdsConfRECMODIFIEDON.AsDateTime := now;

      cdsConf.Post;

      cdsConferencia.Edit;
      cdsConferenciaPESOAPONTADO.AsFloat := cdsConferenciaPESOAPONTADO.AsFloat + cdsTempPESO.AsFloat;
      cdsConferenciaQTDEAPONTADA.AsInteger := cdsConferenciaQTDEAPONTADA.AsInteger + 1;
      cdsConferencia.Post;

      if not (cdsTemp.State in [dsEdit, dsInsert]) then
        cdsTemp.Edit;

      cdsTempPESO.AsString := '';

      if dbePeso.CanFocus then
        dbePeso.SetFocus;

    end
    else
      ShowMessage('Produto não informado!');
  end;
  descricao;
end;

procedure TfrmCadIntegracaoEntrada.Deletar1Click(Sender: TObject);
begin
  if not (cdsConf.IsEmpty)  then
  begin
    cdsConferencia.Locate('CODIGOAUXILIAR', cdsConfCODAUXILIAR.AsString, []);

    if not(cdsConferencia.State in [dsEdit, dsInsert]) then
      cdsConferencia.Edit;

    cdsConferenciaPESOAPONTADO.AsFloat := cdsConferenciaPESOAPONTADO.AsFloat - cdsConfPESO.AsFloat;
    cdsConferenciaQTDEAPONTADA.AsInteger := cdsConferenciaQTDEAPONTADA.AsInteger - 1;

    cdsConferencia.Post;

    cdsConf.Delete;

    descricao;
  end;
end;

procedure TfrmCadIntegracaoEntrada.descricao;
begin
  if not (cdsConferencia.IsEmpty) then
    lblDescricao.Caption := cdsConferenciaQTDEAPONTADA.AsString +' / '+ cdsConferenciaQUANTIDADE.AsString +' - '+
                            FormatFloat('##,###,###0.00',cdsConferenciaPESOAPONTADO.AsFloat) +' Kg'
  else
    lblDescricao.Caption := '';
end;

procedure TfrmCadIntegracaoEntrada.EditarProduto1Click(Sender: TObject);
begin
  if frmCadItmMovimentos <> nil then
  begin
     frmCadItmMovimentos.ShowModal
  end
  else
  begin
     Application.CreateForm(TfrmCadItmMovimentos,  frmCadItmMovimentos);
     frmCadItmMovimentos.ShowModal;
  end;

  AtualizaQtde;
end;

procedure TfrmCadIntegracaoEntrada.ExcluirProduto1Click(Sender: TObject);
begin
  if cdsConferenciaNSEQITMMOV.AsInteger > 0 then
  begin
    if Application.MessageBox('Você tem certeza que deseja excluir este produto ?','CRM',mb_yesno + mb_iconquestion) = idyes then
    begin
      with dmMovimentos.cdsItmMov do
      if (FieldByName('NSEQITMMOV').AsInteger > 0) then
      begin
        Delete;
        if (ApplyUpdates(0) > 0) then
          raise Exception.Create('Erro ao excluir registro');
      end;

      cdsConferencia.Delete;
    end;
  end;

end;

procedure TfrmCadIntegracaoEntrada.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmCadIntegracaoEntrada := nil;
  action := caFree;
end;

procedure TfrmCadIntegracaoEntrada.FormCreate(Sender: TObject);
begin
  cdsConferencia.CreateDataSet;
  cdsConferencia.Close;
  cdsConferencia.Open;

  carregaConferencia;

  cdsTemp.CreateDataSet;
  cdsTemp.Close;
  cdsTemp.Open;
end;

procedure TfrmCadIntegracaoEntrada.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
  begin
    if Application.MessageBox('Deseja Gravar os pesos ? ','CRM',MB_YESNO + MB_ICONQUESTION) = IDYES then
      btnGravarClick(sender)
    else
      self.Close;
  end;
end;

procedure TfrmCadIntegracaoEntrada.FormShow(Sender: TObject);
begin
  cdsConf.Close;
  sqlConf.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
  sqlConf.ParamByName('IDMOV').AsInteger := dmMovimentos.cdsMovIDMOV.AsInteger;
  cdsConf.Open;

  if dbeCodigo.CanFocus then
    dbeCodigo.SetFocus;
end;


function TfrmCadIntegracaoEntrada.pesoApontado(idmov, idprd: integer): double;
var
  qryConsulta : TSQLQuery;
begin
  CriaQuery(qryConsulta);
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add(' SELECT SUM(PESO) QTDEAPONTADA '+
                      ' FROM ZTCONFERENCIA            '+
                      ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                      ' AND IDMOV ='+ IntToStr(idmov) +
                      ' AND IDPRD ='+ IntToStr(idprd) );
  qryConsulta.Open;
  if not (qryConsulta.IsEmpty) then
    result := qryConsulta.FieldByName('QTDEAPONTADA').AsFloat
  else
    result := 0;

  qryConsulta.Free;
end;

function TfrmCadIntegracaoEntrada.qtdeApontado(idmov, idprd: integer): integer;
var
  qryConsulta : TSQLQuery;
begin
  CriaQuery(qryConsulta);
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add(' SELECT COUNT(IDPRD) QTDEAPONTADA '+
                      ' FROM ZTCONFERENCIA            '+
                      ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                      ' AND IDMOV ='+ IntToStr(idmov) +
                      ' AND IDPRD ='+ IntToStr(idprd) );
  qryConsulta.Open;
  if not (qryConsulta.IsEmpty) then
    result := qryConsulta.FieldByName('QTDEAPONTADA').AsInteger
  else
    result := 0;

  qryConsulta.Free;
end;

function TfrmCadIntegracaoEntrada.verificaPesos: boolean;
begin
  if cdsConferenciaQTDEAPONTADA.AsInteger = cdsConferenciaQUANTIDADE.AsInteger then
    result := true
  else
    result := false;
end;

procedure TfrmCadIntegracaoEntrada.AtualizaQtde;
var
  qryConsulta : TSQLQuery;
begin
  CriaQuery(qryConsulta);
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add(' SELECT B.CODIGOAUXILIAR, B.DESCRICAO, A.QUANTIDADE,            '+
                      ' B.CODUNDCONTROLE, A.QTDUNDPEDIDO, A.IDPRD, A.NSEQITMMOV, A.IDMOV '+
                      ' FROM TITMMOV A (NOLOCK)                                        '+
                      ' INNER JOIN TPRD B (NOLOCK) ON A.CODCOLIGADA = B.CODCOLIGADA    '+
                      ' AND A.IDPRD = B.IDPRD                                          '+
                      ' WHERE A.CODCOLIGADA ='+ intToStr(fGetColigada)                  +
                      ' AND A.IDMOV ='+ dmMovimentos.cdsMovIDMOV.AsString               +
                      ' AND B.CODUNDCOMPRA <> ''CX''                                   ');
  qryConsulta.Open;

  if not (qryConsulta.IsEmpty) then
  begin
    qryConsulta.First;
    while not qryConsulta.Eof do
    begin
      cdsConferencia.Locate('NSEQITMMOV', qryConsulta.FieldByName('NSEQITMMOV').AsInteger, [] );

      cdsConferencia.Edit;
      cdsConferenciaQUANTIDADE.AsFloat := qryConsulta.FieldByName('QUANTIDADE').AsFloat;
      cdsConferencia.Post;

      qryConsulta.Next;
    end;
  end;

  qryConsulta.Free;
  descricao;
end;

end.
