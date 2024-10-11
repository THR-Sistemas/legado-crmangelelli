unit uInsereTtrbMov;

interface

type
  TInsereTtrbMov = class(TObject)
{$REGION 'Definicoes InsereMovRelac'}
  private
    { Private declarations }
      FCODCOLIGADA: Integer;
      FBCODCOLIGADA: Boolean;
      FIDMOV: Integer;
      FBIDMOV: Boolean;
      FNSEQITMMOV: Integer;
      FBNSEQITMMOV: Boolean;
      FCODTRB: String;
      FBCODTRB: Boolean;
      FBASEDECALCULO: Extended;
      FBBASEDECALCULO: Boolean;
      FALIQUOTA: Extended;
      FBALIQUOTA: Boolean;
      FVALOR: Extended;
      FBVALOR: Boolean;
      FFATORREDUCAO: Extended;
      FBFATORREDUCAO: Boolean;
      FFATORSUBSTTRIB: Extended;
      FBFATORSUBSTTRIB: Boolean;
      FBASEDECALCULOCALCULADA: Extended;
      FBBASEDECALCULOCALCULADA: Boolean;
      FEDITADO: Integer;
      FBEDITADO: Boolean;
      FVLRISENTO: Extended;
      FBVLRISENTO: Boolean;
      FCODRETENCAO: String;
      FBCODRETENCAO: Boolean;
      FTIPORECOLHIMENTO: String;
      FBTIPORECOLHIMENTO: Boolean;
      FCODTRBBASE: String;
      FBCODTRBBASE: Boolean;
      FPERCDIFERIMENTOPARCIALICMS: Extended;
      FBPERCDIFERIMENTOPARCIALICMS: Boolean;
      FSITTRIBUTARIA: String;
      FBSITTRIBUTARIA: Boolean;
      FMODALIDADEBC: Integer;
      FBMODALIDADEBC: Boolean;
      FALIQUOTAPORVALOR: Extended;
      FBALIQUOTAPORVALOR: Boolean;
      FCODUNDREFERENCIA: String;
      FBCODUNDREFERENCIA: Boolean;
      FBASECHEIA: Extended;
      FBBASECHEIA: Boolean;
      procedure SetBASEDECALCULO(const Value: Extended);
      procedure SetALIQUOTA(const Value: Extended);
      procedure SetVALOR(const Value: Extended);
      procedure SetFATORREDUCAO(const Value: Extended);
      procedure SetFATORSUBSTTRIB(const Value: Extended);
      procedure SetBASEDECALCULOCALCULADA(const Value: Extended);
      procedure SetEDITADO(const Value: Integer);
      procedure SetVLRISENTO(const Value: Extended);
      procedure SetCODRETENCAO(const Value: String);
      procedure SetTIPORECOLHIMENTO(const Value: String);
      procedure SetCODTRBBASE(const Value: String);
      procedure SetPERCDIFERIMENTOPARCIALICMS(const Value: Extended);
      procedure SetSITTRIBUTARIA(const Value: String);
      procedure SetMODALIDADEBC(const Value: Integer);
      procedure SetALIQUOTAPORVALOR(const Value: Extended);
      procedure SetCODUNDREFERENCIA(const Value: String);
      procedure SetBASECHEIA(const Value: Extended);
  published
      property CODCOLIGADA: Integer read FCODCOLIGADA;
      property B_CODCOLIGADA: Boolean read FBCODCOLIGADA;
      property IDMOV: Integer read FIDMOV;
      property B_IDMOV: Boolean read FBIDMOV;
      property NSEQITMMOV: Integer read FNSEQITMMOV;
      property B_NSEQITMMOV: Boolean read FBNSEQITMMOV;
      property CODTRB: String read FCODTRB;
      property B_CODTRB: Boolean read FBCODTRB;
      property BASEDECALCULO: Extended read FBASEDECALCULO write SetBASEDECALCULO;
      property B_BASEDECALCULO: Boolean read FBBASEDECALCULO;
      property ALIQUOTA: Extended read FALIQUOTA write SetALIQUOTA;
      property B_ALIQUOTA: Boolean read FBALIQUOTA;
      property VALOR: Extended read FVALOR write SetVALOR;
      property B_VALOR: Boolean read FBVALOR;
      property FATORREDUCAO: Extended read FFATORREDUCAO write SetFATORREDUCAO;
      property B_FATORREDUCAO: Boolean read FBFATORREDUCAO;
      property FATORSUBSTTRIB: Extended read FFATORSUBSTTRIB write SetFATORSUBSTTRIB;
      property B_FATORSUBSTTRIB: Boolean read FBFATORSUBSTTRIB;
      property BASEDECALCULOCALCULADA: Extended read FBASEDECALCULOCALCULADA write SetBASEDECALCULOCALCULADA;
      property B_BASEDECALCULOCALCULADA: Boolean read FBBASEDECALCULOCALCULADA;
      property EDITADO: Integer read FEDITADO write SetEDITADO;
      property B_EDITADO: Boolean read FBEDITADO;
      property VLRISENTO: Extended read FVLRISENTO write SetVLRISENTO;
      property B_VLRISENTO: Boolean read FBVLRISENTO;
      property CODRETENCAO: String read FCODRETENCAO write SetCODRETENCAO;
      property B_CODRETENCAO: Boolean read FBCODRETENCAO;
      property TIPORECOLHIMENTO: String read FTIPORECOLHIMENTO write SetTIPORECOLHIMENTO;
      property B_TIPORECOLHIMENTO: Boolean read FBTIPORECOLHIMENTO;
      property CODTRBBASE: String read FCODTRBBASE write SetCODTRBBASE;
      property B_CODTRBBASE: Boolean read FBCODTRBBASE;
      property PERCDIFERIMENTOPARCIALICMS: Extended read FPERCDIFERIMENTOPARCIALICMS write SetPERCDIFERIMENTOPARCIALICMS;
      property B_PERCDIFERIMENTOPARCIALICMS: Boolean read FBPERCDIFERIMENTOPARCIALICMS;
      property SITTRIBUTARIA: String read FSITTRIBUTARIA write SetSITTRIBUTARIA;
      property B_SITTRIBUTARIA: Boolean read FBSITTRIBUTARIA;
      property MODALIDADEBC: Integer read FMODALIDADEBC write SetMODALIDADEBC;
      property B_MODALIDADEBC: Boolean read FBMODALIDADEBC;
      property ALIQUOTAPORVALOR: Extended read FALIQUOTAPORVALOR write SetALIQUOTAPORVALOR;
      property B_ALIQUOTAPORVALOR: Boolean read FBALIQUOTAPORVALOR;
      property CODUNDREFERENCIA: String read FCODUNDREFERENCIA write SetCODUNDREFERENCIA;
      property B_CODUNDREFERENCIA: Boolean read FBCODUNDREFERENCIA;
      property BASECHEIA: Extended read FBASECHEIA write SetBASECHEIA;
      property B_BASECHEIA: Boolean read FBBASECHEIA;

{$ENDREGION Definicoes InsereMovRelac}
  public
    { Public declarations }
    constructor Create(ACodColigada, AIdMov, ANSeqItmMov: Integer; ACodTrb: String); reintroduce; overload;
  end;

implementation

{ TInsereTtrbMov }

constructor TInsereTtrbMov.Create(ACodColigada, AIdMov,
  ANSeqItmMov: Integer; ACodTrb: String);
begin
  FCODCOLIGADA := ACodColigada;
  FBCODCOLIGADA := true;
  FIDMOV := AIdMov;
  FBIDMOV := true;
  FNSEQITMMOV := ANSeqItmMov;
  FBNSEQITMMOV := true;
  FCODTRB := ACodTrb;
  FBCODTRB := true;
end;

procedure TInsereTtrbMov.SetALIQUOTA(const Value: Extended);
begin
  FBALIQUOTA := true;
  FALIQUOTA := Value;
end;

procedure TInsereTtrbMov.SetALIQUOTAPORVALOR(const Value: Extended);
begin
  FBALIQUOTAPORVALOR := true;
  FALIQUOTAPORVALOR := Value;
end;

procedure TInsereTtrbMov.SetBASECHEIA(const Value: Extended);
begin
  FBBASECHEIA := true;
  FBASECHEIA := Value;
end;

procedure TInsereTtrbMov.SetBASEDECALCULO(const Value: Extended);
begin
  FBBASEDECALCULO := true;
  FBASEDECALCULO := Value;
end;

procedure TInsereTtrbMov.SetBASEDECALCULOCALCULADA(const Value: Extended);
begin
  FBBASEDECALCULOCALCULADA := true;
  FBASEDECALCULOCALCULADA := Value;
end;

procedure TInsereTtrbMov.SetCODRETENCAO(const Value: String);
begin
  FBCODRETENCAO := true;
  FCODRETENCAO := Value;
end;

procedure TInsereTtrbMov.SetCODTRBBASE(const Value: String);
begin
  FBCODTRBBASE := true;
  FCODTRBBASE := Value;
end;

procedure TInsereTtrbMov.SetCODUNDREFERENCIA(const Value: String);
begin
  FBCODUNDREFERENCIA := true;
  FCODUNDREFERENCIA := Value;
end;

procedure TInsereTtrbMov.SetEDITADO(const Value: Integer);
begin
  FBEDITADO := true;
  FEDITADO := Value;
end;

procedure TInsereTtrbMov.SetFATORREDUCAO(const Value: Extended);
begin
  FBFATORREDUCAO := true;
  FFATORREDUCAO := Value;
end;

procedure TInsereTtrbMov.SetFATORSUBSTTRIB(const Value: Extended);
begin
  FBFATORSUBSTTRIB := true;
  FFATORSUBSTTRIB := Value;
end;

procedure TInsereTtrbMov.SetMODALIDADEBC(const Value: Integer);
begin
  FBMODALIDADEBC := true;
  FMODALIDADEBC := Value;
end;

procedure TInsereTtrbMov.SetPERCDIFERIMENTOPARCIALICMS(
  const Value: Extended);
begin
  FBPERCDIFERIMENTOPARCIALICMS := true;
  FPERCDIFERIMENTOPARCIALICMS := Value;
end;

procedure TInsereTtrbMov.SetSITTRIBUTARIA(const Value: String);
begin
  FBSITTRIBUTARIA := true;
  FSITTRIBUTARIA := Value;
end;

procedure TInsereTtrbMov.SetTIPORECOLHIMENTO(const Value: String);
begin
  FBTIPORECOLHIMENTO := true;
  FTIPORECOLHIMENTO := Value;
end;

procedure TInsereTtrbMov.SetVALOR(const Value: Extended);
begin
  FBVALOR := true;
  FVALOR := Value;
end;

procedure TInsereTtrbMov.SetVLRISENTO(const Value: Extended);
begin
  FBVLRISENTO := true;
  FVLRISENTO := Value;
end;

end.
