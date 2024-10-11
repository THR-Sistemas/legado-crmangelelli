unit untParametros;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, Vcl.ComCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore,dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters,dxSkinscxPCPainter, cxPCdxBarPopupMenu, Vcl.StdCtrls,
  Vcl.DBCtrls, cxPC, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons,
  Vcl.ExtCtrls,DB, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxEdit, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxContainer, cxGroupBox,
  Vcl.Mask, JvDBLookup, JvExMask, JvToolEdit, JvDBControls, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  dxSkiniMaginary, cxCheckBox, SQLExpr, cxNavigator;

type
  TfrmParametros = class(TfrmBase)
    Panel2: TPanel;
    Label2: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    DBCheckBox1: TDBCheckBox;
    DBCheckBox2: TDBCheckBox;
    cxTabSheet2: TcxTabSheet;
    PageControl2: TPageControl;
    TabSheet2: TTabSheet;
    pFundo: TPanel;
    Panel1: TPanel;
    Label1: TLabel;
    cxGrid_MovEnt: TcxGrid;
    cxGrid_MovEntDBTableView1: TcxGridDBTableView;
    cxGrid_MovEntDBTableView1CODTMV: TcxGridDBColumn;
    cxGrid_MovEntDBTableView1NOME: TcxGridDBColumn;
    cxGrid_MovEntLevel1: TcxGridLevel;
    Panel4: TPanel;
    btnAdicionarMov: TJvXPButton;
    btnExcluirMov: TJvXPButton;
    Panel3: TPanel;
    radio: TLabel;
    cxGrid_CRMMovEnt: TcxGrid;
    cxGrid_CRMMovEntDBTableView1: TcxGridDBTableView;
    cxGrid_CRMMovEntDBTableView1CODTMV: TcxGridDBColumn;
    cxGrid_CRMMovEntDBTableView1NOME: TcxGridDBColumn;
    cxGrid_CRMMovEntLevel1: TcxGridLevel;
    rgTipo: TRadioGroup;
    DBEdit1: TDBEdit;
    Label3: TLabel;
    Label5: TLabel;
    cxTabSheet3: TcxTabSheet;
    GroupBox5: TGroupBox;
    DBEdit4: TDBEdit;
    Label7: TLabel;
    GroupBox1: TGroupBox;
    DBEdit2: TDBEdit;
    Label4: TLabel;
    DBEdit3: TDBEdit;
    Label6: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormPaint(Sender: TObject);
    procedure btnAdicionarMovClick(Sender: TObject);
    procedure btnExcluirMovClick(Sender: TObject);
    procedure SetaEntradaSaida;
    procedure rgTipoClick(Sender: TObject);
    procedure cxTabSheet2Show(Sender: TObject);
  private
    { Private declarations }
    sqlMovEnt, sqlCRMMovEnt : String;
  public
    { Public declarations }
  end;

var
  frmParametros: TfrmParametros;

implementation

{$R *.dfm}

uses udmPrincipal,untFuncoes, udmParametros;

procedure TfrmParametros.btnAdicionarMovClick(Sender: TObject);
var
  i : integer;
  chv : String;
  qryAux : TSQLQuery;
begin
  CriaQuery(qryAux);
  for i:= 0 to cxGrid_MovEntDBTableView1.DataController.GetSelectedCount - 1 do
  begin
     chv  :=  cxGrid_MovEntDBTableView1.Controller.SelectedRecords[i].Values[cxGrid_MovEntDBTableView1CODTMV.Index];
     dmPrincipal.sdsMovEnt.Locate('CODTMV', chv,[]);
     //
     if rgTipo.ItemIndex = 2 then
        qryAux.CommandText :=' INSERT INTO CRMMOVANALISECLI (CODCOLIGADA, CODTMV, USUARIO, DATACRIACAO) VALUES ( '+
                          IntToStr(fGetColigada) +', '+ QuotedStr(chv) +', '+ QuotedStr(fGetNomeUsuario) +', GETDATE() )'
     else
        qryAux.CommandText :=' INSERT INTO CRMMOVIMENTO (CODCOLIGADA, CODTMV, USUARIO, DATACRIACAO) VALUES ( '+
                          IntToStr(fGetColigada) +', '+ QuotedStr(chv) +', '+ QuotedStr(fGetNomeUsuario) +', GETDATE() )';
     try
       qryAux.ExecSQL();
     except
     end;
  end;
  qryAux.Free;

  with dmPrincipal do
  begin
    sdsMovEnt.Close;
    sdsMovEnt.DataSet.CommandText := sqlMovEnt;
    sdsMovEnt.Open;
    //
    sdsCRMMovEnt.Close;
    sdsCRMMovEnt.DataSet.CommandText := sqlCRMMovEnt;
    sdsCRMMovEnt.Open;
  end;
end;

procedure TfrmParametros.btnCancelarClick(Sender: TObject);
begin
  inherited;
   if dmParametros.cdsParametros.State in [dsInsert,dsEdit]  then
    dmParametros.cdsParametros.Cancel;
   Close;
end;

procedure TfrmParametros.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if dmParametros.cdsParametros.State in [dsInsert,dsEdit]  then
    dmParametros.cdsParametros.Post;

  dmPrincipal.cdsParametros.Close;
  dmPrincipal.cdsParametros.Params[0].Value := fGetColigada;
  dmPrincipal.cdsParametros.Open;
  close;
end;

procedure TfrmParametros.btnExcluirMovClick(Sender: TObject);
var
  i : integer;
  chv : String;
  qryAux : TSQLQuery;
begin
  CriaQuery(qryAux);
  for i:= 0 to cxGrid_CRMMovEntDBTableView1.DataController.GetSelectedCount - 1 do
  begin
     chv  :=  cxGrid_CRMMovEntDBTableView1.Controller.SelectedRecords[i].Values[cxGrid_CRMMovEntDBTableView1CODTMV.Index];
     dmPrincipal.sdsCRMMovEnt.Locate('CODTMV', chv,[]);
     //
     if rgTipo.ItemIndex = 2 then
       qryAux.CommandText :=' DELETE FROM CRMMOVANALISECLI WHERE CODTMV = ' + QuotedStr(chv) +
                          ' AND CODCOLIGADA = ' + IntToStr(fGetColigada)
     else
       qryAux.CommandText :=' DELETE FROM CRMMOVIMENTO WHERE CODTMV = ' + QuotedStr(chv) +
                          ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
     try
       qryAux.ExecSQL();
     except
     end;
  end;
  qryAux.Free;

  with dmPrincipal do
  begin
    sdsMovEnt.Close;
    sdsMovEnt.DataSet.CommandText := sqlMovEnt;
    sdsMovEnt.Open;
    //
    sdsCRMMovEnt.Close;
    sdsCRMMovEnt.DataSet.CommandText := sqlCRMMovEnt;
    sdsCRMMovEnt.Open;
  end;
end;

procedure TfrmParametros.cxTabSheet2Show(Sender: TObject);
begin
  setaEntradaSaida;
  with dmPrincipal do
  begin
    sdsMovEnt.Close;
    sdsMovEnt.DataSet.CommandText := sqlMovEnt;
    sdsMovEnt.Open;
    //
    sdsCRMMovEnt.Close;
    sdsCRMMovEnt.DataSet.CommandText := sqlCRMMovEnt;
    sdsCRMMovEnt.Open;
  end;
end;

procedure TfrmParametros.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmParametros := nil;
  FreeAndNil(dmParametros);
end;

procedure TfrmParametros.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmParametros,dmParametros);

  With dmParametros do
  begin
    cdsParametros.Close;
    cdsParametros.Params[0].Value := fGetColigada;
    cdsParametros.Open;
  end;

end;

procedure TfrmParametros.FormPaint(Sender: TObject);
begin
  inherited;
 // self.Top := fAjustaTop(self.Height);
end;



procedure TfrmParametros.rgTipoClick(Sender: TObject);
begin
  setaEntradaSaida;
  with dmPrincipal do
  begin
    sdsMovEnt.Close;
    sdsMovEnt.DataSet.CommandText := sqlMovEnt;
    sdsMovEnt.Open;
    //
    sdsCRMMovEnt.Close;
    sdsCRMMovEnt.DataSet.CommandText := sqlCRMMovEnt;
    sdsCRMMovEnt.Open;
  end;
end;

procedure TfrmParametros.SetaEntradaSaida;
begin
  if rgTipo.ItemIndex = 0 then
  begin
    sqlMovEnt  := ' SELECT  CODTMV, NOME              '+
                  ' FROM TTMV                         '+
                  ' WHERE CODTMV LIKE ''1.%''         '+
                  ' AND LEN(CODTMV) > 4               '+
                  ' AND CODTMV NOT IN (               '+
                  '   SELECT CODTMV                   '+
                  '   FROM CRMMOVIMENTO               '+
                  '   WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                  ' )                                 '+
                  ' AND CODCOLIGADA  ='+ IntToStr(fGetColigada) +
                  ' GROUP BY CODTMV, NOME             ';

    sqlCRMMovEnt := ' SELECT A.CODTMV, B.NOME                   '+
                    ' FROM CRMMOVIMENTO A                       '+
                    ' INNER JOIN TTMV B ON A.CODTMV = B.CODTMV  '+
                    ' AND B.CODCOLIGADA = A.CODCOLIGADA         '+
                    ' WHERE A.CODTMV LIKE ''1.%''               '+
                    ' AND LEN(A.CODTMV) > 4                     '+
                    ' AND A.CODCOLIGADA ='+ IntToStr(fGetColigada) +
                    ' GROUP BY A.CODTMV, B.NOME                 ';
  end
  else
  if rgTipo.ItemIndex = 1 then
  begin
    sqlMovEnt  := ' SELECT  CODTMV, NOME              '+
                  ' FROM TTMV                         '+
                  ' WHERE CODTMV LIKE ''2.%''         '+
                  ' AND LEN(CODTMV) > 4               '+
                  ' AND CODTMV NOT IN (               '+
                  '   SELECT CODTMV                   '+
                  '   FROM CRMMOVIMENTO               '+
                  '   WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                  ' )                                 '+
                  ' AND CODCOLIGADA  ='+ IntToStr(fGetColigada) +
                  ' GROUP BY CODTMV, NOME             ';

    sqlCRMMovEnt := ' SELECT A.CODTMV, B.NOME                   '+
                    ' FROM CRMMOVIMENTO A                       '+
                    ' INNER JOIN TTMV B ON A.CODTMV = B.CODTMV  '+
                    ' AND B.CODCOLIGADA = A.CODCOLIGADA         '+
                    ' WHERE A.CODTMV LIKE ''2.%''               '+
                    ' AND LEN(A.CODTMV) > 4                     '+
                    ' AND A.CODCOLIGADA ='+ IntToStr(fGetColigada) +
                    ' GROUP BY A.CODTMV, B.NOME                 ';
  end
  else
  begin
    sqlMovEnt  := ' SELECT  CODTMV, NOME              '+
                  ' FROM TTMV                         '+
                  ' WHERE CODTMV LIKE ''2.%''         '+
                  ' AND LEN(CODTMV) > 4               '+
                  ' AND CODTMV NOT IN (               '+
                  '   SELECT CODTMV                   '+
                  '   FROM CRMMOVANALISECLI           '+
                  '   WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                  ' )                                 '+
                  ' AND CODCOLIGADA  ='+ IntToStr(fGetColigada) +
                  ' GROUP BY CODTMV, NOME             ';

    sqlCRMMovEnt := ' SELECT A.CODTMV, B.NOME                     '+
                    ' FROM CRMMOVANALISECLI A                     '+
                    ' INNER JOIN TTMV B ON A.CODTMV = B.CODTMV    '+
                    ' AND B.CODCOLIGADA = A.CODCOLIGADA         '+
                    ' WHERE LEN(A.CODTMV) > 4                     '+
                    ' AND A.CODCOLIGADA ='+ IntToStr(fGetColigada) +
                    ' GROUP BY A.CODTMV, B.NOME                   ';
  end;
end;

end.
