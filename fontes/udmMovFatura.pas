unit udmMovFatura;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.Provider, Datasnap.DBClient, SimpleDS,StrUtils,Forms,Windows,
  Data.DBXMSSQL;

type
  TdmMovFatura = class(TDataModule)
    cdsMov: TClientDataSet;
    cdsMovIDMOV: TIntegerField;
    cdsMovCODCOLIGADA: TSmallintField;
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
    cdsMovLOCALEST: TStringField;
    cdsMovCONDPAG: TStringField;
    cdsMovTRANSPORTADORA: TStringField;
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
    sqlMovLOCALEST: TStringField;
    sqlMovCONDPAG: TStringField;
    sqlMovTRANSPORTADORA: TStringField;
    cdsItmMov: TClientDataSet;
    cdsItmMovNSEQITMMOV: TIntegerField;
    cdsItmMovIDPRD: TIntegerField;
    cdsItmMovCODIGOPRD: TStringField;
    cdsItmMovNOMEFANTASIA: TStringField;
    cdsItmMovPRECOUNITARIO: TFMTBCDField;
    cdsItmMovVALORTOTALITEM: TFMTBCDField;
    cdsItmMovCODUND: TStringField;
    cdsItmMovCODTB1FAT: TStringField;
    cdsItmMovCODCOLIGADA: TSmallintField;
    cdsItmMovIDMOV: TIntegerField;
    cdsItmMovQUANTIDADE: TFMTBCDField;
    cdsItmMovNUMEROSEQUENCIAL: TSmallintField;
    cdsItmMovCODCCUSTO: TStringField;
    cdsItmMovCCUSTO: TStringField;
    cdsItmMovCODLOC: TStringField;
    cdsItmMovCODFILIAL: TSmallintField;
    cdsItmMovDATAEMISSAO: TSQLTimeStampField;
    cdsItmMovDATAENTREGA: TSQLTimeStampField;
    cdsItmMovTOTALITEM: TAggregateField;
    dspItmMov: TDataSetProvider;
    dsItmMov: TDataSource;
    sqlItmMov: TSQLDataSet;
    cdsMovHistorico: TClientDataSet;
    cdsMovHistoricoCODCOLIGADA: TSmallintField;
    cdsMovHistoricoIDMOV: TIntegerField;
    cdsMovHistoricoHISTORICOLONGO: TMemoField;
    dspMovHistorico: TDataSetProvider;
    dsMovHistorico: TDataSource;
    sqlMovHistorico: TSQLDataSet;
    sqlMovHistoricoCODCOLIGADA: TSmallintField;
    sqlMovHistoricoIDMOV: TIntegerField;
    sqlMovHistoricoHISTORICOLONGO: TMemoField;
    cdsItmMovSEL: TIntegerField;
    cdsItmMovQUANTIDADEORIGINAL: TFMTBCDField;
    cdsItmMovQUANTIDADETOTAL: TFMTBCDField;
    cdsItmMovQUANTIDADEARECEBER: TFMTBCDField;
    sqlItmMovNSEQITMMOV: TIntegerField;
    sqlItmMovIDPRD: TIntegerField;
    sqlItmMovCODIGOPRD: TStringField;
    sqlItmMovNOMEFANTASIA: TStringField;
    sqlItmMovPRECOUNITARIO: TFMTBCDField;
    sqlItmMovVALORTOTALITEM: TFMTBCDField;
    sqlItmMovCODUND: TStringField;
    sqlItmMovCODTB1FAT: TStringField;
    sqlItmMovCODCOLIGADA: TSmallintField;
    sqlItmMovIDMOV: TIntegerField;
    sqlItmMovQUANTIDADE: TFMTBCDField;
    sqlItmMovNUMEROSEQUENCIAL: TSmallintField;
    sqlItmMovCODCCUSTO: TStringField;
    sqlItmMovCCUSTO: TStringField;
    sqlItmMovCODLOC: TStringField;
    sqlItmMovCODFILIAL: TSmallintField;
    sqlItmMovDATAEMISSAO: TSQLTimeStampField;
    sqlItmMovDATAENTREGA: TSQLTimeStampField;
    sqlItmMovQUANTIDADEORIGINAL: TFMTBCDField;
    sqlItmMovQUANTIDADETOTAL: TFMTBCDField;
    sqlItmMovQUANTIDADEARECEBER: TFMTBCDField;
    cdsItmMovQTDEFATURAR: TFloatField;
    cdsItmMovIDMOVORIGEM: TIntegerField;
    cdsItmMovNSEQORIGEM: TIntegerField;
    sqlMovIDNAT: TIntegerField;
    sqlMovCODNAT: TStringField;
    sqlMovNATUREZA: TStringField;
    cdsMovIDNAT: TIntegerField;
    cdsMovCODNAT: TStringField;
    cdsMovNATUREZA: TStringField;
    sqlItmMovIDNAT: TIntegerField;
    sqlItmMovCODNAT: TStringField;
    sqlItmMovNATUREZA: TStringField;
    cdsItmMovIDNAT: TIntegerField;
    cdsItmMovCODNAT: TStringField;
    cdsItmMovNATUREZA: TStringField;
    sdsNatureza: TSimpleDataSet;
    sdsNaturezaIDNAT: TIntegerField;
    sdsNaturezaCODNAT: TStringField;
    sdsNaturezaNOME: TStringField;
    dsNatureza: TDataSource;
    cdsMovCompl: TClientDataSet;
    dspMovCompl: TDataSetProvider;
    dsMovCompl: TDataSource;
    sqlMovCompl: TSQLDataSet;
    sqlMovVALORBRUTOINTERNO: TFMTBCDField;
    sqlMovCODTB1FLX: TStringField;
    sqlMovPLANOFINANC: TStringField;
    sqlMovCODCCUSTO: TStringField;
    sqlMovCCUSTO: TStringField;
    cdsMovVALORBRUTOINTERNO: TFMTBCDField;
    cdsMovCODTB1FLX: TStringField;
    cdsMovPLANOFINANC: TStringField;
    cdsMovCODCCUSTO: TStringField;
    cdsMovCCUSTO: TStringField;
    sqlMovUSUARIOCRIACAO: TStringField;
    sqlMovVALORFRETE: TFMTBCDField;
    sqlMovVALORDESC: TFMTBCDField;
    sqlMovVALORDESP: TFMTBCDField;
    sqlMovVALORSEGURO: TFMTBCDField;
    sqlMovVALOREXTRA2: TFMTBCDField;
    sqlMovCODMENDESCONTO: TStringField;
    sqlMovCODMENFRETE: TStringField;
    sqlMovCODMENDESPESA: TStringField;
    cdsMovUSUARIOCRIACAO: TStringField;
    cdsMovVALORFRETE: TFMTBCDField;
    cdsMovVALORDESC: TFMTBCDField;
    cdsMovVALORDESP: TFMTBCDField;
    cdsMovVALORSEGURO: TFMTBCDField;
    cdsMovVALOREXTRA2: TFMTBCDField;
    cdsMovCODMENDESCONTO: TStringField;
    cdsMovCODMENFRETE: TStringField;
    cdsMovCODMENDESPESA: TStringField;
    sqlItmMovCODTB2FAT: TStringField;
    sqlItmMovCODTB3FAT: TStringField;
    cdsItmMovCODTB2FAT: TStringField;
    cdsItmMovCODTB3FAT: TStringField;
    sqlMovCODCOLCFOAUX: TSmallintField;
    sqlMovCODCFOAUX: TStringField;
    sqlMovDATAENTREGA: TSQLTimeStampField;
    cdsMovCODCOLCFOAUX: TSmallintField;
    cdsMovCODCFOAUX: TStringField;
    cdsMovDATAENTREGA: TSQLTimeStampField;
    cdsItmMovHistorico: TClientDataSet;
    cdsItmMovHistoricoCODCOLIGADA: TSmallintField;
    cdsItmMovHistoricoIDMOV: TIntegerField;
    cdsItmMovHistoricoNSEQITMMOV: TIntegerField;
    cdsItmMovHistoricoHISTORICOLONGO: TMemoField;
    dspItmMovHistorico: TDataSetProvider;
    dsItmMovHistorico: TDataSource;
    sqlItmMovHistorico: TSQLDataSet;
    sqlItmMovHistoricoCODCOLIGADA: TSmallintField;
    sqlItmMovHistoricoIDMOV: TIntegerField;
    sqlItmMovHistoricoNSEQITMMOV: TIntegerField;
    sqlItmMovHistoricoHISTORICOLONGO: TMemoField;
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
    sqlMovVALORBRUTOORIG: TFMTBCDField;
    sqlMovCODTB5FAT: TStringField;
    sqlMovROMANEIO: TStringField;
    sqlMovPRAZOENTREGA: TIntegerField;
    cdsMovVALORBRUTOORIG: TFMTBCDField;
    cdsMovCODTB5FAT: TStringField;
    cdsMovROMANEIO: TStringField;
    cdsMovPRAZOENTREGA: TIntegerField;
    procedure cdsMovAfterScroll(DataSet: TDataSet);
    procedure cdsMovNewRecord(DataSet: TDataSet);
    procedure cdsItmMovNewRecord(DataSet: TDataSet);
    procedure cdsMovBeforePost(DataSet: TDataSet);
    procedure cdsItmMovBeforePost(DataSet: TDataSet);
    procedure cdsMovComplNewRecord(DataSet: TDataSet);
    procedure cdsMovHistoricoNewRecord(DataSet: TDataSet);
    procedure cdsItmMovQTDEFATURARChange(Sender: TField);
    procedure dspMovUpdateError(Sender: TObject; DataSet: TCustomClientDataSet;
      E: EUpdateError; UpdateKind: TUpdateKind;
      var Response: TResolverResponse);
    procedure dspItmMovUpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
      var Response: TResolverResponse);
    procedure dspMovHistoricoUpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
      var Response: TResolverResponse);
    procedure dspMovComplUpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
      var Response: TResolverResponse);
    procedure cdsItmMovAfterScroll(DataSet: TDataSet);
    procedure cdsItmMovHistoricoNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    sCodTmv :String;
    procedure AplicaMascaraNumMov;
  end;

var
  dmMovFatura: TdmMovFatura;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

uses untFuncoes,untVisaoMovimentos;

procedure TdmMovFatura.cdsItmMovAfterScroll(DataSet: TDataSet);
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

procedure TdmMovFatura.cdsItmMovBeforePost(DataSet: TDataSet);
begin
  if not (cdsMovIDNAT.IsNull) and not (cdsItmMovIDNAT.IsNull) then
  begin
    if (Length(cdsMovCodNat.AsString) = 8) and (cdsMovIDNAT.AsInteger <> cdsItmMovIDNAT.AsInteger) then
    begin
      Application.MessageBox('Natureza do Item não pode ser diferente do Movimento.Verifique!!','CRM',mb_ok + mb_iconWarning);
      Exit;
    end;
  end;
end;

procedure TdmMovFatura.cdsItmMovHistoricoNewRecord(DataSet: TDataSet);
begin
  cdsItmMovHistoricoCODCOLIGADA.AsInteger := fGetColigada;
  cdsItmMovHistoricoIDMOV.AsInteger := cdsMovIDMOV.AsInteger;
  cdsItmMovHistoricoNSEQITMMOV.AsInteger := cdsItmMovNSEQITMMOV.AsInteger;
end;

procedure TdmMovFatura.cdsItmMovNewRecord(DataSet: TDataSet);
begin
  cdsItmMovCODCOLIGADA.AsInteger := fGetColigada;
  cdsItmMovIDMOV.AsInteger := cdsMovIDMOV.AsInteger;
  cdsItmMovDATAEMISSAO.AsDateTime := Date;
  cdsItmMovCODFILIAL.AsInteger := cdsMovCODFILIAL.AsInteger;
  cdsItmMovQTDEFATURAR.AsFloat := 0;
end;

procedure TdmMovFatura.cdsItmMovQTDEFATURARChange(Sender: TField);
begin
   if cdsItmMovQTDEFATURAR.AsFloat > cdsItmMovQUANTIDADE.AsFloat then
    cdsItmMovQTDEFATURAR.AsFloat :=  cdsItmMovQUANTIDADE.AsFloat;
end;

procedure TdmMovFatura.cdsMovAfterScroll(DataSet: TDataSet);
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

  end;
end;

procedure TdmMovFatura.cdsMovBeforePost(DataSet: TDataSet);
var
  sSerie :String;
begin
  if (dsMov.State in [dsinsert]) then
  begin
      cdsMovDATACRIACAO.AsDateTime := Date;
      cdsMovCODUSUARIO.AsString    := fGetNomeUsuario;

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

         cdsMovNUMEROMOV.AsString := ZerosEsq(inttostr(GeraCodigo(sSerie, 'T')), 6);
     end;
  end;
end;

procedure TdmMovFatura.cdsMovComplNewRecord(DataSet: TDataSet);
begin
  cdsMovComplCODCOLIGADA.AsInteger := fGetColigada;
  cdsMovComplIDMOV.AsInteger := cdsMovIDMOV.AsInteger;
end;

procedure TdmMovFatura.cdsMovHistoricoNewRecord(DataSet: TDataSet);
begin
  cdsMovHistoricoIDMOV.AsInteger := cdsMovidmov.AsInteger;
  cdsMovHistoricoCODCOLIGADA.AsInteger := fgetcoligada;
end;

procedure TdmMovFatura.cdsMovNewRecord(DataSet: TDataSet);
var
  qAux :TSQLQuery;
  sSQL :String;
begin
  cdsMovCODCOLIGADA.AsInteger       := fGetColigada;
  cdsMovIDMOV.AsInteger             := GeraCodigo('IDMOV', 'T');
  cdsMovDATAEMISSAO.AsDateTime      := Date;
  cdsMovDATASAIDA.AsDateTime        := Date;
  cdsMovDATAMOVIMENTO.AsDateTime    := Date;
  cdsMovCODFILIAL.AsInteger         := 1;
  cdsMovINTEGRAAPLICACAO.AsString   := 'T';
  cdsMovTIPO.AsString               := 'P';
  cdsMovSTATUS.AsString             := 'A';
//  cdsMovCODLOC.Value              := '010';
  cdsMovCODCOLCFO.Value             := 0;
  cdsMovCODMOEVALORLIQUIDO.AsString := 'R$';
  cdsMovCODTMV.AsString             := sCodTmv;
  cdsMovFRETECIFOUFOB.AsInteger     := 1;
  cdsMovVALORBRUTO.AsFloat          := 0;
  cdsMovVALORLIQUIDO.AsFloat        := 0;
  cdsMovVALOROUTROS.AsFloat         := 0;
//  cdsMovCODCOLCFOAUX.AsInteger      := 0;
//  cdsMovCODCFOAUX.AsString          := 'CXXXXXXXXXX';

  CriaQuery(qAux);

  sSQL := ' SELECT SERIE FROM TTMVSERIE WHERE PRINCIPAL = 1  ' +
          ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND CODTMV = ' + QuotedStr(sCodTmv);

  qAux.SQL.Text := sSQL;
  qAux.Open;

  if not (qAux.IsEmpty) and not(frmVisaoMovimentos.bEditaSerie) then
     cdsMovSERIE.Value := qAux.Fields[0].AsString;

  FreeAndNil(qAux);
end;

procedure TdmMovFatura.dspItmMovUpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  raise Exception.Create(E.Message);
end;

procedure TdmMovFatura.dspMovComplUpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  raise Exception.Create(E.Message);
end;

procedure TdmMovFatura.dspMovHistoricoUpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  raise Exception.Create(E.Message);
end;

procedure TdmMovFatura.dspMovUpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  raise Exception.Create(E.Message);
end;

procedure TdmMovFatura.AplicaMascaraNumMov;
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


  FreeAndNil(qAux);
end;

end.
