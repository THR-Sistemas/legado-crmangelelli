unit untFiltroTipMovFat;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseConfirmacao, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  dxSkinsCore, dxSkiniMaginary, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid,SQLExpr, cxNavigator;

type
  TfrmFiltroTipMovFat = class(TfrmBaseConfirmacao)
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1CODTMVFAT: TcxGridDBColumn;
    cxGrid1DBTableView1NOME: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
  private
    { Private declarations }
    codtmv : String;
 public
    Function fAcaoOk:boolean; override;
    Function fAcaoCancelar:boolean; override;
  end;

var
  frmFiltroTipMovFat: TfrmFiltroTipMovFat;

implementation

{$R *.dfm}

uses udmMovimentos,untFuncoes, udmMovFatura, untCadMovFatura,untVisaoMovimentos,
  udmPrincipal;

procedure TfrmFiltroTipMovFat.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  inherited;
  btnConfirmarClick(nil);
end;

function TfrmFiltroTipMovFat.fAcaoCancelar: boolean;
begin
  result := true;
  FreeAndNil(dmMovFatura);
end;

function TfrmFiltroTipMovFat.fAcaoOk: boolean;
var
  erro, txt,sSQL :string;
  qAux : TSQLQuery;
  iSeq : Integer;
  sTipoItem :String;
begin
  result := true;
  erro := '';

  if dmMovFatura = nil then
    Application.CreateForm(TdmMovFatura,dmMovFatura);

  if codtmv = '' then
    dmMovFatura.sCodTmv := dmMovimentos.sdsTipMovFaturaCODTMVFAT.AsString
  else
    dmMovFatura.sCodTmv := codtmv;

  dmMovFatura.cdsMov.Close;
  dmMovFatura.cdsMov.Open;
  dmMovFatura.cdsMov.Append;

  dmMovFatura.cdsMovCODCFO.AsString := dmMovimentos.cdsMovCODCFO.AsString;
  dmMovFatura.cdsMovCLIENTE.AsString := dmMovimentos.cdsMovCLIENTE.AsString;
  dmMovFatura.cdsMovCODCOLCFO.AsInteger := dmMovimentos.cdsMovCODCOLCFO.AsInteger;
  dmMovFatura.cdsMovCPF.AsString := dmMovimentos.cdsMovCPF.AsString;
  dmMovFatura.cdsMovFRETECIFOUFOB.AsInteger := dmMovimentos.cdsMovFRETECIFOUFOB.AsInteger;
  dmMovFatura.cdsMovCODTRA.AsString := dmMovimentos.cdsMovCODTRA.AsString;
  dmMovFatura.cdsMovTRANSPORTADORA.AsString := dmMovimentos.cdsMovTRANSPORTADORA.AsString;
  dmMovFatura.cdsMovCODCPG.AsString := dmMovimentos.cdsMovCODCPG.AsString;
  dmMovFatura.cdsMovCONDPAG.AsString := dmMovimentos.cdsMovCONDPAG.AsString;

  if not dmMovimentos.cdsMovCODTB1FLX.IsNull then
     dmMovFatura.cdsMovCODTB1FLX.AsString := dmMovimentos.cdsMovCODTB1FLX.AsString;

   if not dmMovimentos.cdsMovCODCCUSTO.IsNull then
     dmMovFatura.cdsMovCODCCUSTO.AsString := dmMovimentos.cdsMovCODCCUSTO.AsString;

   if not dmMovimentos.cdsMovDATAENTREGA.IsNull then
     dmMovFatura.cdsMovDATAENTREGA.AsDateTime := dmMovimentos.cdsMovDATAENTREGA.AsDateTime;

  dmMovFatura.cdsMovCODLOC.AsString := dmMovimentos.cdsMovCODLOC.AsString;
  dmMovFatura.cdsMovLOCALEST.AsString := dmMovimentos.cdsMovLOCALEST.AsString;
  dmMovFatura.cdsMovPLANOFINANC.AsString := dmMovimentos.cdsMovPLANOFINANC.AsString;
  dmMovFatura.cdsMovCCusto.AsString := dmMovimentos.cdsMovCCusto.AsString;
  dmMovFatura.cdsMovVALORFRETE.AsFloat := dmMovimentos.cdsMovVALORFRETE.AsFloat;
  dmMovFatura.cdsMovVALORDESC.AsFloat := dmmovimentos.cdsMovVALORDESC.AsFloat;
  dmMovFatura.cdsMovVALORDESP.AsFloat := dmmovimentos.cdsMovVALORDESP.AsFloat;
  dmMovFatura.cdsMovVALORSEGURO.AsFloat := dmMovimentos.cdsMovVALORSEGURO.AsFloat;
  dmMovFatura.cdsMovVALOREXTRA2.AsFloat := dmMovimentos.cdsMovVALOREXTRA2.AsFloat;

  if not dmMovimentos.cdsMovIDNAT.IsNull then
    dmMovFatura.cdsmovIDNAT.AsInteger := dmMovimentos.cdsMovIDNAT.AsInteger;

  if not dmMovimentos.cdsMovCompl.IsEmpty then
  begin
    dmMovFatura.cdsMovCompl.Append;
//    dmMovFatura.cdsMovComplVENCTO.AsString := dmMovimentos.cdsMovComplVENCTO.AsString;
    dmMovFatura.cdsMovCompl.Post;
  end;

  CriaQuery(qAux);

  qAux.Close;
  sSQL := ' SELECT ISNULL(TIPOIDENTIFIC,''A'') FROM TTMV WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
          ' AND CODTMV = ' + QuotedStr(dmMovFatura.sCodTmv);

  qAux.SQL.Text := sSQL;
  qAux.Open;

  sTipoItem := qAux.Fields[0].AsString;

  qAux.Close;
  sSQL := '  SELECT I.IDPRD,P.CODIGOPRD,P.NOMEFANTASIA,PRECOUNITARIO,VALORTOTALITEM,CODUND,I.CODTB1FAT,' +
	        '  I.IDMOV,QUANTIDADE,QUANTIDADEARECEBER,QUANTIDADETOTAL,QUANTIDADEORIGINAL,NUMEROSEQUENCIAL,IDPRJ,IDTRF,I.NSEQITMMOV,I.IDNAT, ' +
	        '  CODCCUSTO,CODLOC,CODFILIAL,DATAEMISSAO,DATAENTREGA,I.CODTB2FAT,I.CODTB3FAT,H.HISTORICOLONGO  ' +
          '  FROM TITMMOV I                                              ' +
          '  INNER JOIN TPRD P ON I.CODCOLIGADA = P.CODCOLIGADA AND I.IDPRD = P.IDPRD ' +
          '  LEFT JOIN  TITMMOVHISTORICO H ON H.IDMOV = I.IDMOV AND H.NSEQITMMOV = I.NSEQITMMOV AND H.CODCOLIGADA = I.CODCOLIGADA '+
          '  WHERE I.IDMOV IN (' + dmMovimentos.sID + ')'  +
          '  AND I.CODCOLIGADA = ' + IntToStr(fGetColigada)+
          '  AND I.QUANTIDADE > 0 ';

          if sTipoItem <> 'A' then
            sSQL := sSQL + ' AND P.TIPO = ' + QuotedStr(sTipoItem);

  qAux.SQL.Text := sSQL;
  qAux.Open;
  iSeq := 1;

  if qAux.IsEmpty then
  begin
    Application.MessageBox('Tipo dos Itens Diferem do Permitido para o Movimento Selecionado.','CRM',mb_ok + mb_iconWarning);
    FreeAndNil(qAux);
    Exit;
  end;

  while not qAux.Eof do
  begin
    With dmMovFatura do
    begin
      cdsItmMov.Append;
      cdsItmMovNSEQITMMOV.AsInteger := iSeq;
      cdsItmMovIDPRD.AsInteger := qAux.FieldByName('IDPRD').AsInteger;
      cdsItmMovCODIGOPRD.AsString := qAux.FieldByName('CODIGOPRD').AsString;
      cdsItmMovNOMEFANTASIA.AsString := qAux.FieldByName('NOMEFANTASIA').AsString;
      cdsItmMovPRECOUNITARIO.AsFloat := qAux.FieldByName('PRECOUNITARIO').AsFloat;
      cdsItmMovVALORTOTALITEM.AsFloat := qAux.FieldByName('VALORTOTALITEM').AsFloat;
      cdsItmMovCODUND.AsString := qAux.FieldByName('CODUND').AsString;

      if qAux.FieldByName('CODTB1FAT').AsString <> '' then
        cdsItmMovCODTB1FAT.AsString := qAux.FieldByName('CODTB1FAT').AsString;

      if qAux.FieldByName('CODTB2FAT').AsString <> '' then
        cdsItmMovCODTB2FAT.AsString := qAux.FieldByName('CODTB2FAT').AsString;

      if qAux.FieldByName('CODTB3FAT').AsString <> '' then
        cdsItmMovCODTB3FAT.AsString := qAux.FieldByName('CODTB3FAT').AsString;

      cdsItmMovQUANTIDADE.AsFloat := qAux.FieldByName('QUANTIDADE').AsFloat;
      cdsItmMovQTDEFATURAR.AsFloat := qAux.FieldByName('QUANTIDADE').AsFloat;
      cdsItmMovQUANTIDADEARECEBER.AsFloat := qAux.FieldByName('QUANTIDADEARECEBER').AsFloat;
      cdsItmMovQUANTIDADETOTAL.AsFloat := qAux.FieldByName('QUANTIDADETOTAL').AsFloat;
      cdsItmMovQUANTIDADEORIGINAL.AsFloat := qAux.FieldByName('QUANTIDADEORIGINAL').AsFloat;
      cdsItmMovNUMEROSEQUENCIAL.AsInteger := iSeq;
      cdsItmMovCODCCUSTO.AsString :=  qAux.FieldByName('CODCCUSTO').AsString;
      cdsItmMovCODLOC.AsString :=   qAux.FieldByName('CODLOC').AsString;
      cdsItmMovCODFILIAL.AsString := qAux.FieldByName('CODFILIAL').AsString;
      cdsItmMovDATAEMISSAO.AsDateTime := qAux.FieldByName('DATAEMISSAO').AsDateTime;
      cdsItmMovDATAENTREGA.AsDateTime := qAux.FieldByName('DATAENTREGA').AsDateTime;

      if not qAux.FieldByName('IDNAT').IsNull then
        cdsItmMovIDNAT.AsInteger := qAux.FieldByName('IDNAT').AsInteger;

      cdsItmMovIdMovOrigem.AsInteger := qAux.FieldByName('IDMOV').AsInteger;
      cdsItmMovNSEQORIGEM.AsInteger  := qAux.FieldByName('NSEQITMMOV').AsInteger;
      cdsItmMov.Post;

      if qAux.FieldByName('HISTORICOLONGO').AsString <> '' then
      begin
        dmMovFatura.cdsitmmovhistorico.append;
        dmMovFatura.cdsItmMovHistoricoHISTORICOLONGO.AsString :=  qAux.FieldByName('HISTORICOLONGO').AsString;
        dmMovFatura.cdsItmMovHistorico.Post;
      end;

      qAux.Next;
      iSeq := iSeq + 1;
    end;
  end;

  dmMovFatura.cdsMovVALORBRUTO.AsFloat := dmMovFatura.cdsItmMovTOTALITEM.Value;
  dmMovFatura.cdsMovVALORLIQUIDO.AsFloat := dmMovFatura.cdsItmMovTOTALITEM.Value - (dmMovFatura.cdsMovVALORDESC.AsFloat) +
  (dmMovFatura.cdsMovVALORFRETE.AsFloat + dmMovFatura.cdsMovVALORDESP.AsFloat +
  dmMovFatura.cdsMovVALORSEGURO.AsFloat + dmMovFatura.cdsMovVALOREXTRA2.AsFloat);

  if not dmMovFatura.cdsMovCompl.IsEmpty then
   dmMovFatura.cdsMovVALORLIQUIDO.AsFloat := dmMovFatura.cdsMovVALORLIQUIDO.AsFloat;

  dmMovFatura.cdsMovVALORBRUTOINTERNO.AsFloat := dmMovFatura.cdsMovVALORBRUTO.AsFloat;
  dmMovFatura.cdsMovVALOROUTROS.AsFloat := dmMovFatura.cdsMovVALORBRUTO.AsFloat;


  FreeAndNil(qAux);
  frmVisaoMovimentos.CarregaParametros(dmMovFatura.sCodTmv);
  dmMovFatura.AplicaMascaraNumMov;
  pAbreCadastro(TfrmCadMovFatura,frmCadMovFatura);
end;



procedure TfrmFiltroTipMovFat.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmFiltroTipMovFat := NIL;
end;



procedure TfrmFiltroTipMovFat.FormCreate(Sender: TObject);
begin
  inherited;
  codtmv := '';

  dmMovimentos.sdsTipMovFatura.Close;
  dmMovimentos.sdsTipMovFatura.DataSet.Params[0].asstring := dmMovimentos.sCodTmv;
  dmMovimentos.sdsTipMovFatura.DataSet.Params[1].asInteger := fGetColigada;
  dmMovimentos.sdsTipMovFatura.open;

  if dmMovimentos.sdsTipMovFatura.IsEmpty then
  begin
    dmPrincipal.sqlAux1.Close;
    dmPrincipal.sqlAux1.CommandText := ' SELECT CODTMVPED   '+
                                       ' FROM TTMV          '+
                                       ' WHERE CODTMV ='+ QuotedStr(dmMovimentos.sCodTmv) +
                                       ' AND CODCOLIGADA ='+ IntToStr(fGetColigada) ;
    dmPrincipal.sqlAux1.Open;
    if not (dmPrincipal.sqlAux1.IsEmpty) then
    begin
      codtmv := dmPrincipal.sqlAux1.FieldByName('CODTMVPED').AsString;

      btnConfirmarClick(sender);
    end;
  end;
end;



end.
