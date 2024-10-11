unit untAlteracaoGlobal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Data.DB,
  Datasnap.DBClient, Vcl.Mask, Vcl.DBCtrls, JvExMask, JvToolEdit, JvDBControls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons;

type
  TfrmAlteracaoGlobal = class(TForm)
    Panel1: TPanel;
    pTopo: TPanel;
    cbCampos: TComboBox;
    Label1: TLabel;
    pPadroes: TPanel;
    lbValor: TLabel;
    DBEdit_Valor: TDBEdit;
    cdsTemp: TClientDataSet;
    cdsTempINTEIRO: TIntegerField;
    cdsTempSTRING: TStringField;
    cdsTempNUMERICO: TFloatField;
    dsTemp: TDataSource;
    pData: TPanel;
    dbData: TJvDBDateEdit;
    cdsTempDATA: TDateTimeField;
    pClassificacao: TPanel;
    dbedt_CODTB5FAT: TDBEdit;
    DBEdtTTB5_DESCRICAO: TDBEdit;
    cdsTempCODTB5FAT: TStringField;
    cdsTempROMANEIO: TStringField;
    Panel2: TPanel;
    btnOK: TJvXPButton;
    btnCancelar: TJvXPButton;
    procedure FormCreate(Sender: TObject);
    procedure cbCamposClick(Sender: TObject);
    procedure dbedt_CODTB5FATExit(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnOKClick(Sender: TObject);
    procedure cbCamposKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
      Matriz: array of array of string;
      function PermiteAlteracao(nomeCampo : String): boolean;
  public
    { Public declarations }
  end;

var
  frmAlteracaoGlobal: TfrmAlteracaoGlobal;

implementation

uses udmMovimentos, untFuncoes, untVisaoMovimentos;

{$R *.dfm}

procedure TfrmAlteracaoGlobal.btnCancelarClick(Sender: TObject);
begin
  self.close;
end;

procedure TfrmAlteracaoGlobal.btnOKClick(Sender: TObject);
var
  nomeCampo, tipoCampo : String;
  i, chv : integer;
begin
  tipoCampo := Matriz[cbCampos.ItemIndex, 0];
  nomeCampo := Matriz[cbCampos.ItemIndex, 1];

  for i:= 0 to frmVisaoMovimentos.cxGrid1DBTableView1.DataController.GetSelectedCount - 1 do
    begin
      chv := frmVisaoMovimentos.cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[frmVisaoMovimentos.cxGrid1DBTableView1IDMOV.Index];
      dmMovimentos.cdsMov.Locate('IDMOV', chv,[]);

      dmMovimentos.cdsMov.Edit;

      if nomeCampo = 'CODTB5FAT' then
        dmMovimentos.cdsMovCODTB5FAT.AsString := cdsTempCODTB5FAT.AsString

      else if tipoCampo = 'String' then
        dmMovimentos.cdsMov.FieldByName(nomeCampo).AsString := cdsTempSTRING.AsString

      else if tipoCampo = 'FMTBcdField' then
        dmMovimentos.cdsMov.FieldByName(nomeCampo).AsFloat := cdsTempNUMERICO.AsFloat

      else if tipoCampo = 'SQLTimeStamp' then
        dmMovimentos.cdsMov.FieldByName(nomeCampo).AsDateTime := cdsTempDATA.AsDateTime;

      dmMovimentos.cdsMov.Post;
    end;

    if (dmMovimentos.cdsMov.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao alterar registro')
    else
      ShowMessage('Dados Alterados com sucesso!');

    frmVisaoMovimentos.btnAtualizarClick(sender);
    self.Close;
end;

procedure TfrmAlteracaoGlobal.cbCamposClick(Sender: TObject);
var
  nomeCampo, tipoCampo : String;
begin
  lbValor.Visible := true;

  tipoCampo := Matriz[cbCampos.ItemIndex, 0];
  nomeCampo := Matriz[cbCampos.ItemIndex, 1];

  pPadroes.Visible := false;
  pData.Visible := false;


  DBEdit_Valor.DataField := '';

  if nomeCampo = 'CODTB5FAT' then
    pClassificacao.Visible := true

  else if tipoCampo = 'String' then
  begin
    pPadroes.Visible := true;
    DBEdit_Valor.DataField := 'STRING';
  end

  else if tipoCampo = 'FMTBcdField' then
  begin
    pPadroes.Visible := true;
    DBEdit_Valor.DataField := 'NUMERICO';
  end

  else if tipoCampo = 'SQLTimeStamp' then
  begin
    pData.Visible := true;
  end;

end;

procedure TfrmAlteracaoGlobal.cbCamposKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    Perform(Wm_NextDlgCtl,0,0);
end;

procedure TfrmAlteracaoGlobal.dbedt_CODTB5FATExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(cdsTemp,'TTB5','CODTB5FAT',['CODTB5FAT','ROMANEIO'],['CODTB5FAT','DESCRICAO'],['Código','Nome'], ' ', Sender);

  dbedt_CODTB5FAT.Modified := false;
  DBEdtTTB5_DESCRICAO.Modified := false;
end;

procedure TfrmAlteracaoGlobal.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmAlteracaoGlobal := nil;
  action := caFree;
end;

procedure TfrmAlteracaoGlobal.FormCreate(Sender: TObject);
var
  i, x : integer;
begin

  with dmMovimentos do
  begin
    x:= 0;
    for i := 0 to Pred(cdsMov.FieldCount) do
    begin
      if (cdsMov.Fields[i].Tag = 1) and (PermiteAlteracao(cdsMov.Fields[i].FieldName)) then
      begin
        if x = 0 then
          SetLength( Matriz, 1)
        else
          SetLength( Matriz, x + 1);

        SetLength( Matriz[x], 2 );
        Matriz[x, 0] := FieldTypeNames[cdsMov.Fields[i].DataType];
        Matriz[x, 1] := cdsMov.Fields[i].FieldName;

        cbCampos.Items.Add(cdsMov.Fields[i].DisplayName);
        x:= x + 1;
      end;
    end;
  end;

  cdsTemp.CreateDataSet;
  cdsTemp.Close;
  cdsTemp.Open;
  cdsTemp.Append;
end;

function TfrmAlteracaoGlobal.PermiteAlteracao(nomeCampo: String): boolean;
begin
  if (nomeCampo = 'CODTB5FAT') or
     (nomeCampo = 'DATAEMISSAO')  or
     (nomeCampo = 'DATASAIDA') or
     (nomeCampo = 'DATAMOVIMENTO') or
     (nomeCampo = 'OBSERVACAO') or
     (nomeCampo = 'VALORBRUTO') or
     (nomeCampo = 'VALOROUTROS') or
     (nomeCampo = 'VALORLIQUIDO') or
     (nomeCampo = 'VALORBRUTOINTERNO') or
     (nomeCampo = 'DATAENTREGA') or
     (nomeCampo = 'VALORFRETE') or
     (nomeCampo = 'VALORDESC') or
     (nomeCampo = 'VALORDESP') or
     (nomeCampo = 'VALORSEGURO') or
     (nomeCampo = 'VALOREXTRA2') or
     (nomeCampo = 'VALORBRUTOORIG') or
     (nomeCampo = 'PLACA')
  then
    result := true
  else
    result := false;
end;

end.
