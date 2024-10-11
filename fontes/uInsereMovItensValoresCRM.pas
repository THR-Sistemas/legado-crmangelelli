unit uInsereMovItensValoresCRM;

interface

type
  TInsereMovItensValoresCRM = class(TObject)
{$REGION 'Definicoes InsereMovItensValoresCRM'}
  private
    { Private declarations }
    _CalcularValoresTMOV: Boolean;
    _AjustarSaldo: Boolean;
    _AumentarEstoque: Boolean;

    FCodColigada: Integer;
    BFCODCOLIGADA: Boolean;
    FIdMov: Integer;
    BFIDMOV: Boolean;
    FNSeqItmMov: Integer;
    BFNSEQITMMOV: Boolean;
    FNumeroSequencial: Integer;
    BFNUMEROSEQUENCIAL: Boolean;
    FIdPrd: Integer;
    BFIDPRD: Boolean;
    FCodTip: String;
    BFCODTIP: Boolean;
    FQuantidade: Extended;
    BFQUANTIDADE: Boolean;
    FPrecoUnitario: Extended;
    BFPRECOUNITARIO: Boolean;
    FPrecoTabela: Extended;
    BFPRECOTABELA: Boolean;
    FPercentualDesc: Extended;
    BFPERCENTUALDESC: Boolean;
    FValorDesc: Extended;
    BFVALORDESC: Boolean;
    FPercentualDesp: Extended;
    BFPERCENTUALDESP: Boolean;
    FValorDesp: Extended;
    BFVALORDESP: Boolean;
    FDataEmissao: TDateTime;
    BFDATAEMISSAO: Boolean;
    FCodMen: String;
    BFCODMEN: Boolean;
    FNumeroTributos: Integer;
    BFNUMEROTRIBUTOS: Boolean;
    FCodTB1Fat: String;
    BFCODTB1FAT: Boolean;
    FCodTB2Fat: String;
    BFCODTB2FAT: Boolean;
    FCodTB3Fat: String;
    BFCODTB3FAT: Boolean;
    FCodTB4Fat: String;
    BFCODTB4FAT: Boolean;
    FCodTB5Fat: String;
    BFCODTB5FAT: Boolean;
    FCodTB1Flx: String;
    BFCODTB1FLX: Boolean;
    FCodTB2Flx: String;
    BFCODTB2FLX: Boolean;
    FCodTB3Flx: String;
    BFCODTB3FLX: Boolean;
    FCodTB4Flx: String;
    BFCODTB4FLX: Boolean;
    FCodTB5Flx: String;
    BFCODTB5FLX: Boolean;
    FCampoLivre: String;
    BFCAMPOLIVRE: Boolean;
    FCodUnd: String;
    BFCODUND: Boolean;
    FQuantidadeAReceber: Extended;
    BFQUANTIDADEARECEBER: Boolean;
    FCodNat: String;
    BFCODNAT: Boolean;
    FCodCpg: String;
    BFCODCPG: Boolean;
    FDataEntrega: TDateTime;
    BFDATAENTREGA: Boolean;
    FPrateleira: String;
    BFPRATELEIRA: Boolean;
    FIdCNT: Integer;
    BFIDCNT: Boolean;
    FNSeqItmCNT: Integer;
    BFNSEQITMCNT: Boolean;
    FDataFatDec: Extended;
    BFDATAFATDEC: Boolean;
    FDataIniFat: TDateTime;
    BFDATAINIFAT: Boolean;
    FDataFimFat: TDateTime;
    BFDATAFIMFAT: Boolean;
    FFlagEfeitoSaldo: Integer;
    BFFLAGEFEITOSALDO: Boolean;
    FValorUnitario: Extended;
    BFVALORUNITARIO: Boolean;
    FValorFinanceiro: Extended;
    BFVALORFINANCEIRO: Boolean;
    FImprimeMov: Integer;
    BFIMPRIMEMOV: Boolean;
    FCodCCusto: String;
    BFCODCCUSTO: Boolean;
    FFlagRepasse: Integer;
    BFFLAGREPASSE: Boolean;
    FAliqOrdenacao: Extended;
    BFALIQORDENACAO: Boolean;
    FQuantidadeOriginal: Extended;
    BFQUANTIDADEORIGINAL: Boolean;
    FIdNat: Integer;
    BFIDNAT: Boolean;
    FFlag: Integer;
    BFFLAG: Boolean;
    FChapa: String;
    BFCHAPA: Boolean;
    FInicio: TDateTime;
    BFINICIO: Boolean;
    FTermino: TDateTime;
    BFTERMINO: Boolean;
    FPrevInicio: TDateTime;
    BFPREVINICIO: Boolean;
    FStatus: String;
    BFSTATUS: Boolean;
    FBlock: Integer;
    BFBLOCK: Boolean;
    FFlagReFaturamento: Integer;
    BFFLAGREFATURAMENTO: Boolean;
    FIdCNTDestino: Integer;
    BFIDCNTDESTINO: Boolean;
    FNSeqItmCNTDest: Integer;
    BFNSEQITMCNTDEST: Boolean;
    FFatorConvUnd: Extended;
    BFFATORCONVUND: Boolean;
    FIdPRJ: Integer;
    BFIDPRJ: Boolean;
    FIdTRF: Integer;
    BFIDTRF: Boolean;
    FValorTotalItem: Extended;
    BFVALORTOTALITEM: Boolean;
    FValorCodigoPRD: String;
    BFVALORCODIGOPRD: Boolean;
    FTipoCodigoPrd: Integer;
    BFTIPOCODIGOPRD: Boolean;
    FQtdUndPedido: Extended;
    BFQTDUNDPEDIDO: Boolean;
    FTributacaoECF: String;
    BFTRIBUTACAOECF: Boolean;
    FCodFilial: Integer;
    BFCODFILIAL: Boolean;
    FCodDepartamento: String;
    BFCODDEPARTAMENTO: Boolean;
    FIdPrdComposto: Integer;
    BFIDPRDCOMPOSTO: Boolean;
    FQuantidadeSeparada: Extended;
    BFQUANTIDADESEPARADA: Boolean;
    FPercentComissao: Extended;
    BFPERCENTCOMISSAO: Boolean;
    FIndiceNCM: String;
    BFINDICENCM: Boolean;
    FNCM: String;
    BFNCM: Boolean;
    FCodRPR: String;
    BFCODRPR: Boolean;
    FComissaoRepres: Extended;
    BFCOMISSAOREPRES: Boolean;
    FNSeqItmCNTMedicao: Integer;
    BFNSEQITMCNTMEDICAO: Boolean;
    FValorEscrituracao: Extended;
    BFVALORESCRITURACAO: Boolean;
    FValorFinPedido: Extended;
    BFVALORFINPEDIDO: Boolean;
    FValorFreteCTRC: Extended;
    BFVALORFRETECTRC: Boolean;
    FValorOPFrm1: Extended;
    BFVALOROPFRM1: Boolean;
    FValorOPFrm2: Extended;
    BFVALOROPFRM2: Boolean;
    FIdObjOficina: String;
    BFIDOBJOFICINA: Boolean;
    FPrecoEditado: Integer;
    BFPRECOEDITADO: Boolean;
    FQtdEVolumeUnitario: Integer;
    BFQTDEVOLUMEUNITARIO: Boolean;
    FIdGrd: Integer;
    BFIDGRD: Boolean;
    FCodVen1: String;
    BFCODVEN1: Boolean;
    FCodLocAlbn: String;
    BFCODLOCALBN: Boolean;
    FRegistroExportacao: String;
    BFREGISTROEXPORTACAO: Boolean;
    FDataRe: TDateTime;
    BFDATARE: Boolean;
    FPrecoTotalEditado: Integer;
    BFPRECOTOTALEDITADO: Boolean;
    FCST: String;
    BFCST: Boolean;
    FValorDescCondiconalItm: Extended;
    BFVALORDESCCONDICONALITM: Boolean;
    FValorDespCondicionalItm: Extended;
    BFVALORDESPCONDICIONALITM: Boolean;
    FDataOrcamento: TDateTime;
    BFDATAORCAMENTO: Boolean;
    FCodTbOrcamento: String;
    BFCODTBORCAMENTO: Boolean;
    FRateioFrete: Extended;
    BFRATEIOFRETE: Boolean;
    FRateioSeguro: Extended;
    BFRATEIOSEGURO: Boolean;
    FRateioDesc: Extended;
    BFRATEIODESC: Boolean;
    FRateioDesp: Extended;
    BFRATEIODESP: Boolean;
    FRateioExtra1: Extended;
    BFRATEIOEXTRA1: Boolean;
    FRateioExtra2: Extended;
    BFRATEIOEXTRA2: Boolean;
    FRateioFreteCTRC: Extended;
    BFRATEIOFRETECTRC: Boolean;
    FRateioDedMat: Extended;
    BFRATEIODEDMAT: Boolean;
    FRateioDedSub: Extended;
    BFRATEIODEDSUB: Boolean;
    FRateioDedOut: Extended;
    BFRATEIODEDOUT: Boolean;
    FIdClassifEnergiaComunic: Integer;
    BFIDCLASSIFENERGIACOMUNIC: Boolean;
    FValorUntOrcamento: Extended;
    BFVALORUNTORCAMENTO: Boolean;
    FValServicoNFE: Extended;
    BFVALSERVICONFE: Boolean;
    FCodLoc: String;
    BFCODLOC: Boolean;
    FValorBem: Extended;
    BFVALORBEM: Boolean;
    FValorLiquido: Extended;
    BFVALORLIQUIDO: Boolean;
    FCodigoCodif: String;
    BFCODIGOCODIF: Boolean;
    FCodMunServico: String;
    BFCODMUNSERVICO: Boolean;
    FCodEtdMunServ: String;
    BFCODETDMUNSERV: Boolean;
    FRateioCCustoDepto: Extended;
    BFRATEIOCCUSTODEPTO: Boolean;
    FCustoReposicao: Extended;
    BFCUSTOREPOSICAO: Boolean;
    FCustoReposicaoB: Extended;
    BFCUSTOREPOSICAOB: Boolean;
    FValorFinTerceiros: Extended;
    BFVALORFINTERCEIROS: Boolean;
    FValorFinancGerencial: Extended;
    BFVALORFINANCGERENCIAL: Boolean;
    FCodigoServico: String;
    BFCODIGOSERVICO: Boolean;
    FValorUnitGerencial: Extended;
    BFVALORUNITGERENCIAL: Boolean;
    FIdIntegracao: String;
    BFIDINTEGRACAO: Boolean;
    FIdTabPreco: Integer;
    BFIDTABPRECO: Boolean;
    FValorBrutoItem: Extended;
    BFVALORBRUTOITEM: Boolean;
    FValorBrutoItemOrig: Extended;
    BFVALORBRUTOITEMORIG: Boolean;
    FCodColTbOrcamento: Integer;
    BFCODCOLTBORCAMENTO: Boolean;
    FCodPublic: Integer;
    BFCODPUBLIC: Boolean;
    FQuantidadeTotal: Extended;
    BFQUANTIDADETOTAL: Boolean;
    FProdutoSubstituto: Integer;
    BFPRODUTOSUBSTITUTO: Boolean;
    FCodTBGrupoOrc: String;
    BFCODTBGRUPOORC: Boolean;
    FPrecoUnitarioSelec: Integer;
    BFPRECOUNITARIOSELEC: Boolean;
    FValorRateioLan: Extended;
    BFVALORRATEIOLAN: Boolean;
    procedure SetNSeqItmMov(const Value: Integer);
    procedure SetNumeroSequencial(const Value: Integer);
    procedure SetCodTip(const Value: String);
    procedure SetQuantidade(const Value: Extended);
    procedure SetPrecoUnitario(const Value: Extended);
    procedure SetPrecoTabela(const Value: Extended);
    procedure SetPercentualDesc(const Value: Extended);
    procedure SetValorDesc(const Value: Extended);
    procedure SetPercentualDesp(const Value: Extended);
    procedure SetValorDesp(const Value: Extended);
    procedure SetDataEmissao(const Value: TDateTime);
    procedure SetCodMen(const Value: String);
    procedure SetNumeroTributos(const Value: Integer);
    procedure SetCodTB1Fat(const Value: String);
    procedure SetCODTB2FAT(const Value: String);
    procedure SetCODTB3FAT(const Value: String);
    procedure SetCODTB4FAT(const Value: String);
    procedure SetCODTB5FAT(const Value: String);
    procedure SetCodTB1Flx(const Value: String);
    procedure SetCodTB2Flx(const Value: String);
    procedure SetCodTB3Flx(const Value: String);
    procedure SetCodTB4Flx(const Value: String);
    procedure SetCodTB5Flx(const Value: String);
    procedure SetCampoLivre(const Value: String);
    procedure SetCodUnd(const Value: String);
    procedure SetQuantidadeAReceber(const Value: Extended);
    procedure SetCodNat(const Value: String);
    procedure SetCodCpg(const Value: String);
    procedure SetDataEntrega(const Value: TDateTime);
    procedure SetPrateleira(const Value: String);
    procedure SetIdCNT(const Value: Integer);
    procedure SetNSeqItmCNT(const Value: Integer);
    procedure SetDataFatDec(const Value: Extended);
    procedure SetDataIniFat(const Value: TDateTime);
    procedure SetDataFimFat(const Value: TDateTime);
    procedure SetFlagEfeitoSaldo(const Value: Integer);
    procedure SetValorUnitario(const Value: Extended);
    procedure SetValorFinanceiro(const Value: Extended);
    procedure SetImprimeMov(const Value: Integer);
    procedure SetCodCCusto(const Value: String);
    procedure SetFlagRepasse(const Value: Integer);
    procedure SetAliqOrdenacao(const Value: Extended);
    procedure SetQuantidadeOriginal(const Value: Extended);
    procedure SetIdNat(const Value: Integer);
    procedure SetFlag(const Value: Integer);
    procedure SetChapa(const Value: String);
    procedure SetInicio(const Value: TDateTime);
    procedure SetTermino(const Value: TDateTime);
    procedure SetPrevInicio(const Value: TDateTime);
    procedure SetStatus(const Value: String);
    procedure SetBlock(const Value: Integer);
    procedure SetFlagRefaturamento(const Value: Integer);
    procedure SetIdCNTDestino(const Value: Integer);
    procedure SetNSeqItmCNTDest(const Value: Integer);
    procedure SetFatorConvUnd(const Value: Extended);
    procedure SetIdPRJ(const Value: Integer);
    procedure SetIdTRF(const Value: Integer);
    procedure SetValorTotalItem(const Value: Extended);
    procedure SetValorCodigoPrd(const Value: String);
    procedure SetTipoCodigoPrd(const Value: Integer);
    procedure SetQtdUndPedido(const Value: Extended);
    procedure SetTributacaoECF(const Value: String);
    procedure SetCodFilial(const Value: Integer);
    procedure SetCodDepartamento(const Value: String);
    procedure SetIdPrdComposto(const Value: Integer);
    procedure SetQuantidadeSeparada(const Value: Extended);
    procedure SetPercentComissao(const Value: Extended);
    procedure SetIndiceNCM(const Value: String);
    procedure SetNCM(const Value: String);
    procedure SetCodRPR(const Value: String);
    procedure SetComissaoRepres(const Value: Extended);
    procedure SetNSeqItmCNTMedicao(const Value: Integer);
    procedure SetValorEscrituracao(const Value: Extended);
    procedure SetValorFinPedido(const Value: Extended);
    procedure SetValorFreteCTRC(const Value: Extended);
    procedure SetValorOPFrm1(const Value: Extended);
    procedure SetValorOPFrm2(const Value: Extended);
    procedure SetIdObjOficina(const Value: String);
    procedure SetPrecoEditado(const Value: Integer);
    procedure SetQtdeVolumeUnitario(const Value: Integer);
    procedure SetIdGrd(const Value: Integer);
    procedure SetCodVen1(const Value: String);
    procedure SetCodLocAlbn(const Value: String);
    procedure SetRegistroExportacao(const Value: String);
    procedure SetDataRe(const Value: TDateTime);
    procedure SetPrecoTotalEditado(const Value: Integer);
    procedure SetCST(const Value: String);
    procedure SetValorDescCondiconalItm(const Value: Extended);
    procedure SetValorDespCondicionalItm(const Value: Extended);
    procedure SetDataOrcamento(const Value: TDateTime);
    procedure SetCodTBOrcamento(const Value: String);
    procedure SetRateioFrete(const Value: Extended);
    procedure SetRateioSeguro(const Value: Extended);
    procedure SetRateioDesc(const Value: Extended);
    procedure SetRateioDesp(const Value: Extended);
    procedure SetRateioExtra1(const Value: Extended);
    procedure SetRateioExtra2(const Value: Extended);
    procedure SetRateioFreteCTRC(const Value: Extended);
    procedure SetRateioDedMat(const Value: Extended);
    procedure SetRateioDedSub(const Value: Extended);
    procedure SetRateioDedOut(const Value: Extended);
    procedure SetIdClassifEnergiaComunic(const Value: Integer);
    procedure SetValorUntOrcamento(const Value: Extended);
    procedure SetValServicoNFE(const Value: Extended);
    procedure SetCodLoc(const Value: String);
    procedure SetValorBem(const Value: Extended);
    procedure SetValorLiquido(const Value: Extended);
    procedure SetCodigoCodif(const Value: String);
    procedure SetCodMunServico(const Value: String);
    procedure SetCodEtdMunServ(const Value: String);
    procedure SetRateioCCustoDePto(const Value: Extended);
    procedure SetCustoReposicao(const Value: Extended);
    procedure SetCustoReposicaoB(const Value: Extended);
    procedure SetValorFinTerceiros(const Value: Extended);
    procedure SetValorFinancGerencial(const Value: Extended);
    procedure SetCodigoServico(const Value: String);
    procedure SetValorUnitGerencial(const Value: Extended);
    procedure SetIdIntegracao(const Value: String);
    procedure SetIdTabPreco(const Value: Integer);
    procedure SetValorBrutoItem(const Value: Extended);
    procedure SetValorBrutoItemOrig(const Value: Extended);
    procedure SetCodColTBOrcamento(const Value: Integer);
    procedure SetCodPublic(const Value: Integer);
    procedure SetQuantidadeTotal(const Value: Extended);
    procedure SetProdutoSubstituto(const Value: Integer);
    procedure SetCodTbGrupoOrc(const Value: String);
    procedure SetPrecoUnitarioSelec(const Value: Integer);
    procedure SetValorRateioLan(const Value: Extended);

  published
    property CODCOLIGADA: Integer read FCodColigada;
    property B_CODCOLIGADA: Boolean read BFCODCOLIGADA;
    property IDMOV: Integer read FIdMov;
    property B_IDMOV: Boolean read BFIDMOV;
    property NSEQITMMOV: Integer read FNSeqItmMov write SetNSeqItmMov;
    property B_NSEQITMMOV: Boolean read BFNSEQITMMOV;
    property NUMEROSEQUENCIAL: Integer read FNumeroSequencial write SetNumeroSequencial;
    property B_NUMEROSEQUENCIAL: Boolean read BFNUMEROSEQUENCIAL;
    property IDPRD: Integer read FIdPrd;
    property B_IDPRD: Boolean read BFIDPRD;
    property CODTIP: String read FCodTip write SetCodTip;
    property B_CODTIP: Boolean read BFCODTIP;
    property QUANTIDADE: Extended read FQuantidade write SetQuantidade;
    property B_QUANTIDADE: Boolean read BFQUANTIDADE;
    property PRECOUNITARIO: Extended read FPrecoUnitario write SetPrecoUnitario;
    property B_PRECOUNITARIO: Boolean read BFPRECOUNITARIO;
    property PRECOTABELA: Extended read FPrecoTabela write SetPrecoTabela;
    property B_PRECOTABELA: Boolean read BFPRECOTABELA;
    property PERCENTUALDESC: Extended read FPercentualDesc write SetPercentualDesc;
    property B_PERCENTUALDESC: Boolean read BFPERCENTUALDESC;
    property VALORDESC: Extended read FValorDesc write SetValorDesc;
    property B_VALORDESC: Boolean read BFVALORDESC;
    property PERCENTUALDESP: Extended read FPercentualDesp write SetPercentualDesp;
    property B_PERCENTUALDESP: Boolean read BFPERCENTUALDESP;
    property VALORDESP: Extended read FValorDesp write SetValorDesp;
    property B_VALORDESP: Boolean read BFVALORDESP;
    property DATAEMISSAO: TDateTime read FDataEmissao write SetDataEmissao;
    property B_DATAEMISSAO: Boolean read BFDATAEMISSAO;
    property CODMEN: String read FCodMen write SetCodMen;
    property B_CODMEN: Boolean read BFCODMEN;
    property NUMEROTRIBUTOS: Integer read FNumeroTributos write SetNumeroTributos;
    property B_NUMEROTRIBUTOS: Boolean read BFNUMEROTRIBUTOS;
    property CODTB1FAT: String read FCodTB1Fat write SetCodTB1Fat;
    property B_CODTB1FAT: Boolean read BFCODTB1FAT;
    property CODTB2FAT: String read FCodTB2Fat write SetCODTB2FAT;
    property B_CODTB2FAT: Boolean read BFCODTB2FAT;
    property CODTB3FAT: String read FCodTB3Fat write SetCODTB3FAT;
    property B_CODTB3FAT: Boolean read BFCODTB3FAT;
    property CODTB4FAT: String read FCodTB4Fat write SetCODTB4FAT;
    property B_CODTB4FAT: Boolean read BFCODTB4FAT;
    property CODTB5FAT: String read FCodTB5Fat write SetCODTB5FAT;
    property B_CODTB5FAT: Boolean read BFCODTB5FAT;
    property CODTB1FLX: String read FCodTB1Flx write SetCodTB1Flx;
    property B_CODTB1FLX: Boolean read BFCODTB1FLX;
    property CODTB2FLX: String read FCodTB2Flx write SetCodTB2Flx;
    property B_CODTB2FLX: Boolean read BFCODTB2FLX;
    property CODTB3FLX: String read FCodTB3Flx write SetCodTB3Flx;
    property B_CODTB3FLX: Boolean read BFCODTB3FLX;
    property CODTB4FLX: String read FCodTB4Flx write SetCodTB4Flx;
    property B_CODTB4FLX: Boolean read BFCODTB4FLX;
    property CODTB5FLX: String read FCodTB5Flx write SetCodTB5Flx;
    property B_CODTB5FLX: Boolean read BFCODTB5FLX;
    property CAMPOLIVRE: String read FCampoLivre write SetCampoLivre;
    property B_CAMPOLIVRE: Boolean read BFCAMPOLIVRE;
    property CODUND: String read FCodUnd write SetCodUnd;
    property B_CODUND: Boolean read BFCODUND;
    property QUANTIDADEARECEBER: Extended read FQuantidadeAReceber write SetQuantidadeAReceber;
    property B_QUANTIDADEARECEBER: Boolean read BFQUANTIDADEARECEBER;
    property CODNAT: String read FCodNat write SetCodNat;
    property B_CODNAT: Boolean read BFCODNAT;
    property CODCPG: String read FCodCpg write SetCodCpg;
    property B_CODCPG: Boolean read BFCODCPG;
    property DATAENTREGA: TDateTime read FDataEntrega write SetDataEntrega;
    property B_DATAENTREGA: Boolean read BFDATAENTREGA;
    property PRATELEIRA: String read FPrateleira write SetPrateleira;
    property B_PRATELEIRA: Boolean read BFPRATELEIRA;
    property IDCNT: Integer read FIdCNT write SetIdCNT;
    property B_IDCNT: Boolean read BFIDCNT;
    property NSEQITMCNT: Integer read FNSeqItmCNT write SetNSeqItmCNT;
    property B_NSEQITMCNT: Boolean read BFNSEQITMCNT;
    property DATAFATDEC: Extended read FDataFatDec write SetDataFatDec;
    property B_DATAFATDEC: Boolean read BFDATAFATDEC;
    property DATAINIFAT: TDateTime read FDataIniFat write SetDataIniFat;
    property B_DATAINIFAT: Boolean read BFDATAINIFAT;
    property DATAFIMFAT: TDateTime read FDataFimFat write SetDataFimFat;
    property B_DATAFIMFAT: Boolean read BFDATAFIMFAT;
    property FLAGEFEITOSALDO: Integer read FFlagEfeitoSaldo write SetFlagEfeitoSaldo;
    property B_FLAGEFEITOSALDO: Boolean read BFFLAGEFEITOSALDO;
    property VALORUNITARIO: Extended read FValorUnitario write SetValorUnitario;
    property B_VALORUNITARIO: Boolean read BFVALORUNITARIO;
    property VALORFINANCEIRO: Extended read FValorFinanceiro write SetValorFinanceiro;
    property B_VALORFINANCEIRO: Boolean read BFVALORFINANCEIRO;
    property IMPRIMEMOV: Integer read FImprimeMov write SetImprimeMov;
    property B_IMPRIMEMOV: Boolean read BFIMPRIMEMOV;
    property CODCCUSTO: String read FCodCCusto write SetCodCCusto;
    property B_CODCCUSTO: Boolean read BFCODCCUSTO;
    property FLAGREPASSE: Integer read FFlagRepasse write SetFlagRepasse;
    property B_FLAGREPASSE: Boolean read BFFLAGREPASSE;
    property ALIQORDENACAO: Extended read FAliqOrdenacao write SetAliqOrdenacao;
    property B_ALIQORDENACAO: Boolean read BFALIQORDENACAO;
    property QUANTIDADEORIGINAL: Extended read FQuantidadeOriginal write SetQuantidadeOriginal;
    property B_QUANTIDADEORIGINAL: Boolean read BFQUANTIDADEORIGINAL;
    property IDNAT: Integer read FIdNat write SetIdNat;
    property B_IDNAT: Boolean read BFIDNAT;
    property FLAG: Integer read FFlag write SetFlag;
    property B_FLAG: Boolean read BFFLAG;
    property CHAPA: String read FChapa write SetChapa;
    property B_CHAPA: Boolean read BFCHAPA;
    property INICIO: TDateTime read FInicio write SetInicio;
    property B_INICIO: Boolean read BFINICIO;
    property TERMINO: TDateTime read FTermino write SetTermino;
    property B_TERMINO: Boolean read BFTERMINO;
    property PREVINICIO: TDateTime read FPrevInicio write SetPrevInicio;
    property B_PREVINICIO: Boolean read BFPREVINICIO;
    property STATUS: String read FStatus write SetStatus;
    property B_STATUS: Boolean read BFSTATUS;
    property BLOCK: Integer read FBlock write SetBlock;
    property B_BLOCK: Boolean read BFBLOCK;
    property FLAGREFATURAMENTO: Integer read FFlagRefaturamento write SetFlagRefaturamento;
    property B_FLAGREFATURAMENTO: Boolean read BFFLAGREFATURAMENTO;
    property IDCNTDESTINO: Integer read FIdCNTDestino write SetIdCNTDestino;
    property B_IDCNTDESTINO: Boolean read BFIDCNTDESTINO;
    property NSEQITMCNTDEST: Integer read FNSeqItmCNTDest write SetNSeqItmCNTDest;
    property B_NSEQITMCNTDEST: Boolean read BFNSEQITMCNTDEST;
    property FATORCONVUND: Extended read FFatorConvUnd write SetFatorConvUnd;
    property B_FATORCONVUND: Boolean read BFFATORCONVUND;
    property IDPRJ: Integer read FIdPRJ write SetIdPRJ;
    property B_IDPRJ: Boolean read BFIDPRJ;
    property IDTRF: Integer read FIdTRF write SetIdTRF;
    property B_IDTRF: Boolean read BFIDTRF;
    property VALORTOTALITEM: Extended read FValorTotalItem write SetValorTotalItem;
    property B_VALORTOTALITEM: Boolean read BFVALORTOTALITEM;
    property VALORCODIGOPRD: String read FValorCodigoPrd write SetValorCodigoPrd;
    property B_VALORCODIGOPRD: Boolean read BFVALORCODIGOPRD;
    property TIPOCODIGOPRD: Integer read FTipoCodigoPrd write SetTipoCodigoPrd;
    property B_TIPOCODIGOPRD: Boolean read BFTIPOCODIGOPRD;
    property QTDUNDPEDIDO: Extended read FQtdUndPedido write SetQtdUndPedido;
    property B_QTDUNDPEDIDO: Boolean read BFQTDUNDPEDIDO;
    property TRIBUTACAOECF: String read FTributacaoECF write SetTributacaoECF;
    property B_TRIBUTACAOECF: Boolean read BFTRIBUTACAOECF;
    property CODFILIAL: Integer read FCodFilial write SetCodFilial;
    property B_CODFILIAL: Boolean read BFCODFILIAL;
    property CODDEPARTAMENTO: String read FCodDepartamento write SetCodDepartamento;
    property B_CODDEPARTAMENTO: Boolean read BFCODDEPARTAMENTO;
    property IDPRDCOMPOSTO: Integer read FIdPrdComposto write SetIdPrdComposto;
    property B_IDPRDCOMPOSTO: Boolean read BFIDPRDCOMPOSTO;
    property QUANTIDADESEPARADA: Extended read FQuantidadeSeparada write SetQuantidadeSeparada;
    property B_QUANTIDADESEPARADA: Boolean read BFQUANTIDADESEPARADA;
    property PERCENTCOMISSAO: Extended read FPercentComissao write SetPercentComissao;
    property B_PERCENTCOMISSAO: Boolean read BFPERCENTCOMISSAO;
    property INDICENCM: String read FIndiceNCM write SetIndiceNCM;
    property B_INDICENCM: Boolean read BFINDICENCM;
    property NCM: String read FNCM write SetNCM;
    property B_NCM: Boolean read BFNCM;
    property CODRPR: String read FCodRPR write SetCodRPR;
    property B_CODRPR: Boolean read BFCODRPR;
    property COMISSAOREPRES: Extended read FComissaoRepres write SetComissaoRepres;
    property B_COMISSAOREPRES: Boolean read BFCOMISSAOREPRES;
    property NSEQITMCNTMEDICAO: Integer read FNSeqItmCNTMedicao write SetNSeqItmCNTMedicao;
    property B_NSEQITMCNTMEDICAO: Boolean read BFNSEQITMCNTMEDICAO;
    property VALORESCRITURACAO: Extended read FValorEscrituracao write SetValorEscrituracao;
    property B_VALORESCRITURACAO: Boolean read BFVALORESCRITURACAO;
    property VALORFINPEDIDO: Extended read FValorFinPedido write SetValorFinPedido;
    property B_VALORFINPEDIDO: Boolean read BFVALORFINPEDIDO;
    property VALORFRETECTRC: Extended read FValorFreteCTRC write SetValorFreteCTRC;
    property B_VALORFRETECTRC: Boolean read BFVALORFRETECTRC;
    property VALOROPFRM1: Extended read FValorOPFrm1 write SetValorOPFrm1;
    property B_VALOROPFRM1: Boolean read BFVALOROPFRM1;
    property VALOROPFRM2: Extended read FValorOPFrm2 write SetValorOPFrm2;
    property B_VALOROPFRM2: Boolean read BFVALOROPFRM2;
    property IDOBJOFICINA: String read FIdObjOficina write SetIdObjOficina;
    property B_IDOBJOFICINA: Boolean read BFIDOBJOFICINA;
    property PRECOEDITADO: Integer read FPrecoEditado write SetPrecoEditado;
    property B_PRECOEDITADO: Boolean read BFPRECOEDITADO;
    property QTDEVOLUMEUNITARIO: Integer read FQtdeVolumeUnitario write SetQtdeVolumeUnitario;
    property B_QTDEVOLUMEUNITARIO: Boolean read BFQTDEVOLUMEUNITARIO;
    property IDGRD: Integer read FIdGrd write SetIdGrd;
    property B_IDGRD: Boolean read BFIDGRD;
    property CODVEN1: String read FCodVen1 write SetCodVen1;
    property B_CODVEN1: Boolean read BFCODVEN1;
    property CODLOCALBN: String read FCodLocAlbn write SetCodLocAlbn;
    property B_CODLOCALBN: Boolean read BFCODLOCALBN;
    property REGISTROEXPORTACAO: String read FRegistroExportacao write SetRegistroExportacao;
    property B_REGISTROEXPORTACAO: Boolean read BFREGISTROEXPORTACAO;
    property DATARE: TDateTime read FDataRe write SetDataRe;
    property B_DATARE: Boolean read BFDATARE;
    property PRECOTOTALEDITADO: Integer read FPrecoTotalEditado write SetPrecoTotalEditado;
    property B_PRECOTOTALEDITADO: Boolean read BFPRECOTOTALEDITADO;
    property CST: String read FCST write SetCST;
    property B_CST: Boolean read BFCST;
    property VALORDESCCONDICONALITM: Extended read FValorDescCondiconalItm write SetValorDescCondiconalItm;
    property B_VALORDESCCONDICONALITM: Boolean read BFVALORDESCCONDICONALITM;
    property VALORDESPCONDICIONALITM: Extended read FValorDespCondicionalItm write SetValorDespCondicionalItm;
    property B_VALORDESPCONDICIONALITM: Boolean read BFVALORDESPCONDICIONALITM;
    property DATAORCAMENTO: TDateTime read FDataOrcamento write SetDataOrcamento;
    property B_DATAORCAMENTO: Boolean read BFDATAORCAMENTO;
    property CODTBORCAMENTO: String read FCodTBOrcamento write SetCodTBOrcamento;
    property B_CODTBORCAMENTO: Boolean read BFCODTBORCAMENTO;
    property RATEIOFRETE: Extended read FRateioFrete write SetRateioFrete;
    property B_RATEIOFRETE: Boolean read BFRATEIOFRETE;
    property RATEIOSEGURO: Extended read FRateioSeguro write SetRateioSeguro;
    property B_RATEIOSEGURO: Boolean read BFRATEIOSEGURO;
    property RATEIODESC: Extended read FRateioDesc write SetRateioDesc;
    property B_RATEIODESC: Boolean read BFRATEIODESC;
    property RATEIODESP: Extended read FRateioDesp write SetRateioDesp;
    property B_RATEIODESP: Boolean read BFRATEIODESP;
    property RATEIOEXTRA1: Extended read FRateioExtra1 write SetRateioExtra1;
    property B_RATEIOEXTRA1: Boolean read BFRATEIOEXTRA1;
    property RATEIOEXTRA2: Extended read FRateioExtra2 write SetRateioExtra2;
    property B_RATEIOEXTRA2: Boolean read BFRATEIOEXTRA2;
    property RATEIOFRETECTRC: Extended read FRateioFreteCTRC write SetRateioFreteCTRC;
    property B_RATEIOFRETECTRC: Boolean read BFRATEIOFRETECTRC;
    property RATEIODEDMAT: Extended read FRateioDedMat write SetRateioDedMat;
    property B_RATEIODEDMAT: Boolean read BFRATEIODEDMAT;
    property RATEIODEDSUB: Extended read FRateioDedSub write SetRateioDedSub;
    property B_RATEIODEDSUB: Boolean read BFRATEIODEDSUB;
    property RATEIODEDOUT: Extended read FRateioDedOut write SetRateioDedOut;
    property B_RATEIODEDOUT: Boolean read BFRATEIODEDOUT;
    property IDCLASSIFENERGIACOMUNIC: Integer read FIdClassifEnergiaComunic write SetIdClassifEnergiaComunic;
    property B_IDCLASSIFENERGIACOMUNIC: Boolean read BFIDCLASSIFENERGIACOMUNIC;
    property VALORUNTORCAMENTO: Extended read FValorUntOrcamento write SetValorUntOrcamento;
    property B_VALORUNTORCAMENTO: Boolean read BFVALORUNTORCAMENTO;
    property VALSERVICONFE: Extended read FValServicoNFE write SetValServicoNFE;
    property B_VALSERVICONFE: Boolean read BFVALSERVICONFE;
    property CODLOC: String read FCodLoc write SetCodLoc;
    property B_CODLOC: Boolean read BFCODLOC;
    property VALORBEM: Extended read FValorBem write SetValorBem;
    property B_VALORBEM: Boolean read BFVALORBEM;
    property VALORLIQUIDO: Extended read FValorLiquido write SetValorLiquido;
    property B_VALORLIQUIDO: Boolean read BFVALORLIQUIDO;
    property CODIGOCODIF: String read FCodigoCodif write SetCodigoCodif;
    property B_CODIGOCODIF: Boolean read BFCODIGOCODIF;
    property CODMUNSERVICO: String read FCodMunServico write SetCodMunServico;
    property B_CODMUNSERVICO: Boolean read BFCODMUNSERVICO;
    property CODETDMUNSERV: String read FCodEtdMunServ write SetCodEtdMunServ;
    property B_CODETDMUNSERV: Boolean read BFCODETDMUNSERV;
    property RATEIOCCUSTODEPTO: Extended read FRateioCCustoDePto write SetRateioCCustoDePto;
    property B_RATEIOCCUSTODEPTO: Boolean read BFRATEIOCCUSTODEPTO;
    property CUSTOREPOSICAO: Extended read FCustoReposicao write SetCustoReposicao;
    property B_CUSTOREPOSICAO: Boolean read BFCUSTOREPOSICAO;
    property CUSTOREPOSICAOB: Extended read FCustoReposicaoB write SetCustoReposicaoB;
    property B_CUSTOREPOSICAOB: Boolean read BFCUSTOREPOSICAOB;
    property VALORFINTERCEIROS: Extended read FValorFinTerceiros write SetValorFinTerceiros;
    property B_VALORFINTERCEIROS: Boolean read BFVALORFINTERCEIROS;
    property VALORFINANCGERENCIAL: Extended read FValorFinancGerencial write SetValorFinancGerencial;
    property B_VALORFINANCGERENCIAL: Boolean read BFVALORFINANCGERENCIAL;
    property CODIGOSERVICO: String read FCodigoServico write SetCodigoServico;
    property B_CODIGOSERVICO: Boolean read BFCODIGOSERVICO;
    property VALORUNITGERENCIAL: Extended read FValorUnitGerencial write SetValorUnitGerencial;
    property B_VALORUNITGERENCIAL: Boolean read BFVALORUNITGERENCIAL;
    property IDINTEGRACAO: String read FIdIntegracao write SetIdIntegracao;
    property B_IDINTEGRACAO: Boolean read BFIDINTEGRACAO;
    property IDTABPRECO: Integer read FIdTabPreco write SetIdTabPreco;
    property B_IDTABPRECO: Boolean read BFIDTABPRECO;
    property VALORBRUTOITEM: Extended read FValorBrutoItem write SetValorBrutoItem;
    property B_VALORBRUTOITEM: Boolean read BFVALORBRUTOITEM;
    property VALORBRUTOITEMORIG: Extended read FValorBrutoItemOrig write SetValorBrutoItemOrig;
    property B_VALORBRUTOITEMORIG: Boolean read BFVALORBRUTOITEMORIG;
    property CODCOLTBORCAMENTO: Integer read FCodColTBOrcamento write SetCodColTBOrcamento;
    property B_CODCOLTBORCAMENTO: Boolean read BFCODCOLTBORCAMENTO;
    property CODPUBLIC: Integer read FCodPublic write SetCodPublic;
    property B_CODPUBLIC: Boolean read BFCODPUBLIC;
    property QUANTIDADETOTAL: Extended read FQuantidadeTotal write SetQuantidadeTotal;
    property B_QUANTIDADETOTAL: Boolean read BFQUANTIDADETOTAL;
    property PRODUTOSUBSTITUTO: Integer read FProdutoSubstituto write SetProdutoSubstituto;
    property B_PRODUTOSUBSTITUTO: Boolean read BFPRODUTOSUBSTITUTO;
    property CODTBGRUPOORC: String read FCodTbGrupoOrc write SetCodTbGrupoOrc;
    property B_CODTBGRUPOORC: Boolean read BFCODTBGRUPOORC;
    property PRECOUNITARIOSELEC: Integer read FPrecoUnitarioSelec write SetPrecoUnitarioSelec;
    property B_PRECOUNITARIOSELEC: Boolean read BFPRECOUNITARIOSELEC;
    property VALORRATEIOLAN: Extended read FValorRateioLan write SetValorRateioLan;
    property B_VALORRATEIOLAN: Boolean read BFVALORRATEIOLAN;
{$ENDREGION Definicoes InsereMovItensValoresCRM}
  public
    { Public declarations }
    property CalcularValoresTMOV: Boolean read _CalcularValoresTMOV;
    property AjustarSaldo: Boolean read _AjustarSaldo;
    property AumentarEstoque: Boolean read _AumentarEstoque;

    constructor Create(ACodColigada, AIdMov, ANSeqItmMov: Integer); reintroduce; overload;
    constructor Create(ACodColigada, AIdMov, AIdPrd: Integer; ACalcularValoresTMOV, AAjustarSaldo, AAumentarEstoque: Boolean); reintroduce; overload;
  end;

implementation

constructor TInsereMovItensValoresCRM.Create(ACodColigada, AIdMov, ANSeqItmMov: Integer);
begin
  BFCODCOLIGADA := true;
  FCodColigada := ACodColigada;

  BFIDMOV := true;
  FIdMov := AIdMov;

  BFNSEQITMMOV := true;
  FNSeqItmMov := ANSeqItmMov;
end;

constructor TInsereMovItensValoresCRM.Create(ACodColigada, AIdMov, AIdPrd: Integer; ACalcularValoresTMOV, AAjustarSaldo, AAumentarEstoque: Boolean);
begin
  BFCODCOLIGADA := true;
  FCodColigada := ACodColigada;

  BFIDMOV := true;
  FIdMov := AIdMov;

  BFIDPRD := true;
  FIdPrd := AIdPrd;

  _CalcularValoresTMOV := ACalcularValoresTMOV;
  _AjustarSaldo := AAjustarSaldo;
  _AumentarEstoque := AAumentarEstoque;
end;

{$REGION 'Propriedades InsereMovItensValoresCRM'}
procedure TInsereMovItensValoresCRM.SetAliqOrdenacao(
  const Value: Extended);
begin
  BFALIQORDENACAO := true;
  FAliqOrdenacao := Value;
end;

procedure TInsereMovItensValoresCRM.SetBlock(const Value: Integer);
begin
  BFBLOCK := true;
  FBlock := Value;
end;

procedure TInsereMovItensValoresCRM.SetCampoLivre(const Value: String);
begin
  BFCAMPOLIVRE := true;
  FCampoLivre := Value;
end;

procedure TInsereMovItensValoresCRM.SetChapa(const Value: String);
begin
  BFCHAPA := true;
  FChapa := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodCCusto(const Value: String);
begin
  BFCODCCUSTO := true;
  FCodCCusto := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodColTBOrcamento(
  const Value: Integer);
begin
  BFCODCOLTBORCAMENTO := true;
  FCodColTBOrcamento := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodCpg(const Value: String);
begin
  BFCODCPG := true;
  FCodCpg := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodDepartamento(
  const Value: String);
begin
  BFCODDEPARTAMENTO := true;
  FCodDepartamento := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodEtdMunServ(const Value: String);
begin
  BFCODETDMUNSERV := true;
  FCodEtdMunServ := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodFilial(const Value: Integer);
begin
  BFCODFILIAL := true;
  FCodFilial := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodigoCodif(const Value: String);
begin
  BFCODIGOCODIF := true;
  FCodigoCodif := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodigoServico(const Value: String);
begin
  BFCODIGOSERVICO := true;
  FCodigoServico := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodLoc(const Value: String);
begin
  BFCODLOC := true;
  FCodLoc := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodLocAlbn(const Value: String);
begin
  BFCODLOCALBN := true;
  FCodLocAlbn := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodMen(const Value: String);
begin
  BFCODMEN := true;
  FCodMen := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodMunServico(const Value: String);
begin
  BFCODMUNSERVICO := true;
  FCodMunServico := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodNat(const Value: String);
begin
  BFCODNAT := true;
  FCodNat := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodPublic(const Value: Integer);
begin
  BFCODPUBLIC := true;
  FCodPublic := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodRPR(const Value: String);
begin
  BFCODRPR := true;
  FCodRPR := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodTB1Fat(const Value: String);
begin
  BFCODTB1FAT := true;
  FCodTB1Fat := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodTB1Flx(const Value: String);
begin
  BFCODTB1FLX := true;
  FCodTB1Flx := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodTB2Fat(const Value: String);
begin
  BFCODTB2FAT := true;
  FCodTB2Fat := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodTB2Flx(const Value: String);
begin
  BFCODTB2FLX := true;
  FCodTB2Flx := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodTB3FAT(const Value: String);
begin
  BFCODTB3FAT := true;
  FCodTB3FAT := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodTB3Flx(const Value: String);
begin
  BFCODTB3FLX := true;
  FCodTB3Flx := Value;
end;

procedure TInsereMovItensValoresCRM.SetCODTB4FAT(const Value: String);
begin
  BFCODTB4FAT := true;
  FCODTB4FAT := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodTB4Flx(const Value: String);
begin
  BFCODTB4FLX := true;
  FCodTB4Flx := Value;
end;

procedure TInsereMovItensValoresCRM.SetCODTB5FAT(const Value: String);
begin
  BFCODTB5FAT := true;
  FCODTB5FAT := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodTB5Flx(const Value: String);
begin
  BFCODTB5FLX := true;
  FCodTB5Flx := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodTbGrupoOrc(const Value: String);
begin
  BFCODTBGRUPOORC := true;
  FCodTbGrupoOrc := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodTBOrcamento(const Value: String);
begin
  BFCODTBORCAMENTO := true;
  FCodTBOrcamento := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodTip(const Value: String);
begin
  BFCODTIP := true;
  FCodTip := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodUnd(const Value: String);
begin
  BFCODUND := true;
  FCodUnd := Value;
end;

procedure TInsereMovItensValoresCRM.SetCodVen1(const Value: String);
begin
  BFCODVEN1 := true;
  FCodVen1 := Value;
end;

procedure TInsereMovItensValoresCRM.SetComissaoRepres(
  const Value: Extended);
begin
  BFCOMISSAOREPRES := true;
  FComissaoRepres := Value;
end;

procedure TInsereMovItensValoresCRM.SetCST(const Value: String);
begin
  BFCST := true;
  FCST := Value;
end;

procedure TInsereMovItensValoresCRM.SetCustoReposicao(
  const Value: Extended);
begin
  BFCUSTOREPOSICAO := true;
  FCustoReposicao := Value;
end;

procedure TInsereMovItensValoresCRM.SetCustoReposicaoB(
  const Value: Extended);
begin
  BFCUSTOREPOSICAOB := true;
  FCustoReposicaoB := Value;
end;

procedure TInsereMovItensValoresCRM.SetDataEmissao(const Value: TDateTime);
begin
  BFDATAEMISSAO := true;
  FDataEmissao := Value;
end;

procedure TInsereMovItensValoresCRM.SetDataEntrega(const Value: TDateTime);
begin
  BFDATAENTREGA := true;
  FDataEntrega := Value;
end;

procedure TInsereMovItensValoresCRM.SetDataFatDec(const Value: Extended);
begin
  BFDATAFATDEC := true;
  FDataFatDec := Value;
end;

procedure TInsereMovItensValoresCRM.SetDataFimFat(const Value: TDateTime);
begin
  BFDATAFIMFAT := true;
  FDataFimFat := Value;
end;

procedure TInsereMovItensValoresCRM.SetDataIniFat(const Value: TDateTime);
begin
  BFDATAINIFAT := true;
  FDataIniFat := Value;
end;

procedure TInsereMovItensValoresCRM.SetDataOrcamento(
  const Value: TDateTime);
begin
  BFDATAORCAMENTO := true;
  FDataOrcamento := Value;
end;

procedure TInsereMovItensValoresCRM.SetDataRe(const Value: TDateTime);
begin
  BFDATARE := true;
  FDataRe := Value;
end;

procedure TInsereMovItensValoresCRM.SetFatorConvUnd(const Value: Extended);
begin
  BFFATORCONVUND := true;
  FFatorConvUnd := Value;
end;

procedure TInsereMovItensValoresCRM.SetFlag(const Value: Integer);
begin
  BFFLAG := true;
  FFlag := Value;
end;

procedure TInsereMovItensValoresCRM.SetFlagEfeitoSaldo(
  const Value: Integer);
begin
  BFFLAGEFEITOSALDO := true;
  FFlagEfeitoSaldo := Value;
end;

procedure TInsereMovItensValoresCRM.SetFlagRefaturamento(
  const Value: Integer);
begin
  BFFLAGREFATURAMENTO := true;
  FFlagRefaturamento := Value;
end;

procedure TInsereMovItensValoresCRM.SetFlagRepasse(const Value: Integer);
begin
  BFFLAGREPASSE := true;
  FFlagRepasse := Value;
end;

procedure TInsereMovItensValoresCRM.SetIdClassifEnergiaComunic(
  const Value: Integer);
begin
  BFIDCLASSIFENERGIACOMUNIC := true;
  FIdClassifEnergiaComunic := Value;
end;

procedure TInsereMovItensValoresCRM.SetIdCNT(const Value: Integer);
begin
  BFIDCNT := true;
  FIdCNT := Value;
end;

procedure TInsereMovItensValoresCRM.SetIdCNTDestino(const Value: Integer);
begin
  BFIDCNTDESTINO := true;
  FIdCNTDestino := Value;
end;

procedure TInsereMovItensValoresCRM.SetIdGrd(const Value: Integer);
begin
  BFIDGRD := true;
  FIdGrd := Value;
end;

procedure TInsereMovItensValoresCRM.SetIdIntegracao(const Value: String);
begin
  BFIDINTEGRACAO := true;
  FIdIntegracao := Value;
end;

procedure TInsereMovItensValoresCRM.SetIdNat(const Value: Integer);
begin
  BFIDNAT := true;
  FIdNat := Value;
end;

procedure TInsereMovItensValoresCRM.SetIdObjOficina(const Value: String);
begin
  BFIDOBJOFICINA := true;
  FIdObjOficina := Value;
end;

procedure TInsereMovItensValoresCRM.SetIdPrdComposto(const Value: Integer);
begin
  BFIDPRDCOMPOSTO := true;
  FIdPrdComposto := Value;
end;

procedure TInsereMovItensValoresCRM.SetIdPRJ(const Value: Integer);
begin
  BFIDPRJ := true;
  FIdPRJ := Value;
end;

procedure TInsereMovItensValoresCRM.SetIdTabPreco(const Value: Integer);
begin
  BFIDTABPRECO := true;
  FIdTabPreco := Value;
end;

procedure TInsereMovItensValoresCRM.SetIdTRF(const Value: Integer);
begin
  BFIDTRF := true;
  FIdTRF := Value;
end;

procedure TInsereMovItensValoresCRM.SetImprimeMov(const Value: Integer);
begin
  BFIMPRIMEMOV := true;
  FImprimeMov := Value;
end;

procedure TInsereMovItensValoresCRM.SetIndiceNCM(const Value: String);
begin
  BFINDICENCM := true;
  FIndiceNCM := Value;
end;

procedure TInsereMovItensValoresCRM.SetInicio(const Value: TDateTime);
begin
  BFINICIO := true;
  FInicio := Value;
end;

procedure TInsereMovItensValoresCRM.SetNCM(const Value: String);
begin
  BFNCM := true;
  FNCM := Value;
end;

procedure TInsereMovItensValoresCRM.SetNSeqItmCNT(const Value: Integer);
begin
  BFNSEQITMCNT := true;
  FNSeqItmCNT := Value;
end;

procedure TInsereMovItensValoresCRM.SetNSeqItmCNTDest(
  const Value: Integer);
begin
  BFNSEQITMCNTDEST := true;
  FNSeqItmCNTDest := Value;
end;

procedure TInsereMovItensValoresCRM.SetNSeqItmCNTMedicao(
  const Value: Integer);
begin
  BFNSEQITMCNTMEDICAO := true;
  FNSeqItmCNTMedicao := Value;
end;

procedure TInsereMovItensValoresCRM.SetNSeqItmMov(const Value: Integer);
begin
  BFNSEQITMMOV := true;
  FNSeqItmMov := Value;
end;

procedure TInsereMovItensValoresCRM.SetNumeroSequencial(
  const Value: Integer);
begin
  BFNUMEROSEQUENCIAL := true;
  FNumeroSequencial := Value;
end;

procedure TInsereMovItensValoresCRM.SetNumeroTributos(
  const Value: Integer);
begin
  BFNUMEROTRIBUTOS := true;
  FNumeroTributos := Value;
end;

procedure TInsereMovItensValoresCRM.SetPercentComissao(
  const Value: Extended);
begin
  BFPERCENTCOMISSAO := true;
  FPercentComissao := Value;
end;

procedure TInsereMovItensValoresCRM.SetPercentualDesc(
  const Value: Extended);
begin
  BFPERCENTUALDESC := true;
  FPercentualDesc := Value;
end;

procedure TInsereMovItensValoresCRM.SetPercentualDesp(
  const Value: Extended);
begin
  BFPERCENTUALDESP := true;
  FPercentualDesp := Value;
end;

procedure TInsereMovItensValoresCRM.SetPrateleira(const Value: String);
begin
  BFPRATELEIRA := true;
  FPrateleira := Value;
end;

procedure TInsereMovItensValoresCRM.SetPrecoEditado(const Value: Integer);
begin
  BFPRECOEDITADO := true;
  FPrecoEditado := Value;
end;

procedure TInsereMovItensValoresCRM.SetPrecoTabela(const Value: Extended);
begin
  BFPRECOTABELA := true;
  FPrecoTabela := Value;
end;

procedure TInsereMovItensValoresCRM.SetPrecoTotalEditado(
  const Value: Integer);
begin
  BFPRECOTOTALEDITADO := true;
  FPrecoTotalEditado := Value;
end;

procedure TInsereMovItensValoresCRM.SetPrecoUnitario(
  const Value: Extended);
begin
  BFPRECOUNITARIO := true;
  FPrecoUnitario := Value;
end;

procedure TInsereMovItensValoresCRM.SetPrecoUnitarioSelec(
  const Value: Integer);
begin
  BFPRECOUNITARIOSELEC := true;
  FPrecoUnitarioSelec := Value;
end;

procedure TInsereMovItensValoresCRM.SetPrevInicio(const Value: TDateTime);
begin
  BFPREVINICIO := true;
  FPrevInicio := Value;
end;

procedure TInsereMovItensValoresCRM.SetProdutoSubstituto(
  const Value: Integer);
begin
  BFPRODUTOSUBSTITUTO := true;
  FProdutoSubstituto := Value;
end;

procedure TInsereMovItensValoresCRM.SetQtdeVolumeUnitario(
  const Value: Integer);
begin
  BFQTDEVOLUMEUNITARIO := true;
  FQtdeVolumeUnitario := Value;
end;

procedure TInsereMovItensValoresCRM.SetQtdUndPedido(const Value: Extended);
begin
  BFQTDUNDPEDIDO := true;
  FQtdUndPedido := Value;
end;

procedure TInsereMovItensValoresCRM.SetQuantidade(const Value: Extended);
begin
  BFQUANTIDADE := true;
  FQuantidade := Value;
end;

procedure TInsereMovItensValoresCRM.SetQuantidadeAReceber(
  const Value: Extended);
begin
  BFQUANTIDADEARECEBER := true;
  FQuantidadeAReceber := Value;
end;

procedure TInsereMovItensValoresCRM.SetQuantidadeOriginal(
  const Value: Extended);
begin
  BFQUANTIDADEORIGINAL := true;
  FQuantidadeOriginal := Value;
end;

procedure TInsereMovItensValoresCRM.SetQuantidadeSeparada(
  const Value: Extended);
begin
  BFQUANTIDADESEPARADA := true;
  FQuantidadeSeparada := Value;
end;

procedure TInsereMovItensValoresCRM.SetQuantidadeTotal(
  const Value: Extended);
begin
  BFQUANTIDADETOTAL := true;
  FQuantidadeTotal := Value;
end;

procedure TInsereMovItensValoresCRM.SetRateioCCustoDePto(
  const Value: Extended);
begin
  BFRATEIOCCUSTODEPTO := true;
  FRateioCCustoDePto := Value;
end;

procedure TInsereMovItensValoresCRM.SetRateioDedMat(const Value: Extended);
begin
  BFRATEIODEDMAT := true;
  FRateioDedMat := Value;
end;

procedure TInsereMovItensValoresCRM.SetRateioDedOut(const Value: Extended);
begin
  BFRATEIODEDOUT := true;
  FRateioDedOut := Value;
end;

procedure TInsereMovItensValoresCRM.SetRateioDedSub(const Value: Extended);
begin
  BFRATEIODEDSUB := true;
  FRateioDedSub := Value;
end;

procedure TInsereMovItensValoresCRM.SetRateioDesc(const Value: Extended);
begin
  BFRATEIODESC := true;
  FRateioDesc := Value;
end;

procedure TInsereMovItensValoresCRM.SetRateioDesp(const Value: Extended);
begin
  BFRATEIODESP := true;
  FRateioDesp := Value;
end;

procedure TInsereMovItensValoresCRM.SetRateioExtra1(const Value: Extended);
begin
  BFRATEIOEXTRA1 := true;
  FRateioExtra1 := Value;
end;

procedure TInsereMovItensValoresCRM.SetRateioExtra2(const Value: Extended);
begin
  BFRATEIOEXTRA2 := true;
  FRateioExtra2 := Value;
end;

procedure TInsereMovItensValoresCRM.SetRateioFrete(const Value: Extended);
begin
  BFRATEIOFRETE := true;
  FRateioFrete := Value;
end;

procedure TInsereMovItensValoresCRM.SetRateioFreteCTRC(
  const Value: Extended);
begin
  BFRATEIOFRETECTRC := true;
  FRateioFreteCTRC := Value;
end;

procedure TInsereMovItensValoresCRM.SetRateioSeguro(const Value: Extended);
begin
  BFRATEIOSEGURO := true;
  FRateioSeguro := Value;
end;

procedure TInsereMovItensValoresCRM.SetRegistroExportacao(
  const Value: String);
begin
  BFREGISTROEXPORTACAO := true;
  FRegistroExportacao := Value;
end;

procedure TInsereMovItensValoresCRM.SetStatus(const Value: String);
begin
  BFSTATUS := true;
  FStatus := Value;
end;

procedure TInsereMovItensValoresCRM.SetTermino(const Value: TDateTime);
begin
  BFTERMINO := true;
  FTermino := Value;
end;

procedure TInsereMovItensValoresCRM.SetTipoCodigoPrd(const Value: Integer);
begin
  BFTIPOCODIGOPRD := true;
  FTipoCodigoPrd := Value;
end;

procedure TInsereMovItensValoresCRM.SetTributacaoECF(const Value: String);
begin
  BFTRIBUTACAOECF := true;
  FTributacaoECF := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorBem(const Value: Extended);
begin
  BFVALORBEM := true;
  FValorBem := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorBrutoItem(
  const Value: Extended);
begin
  BFVALORBRUTOITEM := true;
  FValorBrutoItem := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorBrutoItemOrig(
  const Value: Extended);
begin
  BFVALORBRUTOITEMORIG := true;
  FValorBrutoItemOrig := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorCodigoPrd(const Value: String);
begin
  BFVALORCODIGOPRD := true;
  FValorCodigoPrd := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorDesc(const Value: Extended);
begin
  BFVALORDESC := true;
  FValorDesc := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorDescCondiconalItm(
  const Value: Extended);
begin
  BFVALORDESCCONDICONALITM := true;
  FValorDescCondiconalItm := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorDesp(const Value: Extended);
begin
  BFVALORDESP := true;
  FValorDesp := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorDespCondicionalItm(
  const Value: Extended);
begin
  BFVALORDESPCONDICIONALITM := true;
  FValorDespCondicionalItm := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorEscrituracao(
  const Value: Extended);
begin
  BFVALORESCRITURACAO := true;
  FValorEscrituracao := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorFinanceiro(
  const Value: Extended);
begin
  BFVALORFINANCEIRO := true;
  FValorFinanceiro := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorFinancGerencial(
  const Value: Extended);
begin
  BFVALORFINANCGERENCIAL := true;
  FValorFinancGerencial := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorFinPedido(
  const Value: Extended);
begin
  BFVALORFINPEDIDO := true;
  FValorFinPedido := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorFinTerceiros(
  const Value: Extended);
begin
  BFVALORFINTERCEIROS := true;
  FValorFinTerceiros := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorFreteCTRC(
  const Value: Extended);
begin
  BFVALORFRETECTRC := true;
  FValorFreteCTRC := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorLiquido(const Value: Extended);
begin
  BFVALORLIQUIDO := true;
  FValorLiquido := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorOPFrm1(const Value: Extended);
begin
  BFVALOROPFRM1 := true;
  FValorOPFrm1 := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorOPFrm2(const Value: Extended);
begin
  BFVALOROPFRM2 := true;
  FValorOPFrm2 := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorRateioLan(
  const Value: Extended);
begin
  BFVALORRATEIOLAN := true;
  FValorRateioLan := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorTotalItem(
  const Value: Extended);
begin
  BFVALORTOTALITEM := true;
  FValorTotalItem := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorUnitario(
  const Value: Extended);
begin
  BFVALORUNITARIO := true;
  FValorUnitario := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorUnitGerencial(
  const Value: Extended);
begin
  BFVALORUNITGERENCIAL := true;
  FValorUnitGerencial := Value;
end;

procedure TInsereMovItensValoresCRM.SetValorUntOrcamento(
  const Value: Extended);
begin
  BFVALORUNTORCAMENTO := true;
  FValorUntOrcamento := Value;
end;

procedure TInsereMovItensValoresCRM.SetValServicoNFE(
  const Value: Extended);
begin
  BFVALSERVICONFE := true;
  FValServicoNFE := Value;
end;
{$ENDREGION Propriedades InsereMovItensValoresCRM}

end.
