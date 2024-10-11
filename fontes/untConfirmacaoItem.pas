unit untConfirmacaoItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.DBCtrls, Vcl.StdCtrls, Vcl.ExtCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.Mask, Data.DB,
  Datasnap.DBClient, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkiniMaginary,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Data.DBXMSSQL, SimpleDS;

type
  TfrmConfirmacaoItem = class(TForm)
    Panel1: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    DBText1: TDBText;
    DBText2: TDBText;
    Panel2: TPanel;
    btnOK: TJvXPButton;
    btnCancelar: TJvXPButton;
    cdsTemp: TClientDataSet;
    cdsTempQTDE: TFloatField;
    dsTemp: TDataSource;
    bdeCodAux: TDBEdit;
    Label5: TLabel;
    Label4: TLabel;
    bdeQtde: TDBEdit;
    dbePreco: TDBEdit;
    Label6: TLabel;
    Label7: TLabel;
    lcbUnidade: TcxDBLookupComboBox;
    dbeObs: TDBEdit;
    Label8: TLabel;
    cdsTempCODAUXILIAR: TStringField;
    cdsTempPRECO: TFloatField;
    cdsTempUNIDADE: TStringField;
    cdsTempOBSERVACAO: TStringField;
    sqlUnd: TSimpleDataSet;
    sqlUndCODUND: TStringField;
    dtsUnd: TDataSource;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure bdeCodAuxExit(Sender: TObject);
    procedure bdeCodAuxKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmConfirmacaoItem: TfrmConfirmacaoItem;

implementation

uses udmMovimentos, untFuncoes, udmPrincipal, untCadMovimentos;

{$R *.dfm}

procedure TfrmConfirmacaoItem.bdeCodAuxExit(Sender: TObject);
begin
  if bdeCodAux.Text <> '' then
  begin
    dmPrincipal.sqlAux1.Close;
    dmPrincipal.sqlAux1.CommandText :=
                                     ' SELECT IDPRD, PRECO1, CODUNDCONTROLE, CODTB2FAT, CODTB3FAT, CODTB4FAT '+
                                     ' FROM TPRD '+
                                     ' WHERE CODCOLIGADA ='+ intToStr(fGetColigada) +
                                     ' AND CODIGOAUXILIAR = '+ QuotedStr(bdeCodAux.Text) +
                                     ' AND LEN(CODIGOPRD) > 11';
    dmPrincipal.sqlAux1.Open;

    if not (dmPrincipal.sqlAux1.IsEmpty) then
    begin
        dmMovimentos.sqlDadosPrd.Close;
        dmMovimentos.sqlDadosPrd.DataSet.Params[0].AsInteger := fGetColigada;
        dmMovimentos.sqlDadosPrd.DataSet.Params[1].AsInteger := dmPrincipal.sqlAux1.FieldByName('IDPRD').AsInteger;
        dmMovimentos.sqlDadosPrd.Open;

        if not dmMovimentos.sqlDadosPrd.IsEmpty then
        begin
          if cdsTemp.State in ([dsEdit, dsInsert]) then
          begin
            if not (cdsTempPRECO.AsFloat > 0) then
              cdsTempPRECO.AsFloat := dmPrincipal.sqlAux1.FieldByName('PRECO1').AsFloat;

            cdsTempUNIDADE.AsString := dmPrincipal.sqlAux1.FieldByName('CODUNDCONTROLE').AsString;
          end;
        end;

    end;
  end;
end;

procedure TfrmConfirmacaoItem.bdeCodAuxKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    Perform(Wm_NextDlgCtl,0,0);
end;

procedure TfrmConfirmacaoItem.btnCancelarClick(Sender: TObject);
begin
  if assigned(frmCadMovimentos) then
  begin
    frmCadMovimentos.qtdeItem := 0;
    self.Close;
  end;
end;

procedure TfrmConfirmacaoItem.btnOKClick(Sender: TObject);
begin
  if cdsTemp.State in ([dsEdit, dsInsert]) then
    cdsTemp.Post;

  if not (dmPrincipal.sqlAux1.FieldByName('IDPRD').AsInteger > 0) then
  begin
    ShowMessage('Produto não informado ou não localizado.');
    exit;
  end;

  if not (cdsTempQTDE.AsFloat > 0) then
  begin
    ShowMessage('Quantidade do produto não informada.');
    exit;
  end;

  if not (cdsTempPRECO.AsFloat > 0) then
  begin
    ShowMessage('Preço do Produto não informado.');
    exit;
  end;

  dmMovimentos.cdsItmMov.Append;
  dmMovimentos.cdsItmMovIDPRD.AsInteger := dmPrincipal.sqlAux1.FieldByName('IDPRD').AsInteger;
  dmMovimentos.cdsItmMovPRECOUNITARIO.AsFloat := cdsTempPRECO.AsFloat;
  dmMovimentos.cdsItmMovCODUND.AsString := cdsTempUNIDADE.AsString;
  dmMovimentos.cdsItmMovQUANTIDADE.AsFloat := cdsTempQTDE.AsFloat;
  dmMovimentos.cdsItmMovVALORTOTALITEM.AsFloat := dmMovimentos.cdsItmMovPRECOUNITARIO.AsFloat *
                                                  dmMovimentos.cdsItmMovQUANTIDADE.AsFloat;
  if cdsTempOBSERVACAO.AsString <> '' then
    dmMovimentos.cdsItmMovCAMPOLIVRE.AsString := cdsTempOBSERVACAO.AsString;

  dmMovimentos.cdsItmMovCODTB2FAT.AsString := dmPrincipal.sqlAux1.FieldByName('CODTB2FAT').AsString;
  dmMovimentos.cdsItmMovCODTB3FAT.AsString := dmPrincipal.sqlAux1.FieldByName('CODTB3FAT').AsString;
  dmMovimentos.cdsItmMovCODTB4FAT.AsString := dmPrincipal.sqlAux1.FieldByName('CODTB4FAT').AsString;

  dmMovimentos.cdsItmMov.Post;

  if (dmMovimentos.cdsItmMov.ApplyUpdates(0) > 0) then
    raise Exception.Create('Erro ao incluir produto');

  dmMovimentos.cdsItmMov.Close;
  dmMovimentos.cdsItmMov.Open;

  cdsTemp.Append;

  dmMovimentos.sqlDadosPrd.Close;

  if bdeCodAux.CanFocus then
    bdeCodAux.SetFocus;
end;

procedure TfrmConfirmacaoItem.FormActivate(Sender: TObject);
begin
  if bdeCodAux.CanFocus then
    bdeCodAux.SetFocus;
end;

procedure TfrmConfirmacaoItem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmConfirmacaoItem := nil;
  Action := caFree;
end;

procedure TfrmConfirmacaoItem.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    btnCancelarClick(sender);

  if Key =  VK_F2 then
    btnOKClick(sender);
end;

procedure TfrmConfirmacaoItem.FormShow(Sender: TObject);
begin
  cdsTemp.CreateDataSet;
  cdsTemp.Close;
  cdsTemp.Open;
  cdsTemp.Append;

  sqlUnd.Close;
  sqlUnd.Open;
end;

end.
