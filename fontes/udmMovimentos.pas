unit udmMovimentos;

interface

uses
  System.SysUtils, System.Classes, Data.DB, Datasnap.DBClient, SimpleDS, dateUtils,
  Data.FMTBcd, Data.SqlExpr, Datasnap.Provider,Forms,Windows,StrUtils,DBXCommon,
  Data.DBXMSSQL;

type
  TdmMovimentos = class(TDataModule)
    dsTipMov: TDataSource;
    dsFilial: TDataSource;
    sdsFilial: TSimpleDataSet;
    sdsTipMov: TSimpleDataSet;
    sdsTipMovCODTMV: TStringField;
    sdsTipMovNOME: TStringField;
    cdsMov: TClientDataSet;
    dspMov: TDataSetProvider;
    dsMov: TDataSource;
    sqlMov: TSQLDataSet;
    sqlMovCODCOLIGADA: TSmallintField;
    sqlMovIDMOV: TIntegerField;
    sqlMovCODFILIAL: TSmallintField;
    sqlMovDATAEMISSAO: TSQLTimeStampField;
    sqlMovCODTMV: TStringField;
    sqlMovCODLOC: TStringField;
    sqlMovNUMEROMOV: TStringField;
    sqlMovSERIE: TStringField;
    sqlMovDATACRIACAO: TSQLTimeStampField;
    sqlMovINTEGRAAPLICACAO: TStringField;
    sqlMovTIPO: TStringField;
    sqlMovSTATUS: TStringField;
    sqlMovDATASAIDA: TSQLTimeStampField;
    sqlMovDATAMOVIMENTO: TSQLTimeStampField;
    sqlMovCODUSUARIO: TStringField;
    sqlMovOBSERVACAO: TStringField;
    sqlMovDATACANCELAMENTOMOV: TSQLTimeStampField;
    sqlMovCODCFO: TStringField;
    sqlMovCODCOLCFO: TSmallintField;
    sqlMovFRETECIFOUFOB: TSmallintField;
    sqlMovVALORBRUTO: TFMTBCDField;
    sqlMovVALOROUTROS: TFMTBCDField;
    sqlMovVALORLIQUIDO: TFMTBCDField;
    sqlMovCLIENTE: TStringField;
    sqlMovCPF: TStringField;
    sqlMovCODMOEVALORLIQUIDO: TStringField;
    sqlMovCODTRA: TStringField;
    sqlMovCODCPG: TStringField;
    cdsMovCODCOLIGADA: TSmallintField;
    cdsMovIDMOV: TIntegerField;
    cdsMovCODFILIAL: TSmallintField;
    cdsMovDATAEMISSAO: TSQLTimeStampField;
    cdsMovCODTMV: TStringField;
    cdsMovCODLOC: TStringField;
    cdsMovNUMEROMOV: TStringField;
    cdsMovSERIE: TStringField;
    cdsMovDATACRIACAO: TSQLTimeStampField;
    cdsMovINTEGRAAPLICACAO: TStringField;
    cdsMovTIPO: TStringField;
    cdsMovSTATUS: TStringField;
    cdsMovDATASAIDA: TSQLTimeStampField;
    cdsMovDATAMOVIMENTO: TSQLTimeStampField;
    cdsMovCODUSUARIO: TStringField;
    cdsMovOBSERVACAO: TStringField;
    cdsMovDATACANCELAMENTOMOV: TSQLTimeStampField;
    cdsMovCODCFO: TStringField;
    cdsMovCODCOLCFO: TSmallintField;
    cdsMovFRETECIFOUFOB: TSmallintField;
    cdsMovVALORBRUTO: TFMTBCDField;
    cdsMovVALOROUTROS: TFMTBCDField;
    cdsMovVALORLIQUIDO: TFMTBCDField;
    cdsMovCLIENTE: TStringField;
    cdsMovCPF: TStringField;
    cdsMovCODMOEVALORLIQUIDO: TStringField;
    cdsMovCODTRA: TStringField;
    cdsMovCODCPG: TStringField;
    sqlMovLOCALEST: TStringField;
    sqlMovCONDPAG: TStringField;
    sqlMovTRANSPORTADORA: TStringField;
    cdsMovLOCALEST: TStringField;
    cdsMovCONDPAG: TStringField;
    cdsMovTRANSPORTADORA: TStringField;
    cdsItmMov: TClientDataSet;
    dspItmMov: TDataSetProvider;
    dsItmMov: TDataSource;
    sqlItmMov: TSQLDataSet;
    sqlItmMovNSEQITMMOV: TIntegerField;
    sqlItmMovIDPRD: TIntegerField;
    sqlItmMovPRECOUNITARIO: TFMTBCDField;
    sqlItmMovVALORTOTALITEM: TFMTBCDField;
    sqlItmMovCODUND: TStringField;
    sqlItmMovCODTB1FAT: TStringField;
    sqlItmMovCODCOLIGADA: TSmallintField;
    sqlItmMovIDMOV: TIntegerField;
    sqlItmMovQUANTIDADE: TFMTBCDField;
    sqlItmMovNUMEROSEQUENCIAL: TSmallintField;
    sqlItmMovCODCCUSTO: TStringField;
    sqlItmMovCODLOC: TStringField;
    sqlItmMovCODFILIAL: TSmallintField;
    sqlItmMovDATAEMISSAO: TSQLTimeStampField;
    sqlItmMovDATAENTREGA: TSQLTimeStampField;
    cdsItmMovNSEQITMMOV: TIntegerField;
    cdsItmMovIDPRD: TIntegerField;
    cdsItmMovPRECOUNITARIO: TFMTBCDField;
    cdsItmMovVALORTOTALITEM: TFMTBCDField;
    cdsItmMovCODUND: TStringField;
    cdsItmMovCODTB1FAT: TStringField;
    cdsItmMovCODCOLIGADA: TSmallintField;
    cdsItmMovIDMOV: TIntegerField;
    cdsItmMovQUANTIDADE: TFMTBCDField;
    cdsItmMovNUMEROSEQUENCIAL: TSmallintField;
    cdsItmMovCODCCUSTO: TStringField;
    cdsItmMovCODLOC: TStringField;
    cdsItmMovCODFILIAL: TSmallintField;
    cdsItmMovDATAEMISSAO: TSQLTimeStampField;
    cdsItmMovDATAENTREGA: TSQLTimeStampField;
    sqlItmMovCCUSTO: TStringField;
    cdsItmMovCCUSTO: TStringField;
    cdsItmMovTOTALITEM: TAggregateField;
    cdsMovHistorico: TClientDataSet;
    dspMovHistorico: TDataSetProvider;
    dsMovHistorico: TDataSource;
    sqlMovHistorico: TSQLDataSet;
    sqlMovHistoricoCODCOLIGADA: TSmallintField;
    sqlMovHistoricoIDMOV: TIntegerField;
    sqlMovHistoricoHISTORICOLONGO: TMemoField;
    cdsMovHistoricoCODCOLIGADA: TSmallintField;
    cdsMovHistoricoIDMOV: TIntegerField;
    cdsMovHistoricoHISTORICOLONGO: TMemoField;
    cdsItmMovHistorico: TClientDataSet;
    dspItmMovHistorico: TDataSetProvider;
    dsItmMovHistorico: TDataSource;
    sqlItmMovHistorico: TSQLDataSet;
    sqlItmMovHistoricoCODCOLIGADA: TSmallintField;
    sqlItmMovHistoricoIDMOV: TIntegerField;
    sqlItmMovHistoricoNSEQITMMOV: TIntegerField;
    sqlItmMovHistoricoHISTORICOLONGO: TMemoField;
    cdsItmMovHistoricoCODCOLIGADA: TSmallintField;
    cdsItmMovHistoricoIDMOV: TIntegerField;
    cdsItmMovHistoricoNSEQITMMOV: TIntegerField;
    cdsItmMovHistoricoHISTORICOLONGO: TMemoField;
    dsTipMovFatura: TDataSource;
    sdsTipMovFatura: TSimpleDataSet;
    sdsTipMovFaturaCODTMVFAT: TStringField;
    sdsTipMovFaturaNOME: TStringField;
    sqlItmMovQUANTIDADEORIGINAL: TFMTBCDField;
    sqlItmMovQUANTIDADETOTAL: TFMTBCDField;
    sqlItmMovQUANTIDADEARECEBER: TFMTBCDField;
    cdsItmMovQUANTIDADEORIGINAL: TFMTBCDField;
    cdsItmMovQUANTIDADETOTAL: TFMTBCDField;
    cdsItmMovQUANTIDADEARECEBER: TFMTBCDField;
    dsRastrear: TDataSource;
    dspRastrear: TDataSetProvider;
    cdsRastrear: TClientDataSet;
    sqlRatrear: TSQLDataSet;
    sqlRatrearCODTMV: TStringField;
    sqlRatrearTIPOMOV: TStringField;
    sqlRatrearNUMEROMOV: TStringField;
    sqlRatrearSTATUS: TStringField;
    cdsRastrearCODTMV: TStringField;
    cdsRastrearTIPOMOV: TStringField;
    cdsRastrearNUMEROMOV: TStringField;
    cdsRastrearSTATUS: TStringField;
    sqlMovIDNAT: TIntegerField;
    cdsMovIDNAT: TIntegerField;
    sqlMovCODNAT: TStringField;
    sqlMovNATUREZA: TStringField;
    cdsMovCODNAT: TStringField;
    cdsMovNATUREZA: TStringField;
    sqlItmMovIDNAT: TIntegerField;
    sqlItmMovCODNAT: TStringField;
    sqlItmMovNATUREZA: TStringField;
    cdsItmMovIDNAT: TIntegerField;
    cdsItmMovCODNAT: TStringField;
    cdsItmMovNATUREZA: TStringField;
    sdsQualifica: TSimpleDataSet;
    dsQualifica: TDataSource;
    sdsQualificaCODINTERNO: TStringField;
    sdsQualificaDESCRICAO: TStringField;
    cdsMovCompl: TClientDataSet;
    dspMovCompl: TDataSetProvider;
    dsMovCompl: TDataSource;
    sqlMovCompl: TSQLDataSet;
    sqlMovVALORBRUTOINTERNO: TFMTBCDField;
    cdsMovVALORBRUTOINTERNO: TFMTBCDField;
    sqlMovCODTB1FLX: TStringField;
    sqlMovPLANOFINANC: TStringField;
    sqlMovCODCCUSTO: TStringField;
    sqlMovCCUSTO: TStringField;
    cdsMovCODTB1FLX: TStringField;
    cdsMovPLANOFINANC: TStringField;
    cdsMovCODCCUSTO: TStringField;
    cdsMovCCUSTO: TStringField;
    sqlMovCODCOLCFOAUX: TSmallintField;
    sqlMovCODCFOAUX: TStringField;
    cdsMovCODCOLCFOAUX: TSmallintField;
    cdsMovCODCFOAUX: TStringField;
    sqlMovDATAENTREGA: TSQLTimeStampField;
    cdsMovDATAENTREGA: TSQLTimeStampField;
    sqlMovAPROVACAO: TStringField;
    cdsMovAPROVACAO: TStringField;
    sqlMovUSUARIOCRIACAO: TStringField;
    cdsMovUSUARIOCRIACAO: TStringField;
    sqlItmMovCODTB2FAT: TStringField;
    sqlItmMovCODTB3FAT: TStringField;
    cdsItmMovCODTB2FAT: TStringField;
    cdsItmMovCODTB3FAT: TStringField;
    sqlMovVALORFRETE: TFMTBCDField;
    sqlMovVALORDESC: TFMTBCDField;
    sqlMovVALORDESP: TFMTBCDField;
    sqlMovVALORSEGURO: TFMTBCDField;
    sqlMovVALOREXTRA2: TFMTBCDField;
    sqlMovCODMENDESCONTO: TStringField;
    sqlMovCODMENFRETE: TStringField;
    sqlMovCODMENDESPESA: TStringField;
    cdsMovVALORFRETE: TFMTBCDField;
    cdsMovVALORDESC: TFMTBCDField;
    cdsMovVALORDESP: TFMTBCDField;
    cdsMovVALORSEGURO: TFMTBCDField;
    cdsMovVALOREXTRA2: TFMTBCDField;
    cdsMovCODMENDESCONTO: TStringField;
    cdsMovCODMENFRETE: TStringField;
    cdsMovCODMENDESPESA: TStringField;
    sdsMen: TSimpleDataSet;
    dsMen: TDataSource;
    sdsMenCODMEN: TStringField;
    sdsMenDESCRICAO: TStringField;
    sqlMovVALORBRUTOORIG: TFMTBCDField;
    cdsMovVALORBRUTOORIG: TFMTBCDField;
    sqlMovComplCODCOLIGADA: TSmallintField;
    sqlMovComplIDMOV: TIntegerField;
    sqlMovComplMOTORISTA: TStringField;
    sqlMovComplINSCRICAO: TStringField;
    sqlMovComplQTD1: TFMTBCDField;
    sqlMovComplQTD2: TFMTBCDField;
    sqlMovComplESPECIE: TStringField;
    sqlMovComplESPECIES2: TStringField;
    sqlMovComplPESOLIQUIDO: TFMTBCDField;
    sqlMovComplPESOLIQUIDO2: TFMTBCDField;
    sqlMovComplPESOBRUTO: TFMTBCDField;
    sqlMovComplPESOBRUTO2: TFMTBCDField;
    sqlMovComplRECCREATEDBY: TStringField;
    sqlMovComplRECCREATEDON: TSQLTimeStampField;
    sqlMovComplRECMODIFIEDBY: TStringField;
    sqlMovComplRECMODIFIEDON: TSQLTimeStampField;
    cdsMovComplCODCOLIGADA: TSmallintField;
    cdsMovComplIDMOV: TIntegerField;
    cdsMovComplMOTORISTA: TStringField;
    cdsMovComplINSCRICAO: TStringField;
    cdsMovComplQTD1: TFMTBCDField;
    cdsMovComplQTD2: TFMTBCDField;
    cdsMovComplESPECIE: TStringField;
    cdsMovComplESPECIES2: TStringField;
    cdsMovComplPESOLIQUIDO: TFMTBCDField;
    cdsMovComplPESOLIQUIDO2: TFMTBCDField;
    cdsMovComplPESOBRUTO: TFMTBCDField;
    cdsMovComplPESOBRUTO2: TFMTBCDField;
    cdsMovComplRECCREATEDBY: TStringField;
    cdsMovComplRECCREATEDON: TSQLTimeStampField;
    cdsMovComplRECMODIFIEDBY: TStringField;
    cdsMovComplRECMODIFIEDON: TSQLTimeStampField;
    sqlItmMovCODIGOAUXILIAR: TStringField;
    cdsItmMovCODIGOAUXILIAR: TStringField;
    sqlItmMovCODIGOPRD: TStringField;
    sqlItmMovNOMEFANTASIA: TStringField;
    cdsItmMovCODIGOPRD: TStringField;
    cdsItmMovNOMEFANTASIA: TStringField;
    sqlDadosPrd: TSimpleDataSet;
    sqlDadosPrdCODIGOPRD: TStringField;
    sqlDadosPrdNOMEFANTASIA: TStringField;
    sqlDadosPrdCODIGOAUXILIAR: TStringField;
    dtsDadosPrd: TDataSource;
    sqlItmMovQTDUNDPEDIDO: TFMTBCDField;
    cdsItmMovQTDUNDPEDIDO: TFMTBCDField;
    sqlMovCODTB5FAT: TStringField;
    sqlMovROMANEIO: TStringField;
    cdsMovCODTB5FAT: TStringField;
    cdsMovROMANEIO: TStringField;
    sqlItmMovCODUNDCOMPRA: TStringField;
    cdsItmMovCODUNDCOMPRA: TStringField;
    sqlMovPRAZOENTREGA: TIntegerField;
    cdsMovPRAZOENTREGA: TIntegerField;
    sqlMovINTEGRADO: TIntegerField;
    cdsMovINTEGRADO: TIntegerField;
    sqlMovPLACA: TStringField;
    cdsMovPLACA: TStringField;
    sqlItmMovCAMPOLIVRE: TStringField;
    cdsItmMovCAMPOLIVRE: TStringField;
    sqlMovCODRPR: TStringField;
    cdsMovCODRPR: TStringField;
    sqlMovCAMINHAO: TStringField;
    cdsMovCAMINHAO: TStringField;
    sqlMovNOMEFANTASIA: TStringField;
    cdsMovNOMEFANTASIA: TStringField;
    sqlItmMovCODTB4FAT: TStringField;
    cdsItmMovCODTB4FAT: TStringField;
    sqlItmMovTB2DESC: TStringField;
    sqlItmMovTB3DESC: TStringField;
    sqlItmMovTB4DESC: TStringField;
    cdsItmMovTB2DESC: TStringField;
    cdsItmMovTB3DESC: TStringField;
    cdsItmMovTB4DESC: TStringField;
    cdsSelecionados: TClientDataSet;
    cdsSelecionadosIDMOV: TIntegerField;
    procedure DataModuleCreate(Sender: TObject);
    procedure cdsMovNewRecord(DataSet: TDataSet);
    procedure cdsMovBeforePost(DataSet: TDataSet);
    procedure cdsMovAfterScroll(DataSet: TDataSet);
    procedure cdsItmMovNewRecord(DataSet: TDataSet);
    procedure dsMovStateChange(Sender: TObject);
    procedure dsItmMovStateChange(Sender: TObject);
    procedure cdsMovHistoricoNewRecord(DataSet: TDataSet);
    procedure dsMovHistoricoStateChange(Sender: TObject);
    procedure cdsItmMovHistoricoNewRecord(DataSet: TDataSet);
    procedure cdsItmMovAfterScroll(DataSet: TDataSet);
    procedure dsItmMovHistoricoStateChange(Sender: TObject);
    procedure dspItmMovGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure dspMovGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure cdsMovSTATUSGetText(Sender: TField; var Text: string;
      DisplayText: Boolean);
    procedure cdsItmMovBeforePost(DataSet: TDataSet);
    function VerificaRelac(Idmov:Integer):Boolean;
    procedure cdsMovComplNewRecord(DataSet: TDataSet);
    procedure dspItmMovUpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
      var Response: TResolverResponse);
    procedure dspMovUpdateError(Sender: TObject; DataSet: TCustomClientDataSet;
      E: EUpdateError; UpdateKind: TUpdateKind;
      var Response: TResolverResponse);
    procedure dspItmMovHistoricoUpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
      var Response: TResolverResponse);
    procedure dspAnexosUpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
      var Response: TResolverResponse);
    procedure dsMovComplStateChange(Sender: TObject);
    procedure cdsMovBeforeEdit(DataSet: TDataSet);
    procedure cdsItmMovBeforeDelete(DataSet: TDataSet);
    procedure cdsMovAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
    function GeraSeq: Integer;
  public
    sqlPad :String;
    sCodTmv,sCodFilial,sID,sCodTmvExtra  :String;
    lOficial : boolean;
    procedure AplicaMascaraNumMov;
    procedure IncluiMovExtra;
  end;

var
  dmMovimentos: TdmMovimentos;


implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses udmPrincipal,untFuncoes, untCadMovimentos, untcadItmMovimentos,
     untVisaoMovimentos,untCadMovFatura,udmMovFatura;

{$R *.dfm}

procedure TdmMovimentos.AplicaMascaraNumMov;
var
  qAux :TSQLQuery;
  sSQL :String;
begin
  CriaQuery(qAux);
  sSQL := ' SELECT MASCARANUMEROMOV FROM TTMV (NOLOCK) WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
          ' AND CODTMV = ' + QuotedStr(sCodTmv);
  qAux.SQL.Text := sSQL;
  qAux.Open;

  if not qAux.Fields[0].IsNull then
    cdsMovNUMEROMOV.editMask := qAux.Fields[0].AsString
  else
    cdsMovNUMEROMOV.EditMask := '';

  if frmCadMovFatura <> nil then
  begin
    if not qAux.Fields[0].IsNull then
      dmmovFatura.cdsMovNUMEROMOV.editMask := qAux.Fields[0].AsString
    else
      dmmovFatura.cdsMovNUMEROMOV.EditMask := '';
  end;


  FreeAndNil(qAux);
end;

procedure TdmMovimentos.cdsItmMovAfterScroll(DataSet: TDataSet);
begin
  if not DataSet.ControlsDisabled then
  begin
    cdsItmMovHistorico.Close;
    sqlItmMovHistorico.Params[0].AsInteger :=  fgetColigada;
    sqlItmMovHistorico.Params[1].AsInteger :=  cdsMovIDMOV.AsInteger;
    sqlItmMovHistorico.Params[2].AsInteger :=  cdsItmMovNSEQITMMOV.AsInteger;
    cdsItmMovHistorico.Open;
  end;
end;

procedure TdmMovimentos.cdsItmMovBeforeDelete(DataSet: TDataSet);
var
 sSQL :String;
begin
  if sCodTmv = sCodTmvExtra then
  begin
    sSQL := ' DELETE FROM MITEMPEDIDOMATEXTRA WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
            ' AND IDMOV = ' + cdsItmMovIDMOV.AsString +
            ' AND NSEQITMMOV = ' + cdsItmMovNSEQITMMOV.AsString;

    SQLExecute(sSQL);
  end;
end;

procedure TdmMovimentos.cdsItmMovBeforePost(DataSet: TDataSet);
begin
  cdsItmMovQUANTIDADEARECEBER.AsFloat := cdsItmMovQUANTIDADE.AsFloat;
  cdsItmMovQUANTIDADEORIGINAL.AsFloat := cdsItmMovQUANTIDADE.AsFloat;
  cdsItmMovQUANTIDADETOTAL.AsFloat := cdsItmMovQUANTIDADE.AsFloat;
end;

procedure TdmMovimentos.cdsItmMovHistoricoNewRecord(DataSet: TDataSet);
begin
  cdsItmMovHistoricoCODCOLIGADA.AsInteger := fGetColigada;
  cdsItmMovHistoricoIDMOV.AsInteger := cdsMovIDMOV.AsInteger;
  cdsItmMovHistoricoNSEQITMMOV.AsInteger := cdsItmMovNSEQITMMOV.AsInteger;
end;

procedure TdmMovimentos.cdsItmMovNewRecord(DataSet: TDataSet);
begin
  cdsItmMovCODCOLIGADA.AsInteger := fGetColigada;
  cdsItmMovNSEQITMMOV.AsInteger := GeraSeq;
  cdsItmMovIDMOV.AsInteger := cdsMovIDMOV.AsInteger;
  cdsItmMovNUMEROSEQUENCIAL.AsInteger :=  cdsItmMovNSEQITMMOV.AsInteger;
  cdsItmMovDATAEMISSAO.AsDateTime := Date;
  cdsItmMovCODFILIAL.AsInteger := cdsMovCODFILIAL.AsInteger;
  cdsItmMovPRECOUNITARIO.AsFloat := 0;
  cdsItmMovVALORTOTALITEM.AsFloat := 0;
  cdsItmMovQUANTIDADE.AsFloat := 0;
  cdsItmMovCODLOC.AsString := cdsMovCODLOC.AsString;

  if not cdsMovIDNAT.IsNull then
  begin
    cdsItmMovIDNAT.AsInteger := cdsMovIDNAT.AsInteger;
    cdsItmMovCODNAT.AsString := cdsMovCODNAT.AsString;
    cdsItmMovNATUREZA.AsString := cdsMovNATUREZA.AsString;
  end;

  if not cdsMovCODCCUSTO.IsNull then
  begin
    cdsItmMovCODCCUSTO.AsString := cdsMovCODCCUSTO.AsString;
    cdsItmMovCCUSTO.AsString := cdsMovCCUSTO.AsString;
  end;

  if not cdsMovDATAENTREGA.IsNull then
    cdsItmMovDATAENTREGA.AsDateTime := cdsMovDATAENTREGA.AsDateTime;
end;

procedure TdmMovimentos.cdsMovAfterInsert(DataSet: TDataSet);
begin
  cdsMovCODFILIAL.AsInteger       := 1;
  cdsMovCODLOC.Value              := '001';
end;

procedure TdmMovimentos.cdsMovAfterScroll(DataSet: TDataSet);
begin
  if not DataSet.ControlsDisabled then
  begin
    cdsItmMov.Close;
    sqlItmMov.Params[0].AsInteger := cdsMovIDMOV.AsInteger;
    sqlItmMov.Params[1].AsInteger := fGetColigada;
    cdsItmMov.Open;

    cdsMovHistorico.Close;
    sqlMovHistorico.Params[0].AsInteger := cdsMovIDMOV.AsInteger;
    sqlMovHistorico.Params[1].AsInteger := fGetColigada;
    cdsMovHistorico.Open;

    cdsMovCompl.Close;
    sqlMovCompl.Params[0].AsInteger := cdsMovIDMOV.AsInteger;
    sqlMovCompl.Params[1].AsInteger := fGetColigada;
    cdsMovCompl.Open;

    if frmCadMovimentos <> nil then
    begin
      if (Copy(cdsMovCODTMV.AsString,0,3) = '1.2') and (cdsMovSTATUS.AsString = 'A') then
      begin
        frmCadMovimentos.DBedt_CodCFO.Tag  := 1;
        frmCadMovimentos.DBEdtCli_Nome.Tag := 1;
      end
      else
      begin
        frmCadMovimentos.DBedt_CodCFO.Tag  := 2;
        frmCadMovimentos.DBEdtCli_Nome.Tag := 2;
      end;
                                                  {movimento de nota}
      if ((cdsMovSTATUS.AsString = 'A') and not(Copy(cdsMovCODTMV.AsString,0,3) = '1.2') and (cdsMovINTEGRADO.AsInteger = 0)) or
         ((cdsMovSTATUS.AsString = 'A') and ((Copy(cdsMovCODTMV.AsString,0,3) = '1.2'))
         and not (VerificaRelac(cdsMovIDMOV.AsInteger)) and (cdsMovINTEGRADO.AsInteger = 0)) then
        HabilitaCampos(frmCadMovimentos)
      else
      begin
          DesabilitaCampos(frmCadMovimentos);
      end;
    end;
  end;
end;

procedure TdmMovimentos.cdsMovBeforeEdit(DataSet: TDataSet);
Var
  qAux :TSQLQuery;
  sSQL :String;
begin
  CriaQuery(qAux);
  sSQL := ' SELECT PERMITEAPROVACAO FROM CRMUSUARIO (NOLOCK) WHERE IDCRMUSUARIO = ' + IntToStr(fGetUsuario);

  qAux.Close;
  qAux.SQL.Text := sSQL;
  qAux.Open;

  if (cdsMovAPROVACAO.AsString = 'A') and (qAux.FieldByName('PERMITEAPROVACAO').AsInteger <> 1) then
  begin
    Application.MessageBox('Usuário não tem Permissão para Alterar Movimento Aprovado.','CRM',mb_ok + MB_ICONWARNING);
    Abort;
  end;


  FreeAndNil(qAux);
end;

procedure TdmMovimentos.cdsMovBeforePost(DataSet: TDataSet);
var
  sSerie :String;
begin
  if (dsMov.State in [dsinsert]) then
  begin
      cdsMovDATACRIACAO.AsDateTime := Date;
      cdsMovCODUSUARIO.AsString    := fGetNomeUsuario;
      cdsMovUSUARIOCRIACAO.AsString    := fGetNomeUsuario;

     if (cdsMovNUMEROMOV.AsString = '') then
     begin
         if (length(cdsMovSERIE.AsString) < 3) then
           sSerie := cdsMovSERIE.AsString +' '+'00000'
         else
           sSerie := cdsMovSERIE.AsString +'00000';

         if frmVisaoMovimentos.sBuscaNumMov = 'F' then
           sSerie := sSerie + cdsMovCODFILIAL.AsString
         else
           sSerie := sSerie + '0';

         cdsMovNUMEROMOV.AsString := ZerosEsq(inttostr(GeraCodigo(sSerie, 'T', fGetColigada)), 6);
     end;
  end
  else
     cdsMovCODUSUARIO.AsString   := fGetNomeUsuario;

end;

procedure TdmMovimentos.cdsMovComplNewRecord(DataSet: TDataSet);
begin
  cdsMovComplCODCOLIGADA.AsInteger := fGetColigada;
  cdsMovComplIDMOV.AsInteger := cdsMovIDMOV.AsInteger;
end;

procedure TdmMovimentos.cdsMovHistoricoNewRecord(DataSet: TDataSet);
begin
  cdsMovHistoricoCODCOLIGADA.AsInteger := fGetColigada;
  cdsMovHistoricoIDMOV.AsInteger := cdsMovIDMOV.AsInteger;
end;

procedure TdmMovimentos.cdsMovNewRecord(DataSet: TDataSet);
var
  qAux :TSQLQuery;
  sSQL :String;
begin
  cdsMovCODCOLIGADA.AsInteger       := fGetColigada;
  cdsMovIDMOV.AsInteger             := GeraCodigo('IDMOV', 'T', fGetColigada);
  cdsMovDATAEMISSAO.AsDateTime      := Date + 1;
  cdsMovDATASAIDA.AsDateTime        := Date + 1;
  cdsMovDATAMOVIMENTO.AsDateTime    := Date + 1;
  cdsMovDATAENTREGA.AsDateTime      := Date + 1;
  cdsMovINTEGRAAPLICACAO.AsString   := 'T';
  cdsMovTIPO.AsString               := 'P';
  cdsMovSTATUS.AsString             := 'A';
  cdsMovCODCOLCFO.Value             := 0;
  cdsMovCODMOEVALORLIQUIDO.AsString := 'R$';
  cdsMovCODTMV.AsString             := sCodTmv;
//  cdsMovFRETECIFOUFOB.AsInteger     := 1;
  cdsMovVALORBRUTO.AsFloat          := 0;
  cdsMovVALORLIQUIDO.AsFloat        := 0;
  cdsMovVALOROUTROS.AsFloat         := 0;
  cdsMovCODCOLCFOAUX.AsInteger      := 0;
  cdsMovCODCFOAUX.AsString          := 'CXXXXXXXXXX';
  cdsMovPRAZOENTREGA.AsInteger :=   DaysBetween(cdsMovDATAEMISSAO.AsDateTime, cdsMovDATAENTREGA.AsDateTime);

  // Traz o Local de Estoque Padrão //

  cdsMovCODLOC.AsString := dmPrincipal.cdsParametros.FieldByName('MOVCODLOCPADRAO').AsString;

  CriaQuery(qAux);

  sSQL := ' SELECT NOME FROM TLOC (NOLOCK) WHERE CODLOC = ''001'' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
  qAux.SQL.Text := sSQL;
  qAux.Open;

  cdsMovLOCALEST.AsString := qAux.Fields[0].AsString;
  //

  if (frmVisaoMovimentos <> nil) then
  begin
    qAux.Close;
    sSQL := ' SELECT SERIE FROM TTMVSERIE (NOLOCK) WHERE PRINCIPAL = 1  ' +
            ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND CODTMV = ' + QuotedStr(sCodTmv);

    qAux.SQL.Text := sSQL;
    qAux.Open;

    if not qAux.IsEmpty then
       cdsMovSERIE.Value := qAux.Fields[0].AsString;

    FreeAndNil(qAux);
  end;

end;

procedure TdmMovimentos.cdsMovSTATUSGetText(Sender: TField; var Text: string;
  DisplayText: Boolean);
var
  bNota :Boolean;

begin
  bNota := Copy(cdsMovCODTMV.AsString,0,3) = '1.2';

  if (Sender.Value = 'A') and not(bNota) then
    Text := 'Pendente'
  else
  if (Sender.Value = 'A') and (bNota) then
    Text := 'À Faturar'
  else
  if Sender.Value = 'G' then
    Text := 'Parc.Faturado'
  else
  if (Sender.Value = 'F') and not(bNota) then
    Text := 'Faturado'
  else
  if (Sender.Value = 'F') and (bNota) then
    Text := 'Faturado'
  else
  if Sender.Value = 'C' then
    Text := 'Cancelado'
  else
  if Sender.Value = 'U' then
    Text := 'Em Faturamento'
  else
  if Sender.Value = 'Q' then
     Text := 'Quitado'
  else
  if Sender.Value = 'I' then
     Text := 'Inativo'
  else
  if Sender.Value = 'B' then
     Text := 'Baixado'
  else
  if Sender.Value = 'R' then
     Text := 'Não Processado'
  else
  if Sender.Value = 'N' then
     Text := 'Normal'
  else
  if Sender.Value = 'D' then
     Text := 'Perda'
  else
  if Sender.Value = 'P' then
     Text := 'Parc.Quitado'
end;

procedure TdmMovimentos.DataModuleCreate(Sender: TObject);
begin
  sdsTipMov.Close;
  sdsTipMov.DataSet.ParamByName('CODCOLIGADA').AsInteger :=  fGetColigada;
  sdsTipMov.Open;

  sdsFilial.Close;
  sdsFilial.DataSet.Params[0].AsInteger :=  fGetColigada;
  sdsFilial.Open;

  sdsQualifica.Close;
  sdsQualifica.DataSet.Params[0].AsInteger :=  fGetColigada;
  sdsQualifica.Open;

  sdsMen.Close;
  sdsMen.DataSet.Params[0].AsInteger :=  fGetColigada;
  sdsMen.Open;

  lOficial := false;

  sqlPad := sqlMov.CommandText;
end;

procedure TdmMovimentos.dsItmMovHistoricoStateChange(Sender: TObject);
begin
   if (dsItmMovHistorico.State in [dsEdit,dsInsert])  then
  begin
    if not (cdsItmMov.State in [dsInsert,dsEdit]) then
        cdsItmMov.Edit;
  end
end;

procedure TdmMovimentos.dsItmMovStateChange(Sender: TObject);
begin
   if (dsItmMov.State = dsEdit)  then
    if (frmCadItmMovimentos <> nil) then
      frmCadItmMovimentos.PageControl1.ActivePageIndex := 1;
end;

procedure TdmMovimentos.dsMovComplStateChange(Sender: TObject);
begin
   if (dsMovCompl.State in [dsEdit,dsInsert])  then
  begin
    if not (cdsMov.State in [dsInsert,dsEdit]) then
        cdsMov.Edit;
  end
end;

procedure TdmMovimentos.dsMovHistoricoStateChange(Sender: TObject);
begin
  if (dsMovHistorico.State in [dsEdit,dsInsert])  then
  begin
    if not (cdsMov.State in [dsInsert,dsEdit]) then
        cdsMov.Edit;
  end
end;

procedure TdmMovimentos.dsMovStateChange(Sender: TObject);
begin
  if (dsMov.State = dsEdit)  then
  begin
    if (frmCadMovimentos <> nil) then
      frmCadMovimentos.PageControl1.ActivePageIndex := 1
  end
  else
  if (dsMov.State = dsBrowse)   then
    if (frmCadMovimentos <> nil) then
      frmCadMovimentos.PageControl1.ActivePageIndex := 0;
end;

procedure TdmMovimentos.dspAnexosUpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  raise Exception.Create(E.Message);
end;

procedure TdmMovimentos.dspItmMovGetTableName(Sender: TObject;
  DataSet: TDataSet; var TableName: string);
begin
  TableName := 'TITMMOV';
end;

procedure TdmMovimentos.dspItmMovHistoricoUpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  raise Exception.Create(E.Message);
end;

procedure TdmMovimentos.dspItmMovUpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  raise Exception.Create(E.Message);
end;

procedure TdmMovimentos.dspMovGetTableName(Sender: TObject; DataSet: TDataSet;
  var TableName: string);
begin
  TableName := 'TMOV';
end;

procedure TdmMovimentos.dspMovUpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  raise Exception.Create(E.Message);
end;

function TdmMovimentos.GeraSeq: Integer;
var
  Max : Integer;
  NSEQ :Integer;
  qAux :TSQLQuery;
begin
  CriaQuery(qAux, lOficial);
  QAux.SQL.Clear;
  QAux.SQL.Add( ' SELECT ISNULL(MAX(NSEQITMMOV),0) + 1 ULTIMO FROM TITMMOV (NOLOCK) WHERE CODCOLIGADA = ' + IntToStr(fGetColigada)  );
  QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(dmMovimentos.cdsMovIDMOV.Value)  );
  QAux.Open;

  Result := QAux.FieldByName('ULTIMO').AsInteger;
  FreeAndNil(qAux);
end;

procedure TdmMovimentos.IncluiMovExtra;
var
  qAux,qMov :TSQLQuery;
  sSQL,sMascPedido,
  sCodigo,sCodLoc,sCodFilial :String;
  idPedido,idItemPedido,IdPrj,idMov :Integer;
  //trans: TDBXTransaction;



  procedure IncluiItens;
  begin
    CriaQuery(qMov);

    sSQL := ' SELECT IDTRF,IDPRD,IDPRJ,PRECOUNITARIO,QUANTIDADE,DATAENTREGA, ' +
            ' IDMOV,NSEQITMMOV FROM TITMMOV (NOLOCK) WHERE '                   +
            ' CODCOLIGADA = ' + IntToStr(fGetColigada)                         +
            ' AND IDMOV = ' +  IntToStr(idMov);

    qMov.Close;
    qMov.SQL.Text := sSQL;
    qMov.Open;

    while not qMov.eof do
    begin
       sSQL := ' SELECT IDPRJ,IDPRD,IDTRF,PRECOORCADO,QTDEPEDIDO,DATAENTREGA ' +
               ' FROM MITEMPEDIDOMATEXTRA (NOLOCK) WHERE ' +
               ' CODCOLIGADA = ' + IntToStr(fGetColigada) +
               ' AND IDMOV = '   +  qMov.FieldByName('IDMOV').AsString +
               ' AND NSEQITMMOV = ' + qMov.FieldByName('NSEQITMMOV').AsString;

       qAux.Close;
       qAux.SQL.Text := sSQL;
       qAux.Open;

       if not qAux.IsEmpty then
       begin
         sSQL := ' UPDATE MITEMPEDIDOMATEXTRA SET IDPRD = ' + qMov.FieldByName('IDPRD').AsString                        + ',' +
                 ' IDPRJ = ' + qMov.FieldByName('IDPRJ').AsString                                                       + ',' +
                 ' IDTRF = ' + qMov.FieldByName('IDTRF').AsString                                                       + ',' +
                 ' PRECOORCADO = ' +  StringReplace(qMov.FieldByName('PRECOUNITARIO').AsString,',','.',[])            + ',' +
                 ' QTDEPEDIDO = ' +  StringReplace(qMov.FieldByName('QUANTIDADE').AsString,',','.',[])                  + ',' +
                 ' DATAENTREGA = ' + QuotedStr(FormatDateTime('YYYY-MM-DD',qMov.FieldByName('DATAENTREGA').AsDateTime))     +
                 ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND IDMOV = '   +  qMov.FieldByName('IDMOV').AsString +
                 ' AND NSEQITMMOV = ' + qMov.FieldByName('NSEQITMMOV').AsString;
       end
       else
       begin
         idItemPedido := GeraCodigo('IDITEMPEDIDOEXTRA','M', fGetColigada);

         sSQl := 'INSERT INTO MITEMPEDIDOMATEXTRA VALUES (' + IntToStr(fGetColigada)                 + ',' +
                 qMov.FieldByName('IDPRJ').AsString + ',' +  IntToStr(iDItemPedido) + ',' +  IntToStr(idPedido)  + ',' +
                 qMov.FieldByName('IDTRF').AsString + ',' + qMov.FieldByName('IDPRD').AsString       + ',' +
                 StringReplace(qMov.FieldByName('PRECOUNITARIO').AsString,',','.',[])                + ',' +
                 StringReplace(qMov.FieldByName('QUANTIDADE').AsString,',','.',[])                   + ',' +
                 QuotedStr(FormatDateTime('YYYY-MM-DD',qMov.FieldByName('DATAENTREGA').AsDateTime))  + ',' +
                 'NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,' + qMov.FieldByName('IDMOV').AsString      + ',' +
                 qMov.FieldByName('NSEQITMMOV').AsString  + ',' + QuotedStr(fGetNomeUsuario)         + ',' +
                 QuotedStr(FormatDateTime('YYYY-MM-DD',now)) + ',' +  QuotedStr(fGetNomeUsuario)     + ',' +
                 QuotedStr(FormatDateTime('YYYY-MM-DD',now)) + ')';
       end;

      SQLExecute(sSQL);

      qMov.Next;
    end;

    FreeAndNil(qMov)
  end;
begin
  try
    CriaQuery(qAux);

    idMov := cdsMovIDMOV.AsInteger;

    // Verifica se já tem Itens lancados com este Movimento
    sSQL := ' SELECT IDPRJ FROM TITMMOV (NOLOCK) WHERE ' +
            ' CODCOLIGADA = ' + IntToStr(fGetColigada) +
            ' AND IDMOV = ' +  IntToStr(idMov);

    qAux.Close;
    qAux.SQL.Text := sSQL;
    qAux.Open;

    if qAux.IsEmpty then
    begin
      FreeAndNil(qAux);
      Exit;
    end;

    IdPrj := qAux.Fields[0].AsInteger;

    //trans := dmPrincipal.Conn.BeginTransaction(TDBXIsolations.ReadCommitted);

    sSQL := ' SELECT IDPEDIDOEXTRA FROM MITEMPEDIDOMATEXTRA (NOLOCK) WHERE ' +
            ' CODCOLIGADA = ' + IntToStr(fGetColigada) +
            ' AND IDMOV = ' +  IntToStr(idMov);

    qAux.Close;
    qAux.SQL.Text := sSQL;
    qAux.Open;

    if qAux.IsEmpty then
    begin
      sCodFilial := cdsMovCODFILIAL.AsString;
      sCodLoc  := cdsMovCODLOC.AsString;



      sSQL :=  ' SELECT VALORSTR FROM MPARAMETRO (NOLOCK) WHERE PARAMETRO = ''MASCARACODPEDIDO'' ' +
               ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
               ' AND IDPRJ = ' +  IntToStr(IdPRJ);

      qAux.Close;
      qAux.SQL.Text := sSQL;
      qAux.Open;

      sMascPedido := qAux.Fields[0].AsString;


      sSQL := ' SELECT ISNULL(MAX(CODIGO),0) + 1 FROM MPEDIDOMAT (NOLOCK) WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
              ' AND IDPRJ = ' +  IntToStr(IdPRJ);

      qAux.Close;
      qAux.SQL.Text := sSQL;
      qAux.Open;

      if sMascPedido <> '' then
        sCodigo :=  FormatFloat(StringReplace(sMascPedido,'#','0',[]),qAux.Fields[0].AsFloat)
      else
        sCodigo :=  qAux.Fields[0].AsString;

      idPedido := GeraCodigo('IDPEDIDOEXTRA','M', fGetColigada);


      sSQl := 'INSERT INTO MPEDIDOMATEXTRA VALUES (' + IntToStr(fGetColigada) + ',' +
              IntToStr(IdPRJ) + ',' + IntToStr(idPedido) +  ',' +
              QuotedStr(sCodigo) + ',' + QuotedStr(FormatDateTime('YYYY-MM-DD',now)) + ',' + QuotedStr(fGetNomeUsuario) + ',' +
              QuotedStr(sCodTmvExtra) + ',1,1,NULL,0,' +  IfThen(sCodFilial = '','',QuotedStr(sCodFilial) + ',') +
              IfThen(sCodLoc = '','',QuotedStr(sCodLoc) + ',') + '1,NULL,NULL,NULL,'  +
              QuotedStr(fGetNomeUsuario) + ',' + QuotedStr(FormatDateTime('YYYY-MM-DD',now)) +
              ',' + QuotedStr(fGetNomeUsuario) + ',' + QuotedStr(FormatDateTime('YYYY-MM-DD',now)) + ')';

      SQLExecute(sSQL);
    end
    else
      idPedido := qAux.Fields[0].AsInteger;

    IncluiItens;

    //dmPrincipal.Conn.CommitFreeAndNil(trans);


  Except on e: Exception do
  begin
   //  dmPrincipal.Conn.RollbackFreeAndNil(trans);
     raise Exception.Create(E.Message);
  end;
  end;
end;

function TdmMovimentos.VerificaRelac(Idmov: Integer): Boolean;
var
  qAux :TSQLQUery;
  sSQL :String;
begin
  CriaQuery(qAux);
  sSQL := ' SELECT IDMOVORIGEM FROM TMOVRELAC (NOLOCK) WHERE IDMOVDESTINO = ' + IntToStr(IdMov) +
          ' AND CODCOLDESTINO = ' + IntToStr(FgetColigada);

  qAux.SQL.Text := sSQL;
  qAux.Open;

  Result := not(qAux.IsEmpty);

  FreeAndNil(qAux);
end;

end.
