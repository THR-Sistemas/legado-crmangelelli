unit udmPrincipal;

interface

uses
  SysUtils, Classes, WideStrings, DB, SqlExpr, DBXMsSQL, ImgList, Controls,
  cxGraphics, cxStyles, cxLookAndFeels, dxSkinsForm, cxLocalization, FMTBcd,
  Provider, DBClient, JvComponentBase, JvCipher, dxSkinsCore,dxSkinTheAsphaltWorld,
  cxClasses, System.Actions, Vcl.ActnList,Windows,Vcl.RibbonLunaStyleActnCtrls,
  Vcl.ActnMan, SimpleDS,dxSkiniMaginary, Data.DBXOracle;

type
  TdmPrincipal = class(TDataModule)
    imgGeral: TcxImageList;
    cxStyleGeral: TcxStyleRepository;
    cxGridLinhaImpar: TcxStyle;
    cxGridLinhaPar: TcxStyle;
    cxGridCabecalho: TcxStyle;
    cxGridRodape: TcxStyle;
    cxGridFundo: TcxStyle;
    BalloonHint1: TBalloonHint;
    imgHelp: TImageList;
    dxSkinController1: TdxSkinController;
    cxLocalizer1: TcxLocalizer;
    cdsLocalizar: TClientDataSet;
    dtsLocalizar: TDataSource;
    dspLocalizar: TDataSetProvider;
    sqlLocalizar: TSQLDataSet;
    sqlAux1: TSQLDataSet;
    cxGridGrupoColuna: TcxStyle;
    cxGridFiltro: TcxStyle;
    Cipher: TJvVigenereCipher;
    cdsEmpresa: TClientDataSet;
    dtsEmpresa: TDataSource;
    dspEmpresa: TDataSetProvider;
    sqlEmpresa: TSQLDataSet;
    cdsUsuario: TClientDataSet;
    dtsUsuario: TDataSource;
    dspUsuario: TDataSetProvider;
    sqlUsuario: TSQLDataSet;
    cdsVersao: TClientDataSet;
    dtsVersao: TDataSource;
    dspVersao: TDataSetProvider;
    sqlVersao: TSQLDataSet;
    SQLMonitor1: TSQLMonitor;
    cdsGrid: TClientDataSet;
    dtsGrid: TDataSource;
    dspGrid: TDataSetProvider;
    sqlGrid: TSQLDataSet;
    cdsDireitos: TClientDataSet;
    dtsDireitos: TDataSource;
    dspDireitos: TDataSetProvider;
    sqlDireitos: TSQLDataSet;
    Conn: TSQLConnection;
    dtsParametros: TDataSource;
    dspParametros: TDataSetProvider;
    cdsParametros: TClientDataSet;
    sqlParametros: TSQLDataSet;
    imgList: TcxImageList;
    sqlGridCODCOLIGADA: TSmallintField;
    sqlGridIDCRMUSUARIO: TIntegerField;
    sqlGridNOMEGRID: TStringField;
    sqlGridLAYOUT: TMemoField;
    sqlGridFILTRO: TMemoField;
    cdsGridCODCOLIGADA: TSmallintField;
    cdsGridIDCRMUSUARIO: TIntegerField;
    cdsGridNOMEGRID: TStringField;
    cdsGridLAYOUT: TMemoField;
    cdsGridFILTRO: TMemoField;
    sdsMovEnt: TSimpleDataSet;
    sdsMovEntCODTMV: TStringField;
    sdsMovEntNOME: TStringField;
    dtsMovEnt: TDataSource;
    sdsCRMMovEnt: TSimpleDataSet;
    sdsCRMMovEntCODTMV: TStringField;
    sdsCRMMovEntNOME: TStringField;
    dtsCRMMovEnt: TDataSource;
    sdsTelaAviso: TSimpleDataSet;
    dsTelaAviso: TDataSource;
    sdsTelaAvisoCODTMV: TStringField;
    sdsTelaAvisoSITUACAO: TStringField;
    sdsTelaAvisoNUMEROMOV: TStringField;
    cxStyle1: TcxStyle;
    sdsProjetoLcb: TSimpleDataSet;
    sdsProjetoLcbIDPRJ: TIntegerField;
    sdsProjetoLcbCODPRJ: TStringField;
    sdsProjetoLcbDESCRICAO: TStringField;
    dsProjetoLcb: TDataSource;
    cdsPermissao: TClientDataSet;
    dsPermissao: TDataSource;
    dspPermissao: TDataSetProvider;
    sqlPermissao: TSQLDataSet;
    cdsPermissaoSENHA: TStringField;
    cdsPermissaoMENUS: TMemoField;
    Oficial: TSQLConnection;
    procedure DataModuleCreate(Sender: TObject);
    procedure cdsParametrosNewRecord(DataSet: TDataSet);
    procedure cdsParametrosAfterPost(DataSet: TDataSet);
    procedure dspGridBeforeApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure ConnAfterConnect(Sender: TObject);
    procedure upCeramicaNeedVersion(Sender: TObject; var DeployVersion: string);
    procedure sdsTelaAvisoAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pAbreFormAtrasados;
    procedure pAbreFormPedProg;
  end;

var
  dmPrincipal: TdmPrincipal;

implementation

uses
  Dialogs, Forms, untPrincipal, untLogin, untSetaEmpresa, untFuncoes,
  untMovReprovados, untTrial;

{$R *.dfm}

procedure TdmPrincipal.cdsParametrosAfterPost(DataSet: TDataSet);
begin
  cdsParametros.ApplyUpdates(0);
end;

procedure TdmPrincipal.cdsParametrosNewRecord(DataSet: TDataSet);
begin
  cdsParametros.fieldbyname('CODCOLIGADA').Value := fgetColigada;
  cdsParametros.fieldbyname('ENTERCOMOTAB').Value := 0;
  cdsParametros.fieldbyname('USARFILTROANTES').Value := 0;
end;

procedure TdmPrincipal.ConnAfterConnect(Sender: TObject);
var
  Senha: String;
begin
end;


procedure TdmPrincipal.DataModuleCreate(Sender: TObject);
var
  result :integer;
  qAux :TSQLQuery;
  sCodCcusto,sSQL :String;
begin
  cdsEmpresa.close;
  cdsUsuario.Close;
  //

  cxLocalizer1.Active := false;
  cxLocalizer1.FileName := ExtractFilePath(ParamStr(0))+'DevGrid_PTBR.ini';
  cxLocalizer1.Active := true;
  cxLocalizer1.LanguageIndex := 1;
  //
  Application.CreateForm(TfrmPrincipal, frmPrincipal);
  frmLogin := TfrmLogin.Create(Self);
  result := frmLogin.ShowModal;

  if result = 7 then
    try
      frmLogin.Close;
      Application.Terminate;
    except
    end
  else
  begin
    frmLogin.close;
    frmPrincipal.Show;

    frmPrincipal.trocandoEmpresa := false;
  {  if dmPrincipal.cdsUsuario.FieldByName('SKIN').AsString <> '' then
    begin
      dmPrincipal.dxSkinController1.SkinName := dmPrincipal.cdsUsuario.FieldByName('SKIN').AsString;
      frmPrincipal.ribMenu.ColorSchemeName := dmPrincipal.dxSkinController1.SkinName;
    end;      }

    CriaQuery(qAux);
    qAux.SQL.Add('SELECT VERSAOBASE FROM GPARAMS');
    qAux.Open;

 {   if qAux.Fields[0].AsString = '11.52' then
      frmPrincipal.Filial := 2
    else    }
      frmPrincipal.Filial := 9;


    qAux.Close;

    Application.CreateForm(TfrmSetaEmpresa, frmSetaEmpresa);
    frmSetaEmpresa.ShowModal;

    qAux.SQL.Clear;
    qAux.SQL.Add('SELECT ISNULL(INTEIRO,0) FROM FPARAM WHERE ID = 78 AND CODCOLIGADA = ' + IntToStr(fGetColigada));
    qAux.Open;

    frmPrincipal.flag_permiteglobal := qAux.Fields[0].AsInteger = 1;
    qAux.Close;
    FreeAndNil(qAux);

    cdsParametros.Close;
    cdsParametros.Params[0].Value := fGetColigada;
    cdsParametros.Open;

  //  frmPrincipal.ribMenuTab2.Visible := (fGetColigada <> 14) or (dmPrincipal.cdsUsuario.FieldByName('MASTERUSER').AsString = 'S') ;
  //  frmPrincipal.ribMenuTab3.Visible := (fGetColigada <> 14) or (dmPrincipal.cdsUsuario.FieldByName('MASTERUSER').AsString = 'S') ;
//  frmPrincipal.dxBarLookupCombo3.KeyValue := cdsUsuario.FieldByName('SKIN').AsString;

    if dmPrincipal.cdsUsuario.FieldByName('VISUALIZAMOVREPROVA').AsInteger = 1 then
    begin

      sdsTelaAviso.Close;
      sdsTelaAviso.DataSet.Parambyname('CODCOLIGADA').AsInteger := fgetColigada;
      sdsTelaAviso.DataSet.Parambyname('IDCRMUSUARIO').AsInteger := fGetUsuario;
      sdsTelaAviso.Open;

      if not sdsTelaAviso.IsEmpty then
        pAbreCadastro(TfrmMovReprovados,frmMovReprovados);
    end;

    pAbreConexaoOficial;
  end;
end;

procedure TdmPrincipal.dspGridBeforeApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  Conn.CloseDataSets;
end;



procedure TdmPrincipal.pAbreFormAtrasados;
begin

end;

procedure TdmPrincipal.pAbreFormPedProg;
begin
  

end;



procedure TdmPrincipal.sdsTelaAvisoAfterScroll(DataSet: TDataSet);
begin
  if (not (DataSet.ControlsDisabled)) and (frmMovReprovados <> nil)  then
    frmMovReprovados.pRegistros;
end;

procedure TdmPrincipal.upCeramicaNeedVersion(Sender: TObject;
  var DeployVersion: string);
var
  qAux :TSQLQuery;
begin
  CriaQuery(qAux);
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add( ' SELECT VERSAOSIS FROM CRMVERSAO ' );
  qAux.Open;

  IF NOT qAux.IsEmpty THEN
     DeployVersion := qAux.FieldByName( 'VERSAOSIS' ).AsString
  ELSE
     DeployVersion := '0.0.0.0' ;
  FreeAndNil(qAux);
end;
end.
