unit uInsereMovValoresCRM;

interface

type
  TInsereMovValoresCRM = class(TObject)
{$REGION 'Definicoes InsereMovValoresCRM'}
  private
    { Private declarations }
    FCodColigada: Integer;
    BFCODCOLIGADA: Boolean;
    FIdMov: Integer;
    BFIDMOV: Boolean;
    FCodFilial: Integer;
    BFCODFILIAL: Boolean;
    FCodLoc: String;
    BFCODLOC: Boolean;
    FCodLocentrega: String;
    BFCODLOCENTREGA: Boolean;
    FCodLocDestino: String;
    BFCODLOCDESTINO: Boolean;
    FCodCfo: String;
    BFCODCFO: Boolean;
    FCodCfoNatureza: String;
    BFCODCFONATUREZA: Boolean;
    FNumeroMov: String;
    BFNUMEROMOV: Boolean;
    FSerie: String;
    BFSERIE: Boolean;
    FCodTmv: String;
    BFCODTMV: Boolean;
    FTipo: String;
    BFTipo: Boolean;
    FStatus: String;
    BFSTATUS: Boolean;
    FMovImpresso: Integer;
    BFMOVIMPRESSO: Boolean;
    FDocImpresso: Integer;
    BFDOCIMPRESSO: Boolean;
    FFatImpressa: Integer;
    BFFATIMPRESSA: Boolean;
    FDataEmissao: TDateTime;
    BFDATAEMISSAO: Boolean;
    FDataSaida: TDateTime;
    BFDATASAIDA: Boolean;
    FDataExtra1: TDateTime;
    BFDATAEXTRA1: Boolean;
    FDataExtra2: TDateTime;
    BFDATAEXTRA2: Boolean;
    FCodRpr: String;
    BFCODRPR: Boolean;
    FComissaoRepres: Extended;
    BFCOMISSAOREPRES: Boolean;
    FNOrdem: String;
    BFNORDEM: Boolean;
    FCodCpg: String;
    BFCODCPG: Boolean;
    FNumeroTributos: Integer;
    BFNUMEROTRIBUTOS: Boolean;
    FValorBruto: Extended;
    BFVALORBRUTO: Boolean;
    FValorLiquido: Extended;
    BFVALORLIQUIDO: Boolean;
    FValorOutros: Extended;
    BFVALOROUTROS: Boolean;
    FObservacao: String;
    BFOBSERVACAO: Boolean;
    FPercentualFrete: Extended;
    BFPERCENTUALFRETE: Boolean;
    FValorFrete: Extended;
    BFVALORFRETE: Boolean;
    FPercentualSeguro: Extended;
    BFPERCENTUALSEGURO: Boolean;
    FValorSeguro: Extended;
    BFVALORSEGURO: Boolean;
    FPercentualDesc: Extended;
    BFPERCENTUALDESC: Boolean;
    FValorDesc: Extended;
    BFVALORDESC: Boolean;
    FPercentualDesp: Extended;
    BFPERCENTUALDESP: Boolean;
    FValorDesp: Extended;
    BFVALORDESP: Boolean;
    FPercentualExtra1: Extended;
    BFPERCENTUALEXTRA1: Boolean;
    FValorExtra1: Extended;
    BFVALOREXTRA1: Boolean;
    FPercentualExtra2: Extended;
    BFPERCENTUALEXTRA2: Boolean;
    FValorExtra2: Extended;
    BFVALOREXTRA2: Boolean;
    FPercComissao: Extended;
    BFPERCCOMISSAO: Boolean;
    FCodMen: String;
    BFCODMEN: Boolean;
    FCodMen2: String;
    BFCODMEN2: Boolean;
    FViadeTransporte: String;
    BFVIADETRANSPORTE: Boolean;
    FPlaca: String;
    BFPLACA: Boolean;
    FCodEtdPlaca: String;
    BFCODETDPLACA: Boolean;
    FPesoLiquido: Extended;
    BFPESOLIQUIDO: Boolean;
    FPesoBruto:  Extended;
    BFPESOBRUTO: Boolean;
    FMarca: String;
    BFMARCA: Boolean;
    FNumero: Integer;
    BFNUMERO: Boolean;
    FQuantidade: Integer;
    BFQUANTIDADE: Boolean;
    FEspecie: String;
    BFESPECIE: Boolean;
    FCodTb1Fat: String;
    BFCODTB1FAT: Boolean;
    FCodTb2Fat: String;
    BFCODTB2FAT: Boolean;
    FCodTb3Fat: String;
    BFCODTB3FAT: Boolean;
    FCodTb4Fat: String;
    BFCODTB4FAT: Boolean;
    FCodTb5Fat: String;
    BFCODTB5FAT: Boolean;
    FCodTb1Flx: String;
    BFCODTB1FLX: Boolean;
    FCodTb2Flx: String;
    BFCODTB2FLX: Boolean;
    FCodTb3Flx: String;
    BFCODTB3FLX: Boolean;
    FCodTb4Flx: String;
    BFCODTB4FLX: Boolean;
    FCodTb5Flx: String;
    BFCODTB5FLX: Boolean;
    FIdMovRelac: Integer;
    BFIDMOVRELAC: Boolean;
    FIdMovLctFluxus: Integer;
    BFIDMOVLCTFLUXUS: Boolean;
    FIdMovPedDesdobrado: Integer;
    BFIDMOVPEDDESDOBRADO: Boolean;
    FCodMoeValorLiquido: String;
    BFCODMOEVALORLIQUIDO: Boolean;
    FDataBaseMov: TDateTime;
    BFDATABASEMOV: Boolean;
    FDataMovimento: TDateTime;
    BFDATAMOVIMENTO: Boolean;
    FNumeroLctGerado: Integer;
    BFNUMEROLCTGERADO: Boolean;
    FGerouFatura: Integer;
    BFGEROUFATURA: Boolean;
    FNumeroLctAberto: Integer;
    BFNUMEROLCTABERTO: Boolean;
    FFlagExportacao: Integer;
    BFFLAGEXPORTACAO: Boolean;
    FEmiteBoleta: String;
    BFEMITEBOLETA: Boolean;
    FCodMenDesconto: String;
    BFCODMENDESCONTO: Boolean;
    FCodMenDespesa: String;
    BFCODMENDESPESA: Boolean;
    FCodMenFrete: String;
    BFCODMENFRETE: Boolean;
    FFreteCifouFob: Integer;
    BFFRETECIFOUFOB: Boolean;
    FUsaDespFinanc: Integer;
    BFUSADESPFINANC: Boolean;
    FFlagExporFisc: Integer;
    BFFLAGEXPORFISC: Boolean;
    FFlagExporFazenda: Integer;
    BFFLAGEXPORFAZENDA: Boolean;
    FValorAdiantamento: Extended;
    BFVALORADIANTAMENTO: Boolean;
    FCodTra: String;
    BFCODTRA: Boolean;
    FCodTra2: String;
    BFCODTRA2: Boolean;
    FStatusLiberacao: Integer;
    BFSTATUSLIBERACAO: Boolean;
    FCodCfoAux: String;
    BFCODCFOAUX: Boolean;
    FIdLot: Integer;
    BFIDLOT: Boolean;
    FItensAgrupados: Integer;
    BFITENSAGRUPADOS: Boolean;
    FFlagImpressaoFat: String;
    BFFLAGIMPRESSAOFAT: Boolean;
    FDataCancelamentoMov: TDateTime;
    BFDATACANCELAMENTOMOV: Boolean;
    FValorRecebido: Extended;
    BFVALORRECEBIDO: Boolean;
    FSegundoNumero: String;
    BFSEGUNDONUMERO: Boolean;
    FCodcCusto: String;
    BFCODCCUSTO: Boolean;
    FCodCxa: String;
    BFCODCXA: Boolean;
    FCodVen1: String;
    BFCODVEN1: Boolean;
    FCodVen2: String;
    BFCODVEN2: Boolean;
    FCodVen3: String;
    BFCODVEN3: Boolean;
    FCodVen4: String;
    BFCODVEN4: Boolean;
    FPercComissaoVen2: Extended;
    BFPERCCOMISSAOVEN2: Boolean;
    FCodColCfo: Integer;
    BFCODCOLCFO: Boolean;
    FCodColCfoNatureza: Integer;
    BFCODCOLCFONATUREZA: Boolean;
    FCodUsuario: String;
    BFCODUSUARIO: Boolean;
    FCodFilialEntrega: Integer;
    BFCODFILIALENTREGA: Boolean;
    FCodFilialDestino: Integer;
    BFCODFILIALDESTINO: Boolean;
    FFlagAgrupadoFluxus: Integer;
    BFFLAGAGRUPADOFLUXUS: Boolean;
    FCodColCxa: Integer;
    BFCODCOLCXA: Boolean;
    FGeradoPorLote: Integer;
    BFGERADOPORLOTE: Boolean;
    FCodDepartamento: String;
    BFCODDEPARTAMENTO: Boolean;
    FCodcCustoDestino: String;
    BFCODCCUSTODESTINO: Boolean;
    FCodEvento: Integer;
    BFCODEVENTO: Boolean;
    FStatusExportCont: Integer;
    BFSTATUSEXPORTCONT: Boolean;
    FCodLote: Integer;
    BFCODLOTE: Boolean;
    FStatusCheque: Integer;
    BFSTATUSCHEQUE: Boolean;
    FDataEntrega: TDateTime;
    BFDATAENTREGA: Boolean;
    FDataProgramacao: TDateTime;
    BFDATAPROGRAMACAO: Boolean;
    FIdNat: Integer;
    BFIDNAT: Boolean;
    FIdNat2: Integer;
    BFIDNAT2: Boolean;
    FCampoLivre1: String;
    BFCAMPOLIVRE1: Boolean;
    FCampoLivre2: String;
    BFCAMPOLIVRE2: Boolean;
    FCampoLivre3: String;
    BFCAMPOLIVRE3: Boolean;
    FGerouContaTrabalho: Integer;
    BFGEROUCONTATRABALHO: Boolean;
    FGeradoPorContaTrabalho: Integer;
    BFGERADOPORCONTATRABALHO: Boolean;
    FHorUltimaAlteracao: TDateTime;
    BFHORULTIMAALTERACAO: Boolean;
    FCodLaf: String;
    BFCODLAF: Boolean;
    FDataFechamento: TDateTime;
    BFDATAFECHAMENTO: Boolean;
    FNSeqDataFechamento: Integer;
    BFNSEQDATAFECHAMENTO: Boolean;
    FNumeroRecibo: String;
    BFNUMERORECIBO: Boolean;
    FIdLoteProcesso: Integer;
    BFIDLOTEPROCESSO: Boolean;
    FIdObjOf: String;
    BFIDOBJOF: Boolean;
    FCodAgendamento: Integer;
    BFCODAGENDAMENTO: Boolean;
    FChapaResp: String;
    BFCHAPARESP: Boolean;
    FIdLoteProcessoRefat: Integer;
    BFIDLOTEPROCESSOREFAT: Boolean;
    FIndusoObj: Extended;
    BFINDUSOOBJ: Boolean;
    FSubSerie: String;
    BFSUBSERIE: Boolean;
    FStsCompras: String;
    BFSTSCOMPRAS: Boolean;
    FCodLocExp: String;
    BFCODLOCEXP: Boolean;
    FIdClassMov: Integer;
    BFIDCLASSMOV: Boolean;
    FCodEntrega: String;
    BFCODENTREGA: Boolean;
    FCodFaixaEntrega: String;
    BFCODFAIXAENTREGA: Boolean;
    FDthEntrega: TDateTime;
    BFDTHENTREGA: Boolean;
    FContabilizadoPorTotal: Integer;
    BFCONTABILIZADOPORTOTAL: Boolean;
    FCodLafe: String;
    BFCODLAFE: Boolean;
    FIdPrj: Integer;
    BFIDPRJ: Boolean;
    FNumeroCupom: Integer;
    BFNUMEROCUPOM: Boolean;
    FNumeroCaixa: Integer;
    BFNUMEROCAIXA: Boolean;
    FFlagEfeitoSaldo: Integer;
    BFFLAGEFEITOSALDO: Boolean;
    FIntegradoBonum: Integer;
    BFINTEGRADOBONUM: Boolean;
    FCodMoeLancamento: String;
    BFCODMOELANCAMENTO: Boolean;
    FNaoNumerado: String;
    BFNAONUMERADO: Boolean;
    FFlagProcessado: Integer;
    BFFLAGPROCESSADO: Boolean;
    FAbatimentoIcms: Extended;
    BFABATIMENTOICMS: Boolean;
    FTipoConsumo: Integer;
    BFTIPOCONSUMO: Boolean;
    FHorarioEmissao: TDateTime;
    BFHORARIOEMISSAO: Boolean;
    FDataRetorno: TDateTime;
    BFDATARETORNO: Boolean;
    FUsuarioCriacao: String;
    BFUSUARIOCRIACAO: Boolean;
    FDataCriacao: TDateTime;
    BFDATACRIACAO: Boolean;
    FIdContatoEntrega: Integer;
    BFIDCONTATOENTREGA: Boolean;
    FIdContatoCobranca: Integer;
    BFIDCONTATOCOBRANCA: Boolean;
    FStatusSeparacao: String;
    BFSTATUSSEPARACAO: Boolean;
    FStsEmail: Integer;
    BFSTSEMAIL: Boolean;
    FValorFreteCtrc: Extended;
    BFVALORFRETECTRC: Boolean;
    FPontoVenda: String;
    BFPONTOVENDA: Boolean;
    FPrazoEntrega: Integer;
    BFPRAZOENTREGA: Boolean;
    FValorBrutoInterno: Extended;
    BFVALORBRUTOINTERNO: Boolean;
    FIdaIdf: Integer;
    BFIDAIDF: Boolean;
    FIdSaldoEstoque: Integer;
    BFIDSALDOESTOQUE: Boolean;
    FVinculadoEstoqueFl: Integer;
    BFVINCULADOESTOQUEFL: Boolean;
    FIdReducaoz: Integer;
    BFIDREDUCAOZ: Boolean;
    FHoraSaida: TDateTime;
    BFHORASAIDA: Boolean;
    FCodMunServico: String;
    BFCODMUNSERVICO: Boolean;
    FCodEtdMunServ: String;
    BFCODETDMUNSERV: Boolean;
    FApropriado: Integer;
    BFAPROPRIADO: Boolean;
    FCodigoServico: String;
    BFCODIGOSERVICO: Boolean;
    FDataDeducao: TDateTime;
    BFDATADEDUCAO: Boolean;
    FCodDiario: String;
    BFCODDIARIO: Boolean;
    FSeqDiario: String;
    BFSEQDIARIO: Boolean;
    FSeqDiarioEstorno: String;
    BFSEQDIARIOESTORNO: Boolean;
    FInsSemOutraEmpresa: Extended;
    BFINSSEMOUTRAEMPRESA: Boolean;
    FIdMovCtrc: Integer;
    BFIDMOVCTRC: Boolean;
    FDataProgramacaoAnt: TDateTime;
    BFDATAPROGRAMACAOANT: Boolean;
    FCodTdo: String;
    BFCODTDO: Boolean;
    FValorDescCondicional: Extended;
    BFVALORDESCCONDICIONAL: Boolean;
    FValorDespCondicional: Extended;
    BFVALORDESPCONDICIONAL: Boolean;
    FCodigoIrrf: String;
    BFCODIGOIRRF: Boolean;
    FDeducaoIrrf: Extended;
    BFDEDUCAOIRRF: Boolean;
    FPercentBaseInss: Extended;
    BFPERCENTBASEINSS: Boolean;
    FPercBaseInssEmpregado: Extended;
    BFPERCBASEINSSEMPREGADO: Boolean;
    FContOrcamentoAntigo: Integer;
    BFCONTORCAMENTOANTIGO: Boolean;
    FCodDeptoDestino: String;
    BFCODDEPTODESTINO: Boolean;
    FDataContabilizacao: TDateTime;
    BFDATACONTABILIZACAO: Boolean;
    FCodViaTransporte: String;
    BFCODVIATRANSPORTE: Boolean;
    FValorServico: Extended;
    BFVALORSERVICO: Boolean;
    FSequencialEstoque: Integer;
    BFSEQUENCIALESTOQUE: Boolean;
    FDistancia: Integer;
    BFDISTANCIA: Boolean;
    FUnCalculo: String;
    BFUNCALCULO: Boolean;
    FFormaCalculo: String;
    BFFORMACALCULO: Boolean;
    FIntegradoAutomacao: Integer;
    BFINTEGRADOAUTOMACAO: Boolean;
    FIntegraAplicacao: String;
    BFINTEGRAAPLICACAO: Boolean;
    FClasseConsumo: String;
    BFCLASSECONSUMO: Boolean;
    FTipoAssinante: String;
    BFTIPOASSINANTE: Boolean;
    FFase: String;
    BFFASE: Boolean;
    FTipoUtilizacao: String;
    BFTIPOUTILIZACAO: Boolean;
    FGrupoTensao: String;
    BFGRUPOTENSAO: Boolean;
    FDataLancamento: TDateTime;
    BFDATALANCAMENTO: Boolean;
    FExtenporaneo: Integer;
    BFEXTENPORANEO: Boolean;
    FReciboNfeStatus: String;
    BFRECIBONFESTATUS: Boolean;
    FReciboNfeTipo: Integer;
    BFRECIBONFETIPO: Boolean;
    FReciboNfeNumero: String;
    BFRECIBONFENUMERO: Boolean;
    FReciboNfeSituacao: Integer;
    BFRECIBONFESITUACAO: Boolean;
    FIdMovCfo: Integer;
    BFIDMOVCFO: Boolean;
    FOcAutonomo: Integer;
    BFOCAUTONOMO: Boolean;
    FValorMercadorias: Extended;
    BFVALORMERCADORIAS: Boolean;
    FNaturezaVolumes: String;
    BFNATUREZAVOLUMES: Boolean;
    FVolumes: String;
    BFVOLUMES: Boolean;
    FCro: Integer;
    BFCRO: Boolean;
    FUsaRateioValorFin: Integer;
    BFUSARATEIOVALORFIN: Boolean;
    FReciboNfeSerie: String;
    BFRECIBONFESERIE: Boolean;
    FCodColCfoOrigem: Integer;
    BFCODCOLCFOORIGEM: Boolean;
    FCodCfoOrigem: String;
    BFCODCFOORIGEM: Boolean;
    FValorCtrCaratear: Extended;
    BFVALORCTRCARATEAR: Boolean;
    FCodColCfoAux: Integer;
    BFCODCOLCFOAUX: Boolean;
    FVrBaseInssOutraEmpresa: Extended;
    BFVRBASEINSSOUTRAEMPRESA: Boolean;
    FIdCeiCfo: Integer;
    BFIDCEICFO: Boolean;
    FChaveAcessoNfe: String;
    BFCHAVEACESSONFE: Boolean;
    FVlrSecCat: Extended;
    BFVLRSECCAT: Boolean;
    FVlrDespacho: Extended;
    BFVLRDESPACHO: Boolean;
    FVlrPedagio: Extended;
    BFVLRPEDAGIO: Boolean;
    FVlrFreteOutros: Extended;
    BFVLRFRETEOUTROS: Boolean;
    FAbatimentoNaoTrib: Extended;
    BFABATIMENTONAOTRIB: Boolean;
    FRateioCCustoDepto: Extended;
    BFRATEIOCCUSTODEPTO: Boolean;
    FValorRateioLan: Extended;
    BFVALORRATEIOLAN: Boolean;
    FCodColCfoTransFat: Integer;
    BFCODCOLCFOTRANSFAT: Boolean;
    FCodCfoTransFat: String;
    BFCODCFOTRANSFAT: Boolean;
    FCodUsuarioAprovaDesc: String;
    BFCODUSUARIOAPROVADESC: Boolean;
    FIdIntegracao: String;
    BFIDINTEGRACAO: Boolean;
    FStatusAnterior: String;
    BFSTATUSANTERIOR: Boolean;
    FValorBrutoOrig: Extended;
    BFVALORBRUTOORIG: Boolean;
    FValorLiquidoOrig: Extended;
    BFVALORLIQUIDOORIG: Boolean;
    FValorOutrosOrig: Extended;
    BFVALOROUTROSORIG: Boolean;
    FValorRateioLanOrig: Extended;
    BFVALORRATEIOLANORIG: Boolean;
    FDataProcessamento: TDateTime;
    BFDATAPROCESSAMENTO: Boolean;
    FSetarNumeroMov: Boolean;
    procedure SetIdMov(const Value: Integer);
    procedure SetCodFilial(const Value: Integer);
    procedure SetCodLoc(const Value: String);
    procedure SetCodLocentrega(const Value: String);
    procedure SetCodLocDestino(const Value: String);
    procedure SetCodCfo(const Value: String);
    procedure SetCodCfoNatureza(const Value: String);
    procedure SetNumeroMov(const Value: String);
    procedure SetSerie(const Value: String);
    procedure SetCodTmv(const Value: String);
    procedure SetTipo(const Value: String);
    procedure SetStatus(const Value: String);
    procedure SetMovImpresso(const Value: Integer);
    procedure SetDocImpresso(const Value: Integer);
    procedure SetFatImpressa(const Value: Integer);
    procedure SetDataEmissao(const Value: TDateTime);
    procedure SetDataSaida(const Value: TDateTime);
    procedure SetDataExtra1(const Value: TDateTime);
    procedure SetDataExtra2(const Value: TDateTime);
    procedure SetCodRpr(const Value: String);
    procedure SetComissaoRepres(const Value: Extended);
    procedure SetNOrdem(const Value: String);
    procedure SetCodCpg(const Value: String);
    procedure SetNumeroTributos(const Value: Integer);
    procedure SetValorBruto(const Value: Extended);
    procedure SetValorLiquido(const Value: Extended);
    procedure SetValorOutros(const Value: Extended);
    procedure SetObservacao(const Value: String);
    procedure SetPercentualFrete(const Value: Extended);
    procedure SetValorFrete(const Value: Extended);
    procedure SetPercentualSeguro(const Value: Extended);
    procedure SetValorSeguro(const Value: Extended);
    procedure SetPercentualDesc(const Value: Extended);
    procedure SetValorDesc(const Value: Extended);
    procedure SetPercentualDesp(const Value: Extended);
    procedure SetValorDesp(const Value: Extended);
    procedure SetPercentualExtra1(const Value: Extended);
    procedure SetValorExtra1(const Value: Extended);
    procedure SetPercentualExtra2(const Value: Extended);
    procedure SetValorExtra2(const Value: Extended);
    procedure SetPercComissao(const Value: Extended);
    procedure SetCodMen(const Value: String);
    procedure SetCodMen2(const Value: String);
    procedure SetViadeTransporte(const Value: String);
    procedure SetPlaca(const Value: String);
    procedure SetCodEtdPlaca(const Value: String);
    procedure SetPesoLiquido(const Value: Extended);
    procedure SetPesoBruto(const Value: Extended);
    procedure SetMarca(const Value: String);
    procedure SetNumero(const Value: Integer);
    procedure SetQuantidade(const Value: Integer);
    procedure SetEspecie(const Value: String);
    procedure SetCodTb1Fat(const Value: String);
    procedure SetCodTb2Fat(const Value: String);
    procedure SetCodTb3Fat(const Value: String);
    procedure SetCodTb4Fat(const Value: String);
    procedure SetCodTb5Fat(const Value: String);
    procedure SetCodTb1Flx(const Value: String);
    procedure SetCodTb2Flx(const Value: String);
    procedure SetCodTb3Flx(const Value: String);
    procedure SetCodTb4Flx(const Value: String);
    procedure SetCodTb5Flx(const Value: String);
    procedure SetIdMovRelac(const Value: Integer);
    procedure SetIdMovLctFluxus(const Value: Integer);
    procedure SetIdMovPedDesdobrado(const Value: Integer);
    procedure SetCodMoeValorLiquido(const Value: String);
    procedure SetDataBaseMov(const Value: TDateTime);
    procedure SetDataMovimento(const Value: TDateTime);
    procedure SetNumeroLctGerado(const Value: Integer);
    procedure SetGerouFatura(const Value: Integer);
    procedure SetNumeroLctAberto(const Value: Integer);
    procedure SetFlagExportacao(const Value: Integer);
    procedure SetEmiteBoleta(const Value: String);
    procedure SetCodMenDesconto(const Value: String);
    procedure SetCodMenDespesa(const Value: String);
    procedure SetCodMenFrete(const Value: String);
    procedure SetFreteCifouFob(const Value: Integer);
    procedure SetUsaDespFinanc(const Value: Integer);
    procedure SetFlagExporFisc(const Value: Integer);
    procedure SetFlagExporFazenda(const Value: Integer);
    procedure SetValorAdiantamento(const Value: Extended);
    procedure SetCodTra(const Value: String);
    procedure SetCodTra2(const Value: String);
    procedure SetStatusLiberacao(const Value: Integer);
    procedure SetCodCfoAux(const Value: String);
    procedure SetIdLot(const Value: Integer);
    procedure SetItensAgrupados(const Value: Integer);
    procedure SetFlagImpressaoFat(const Value: String);
    procedure SetDataCancelamentoMov(const Value: TDateTime);
    procedure SetValorRecebido(const Value: Extended);
    procedure SetSegundoNumero(const Value: String);
    procedure SetCodcCusto(const Value: String);
    procedure SetCodCxa(const Value: String);
    procedure SetCodVen1(const Value: String);
    procedure SetCodVen2(const Value: String);
    procedure SetCodVen3(const Value: String);
    procedure SetCodVen4(const Value: String);
    procedure SetPercComissaoVen2(const Value: Extended);
    procedure SetCodColCfo(const Value: Integer);
    procedure SetCodColCfoNatureza(const Value: Integer);
    procedure SetCodUsuario(const Value: String);
    procedure SetCodFilialEntrega(const Value: Integer);
    procedure SetCodFilialDestino(const Value: Integer);
    procedure SetFlagAgrupadoFluxus(const Value: Integer);
    procedure SetCodColCxa(const Value: Integer);
    procedure SetGeradoPorLote(const Value: Integer);
    procedure SetCodDepartamento(const Value: String);
    procedure SetCodcCustoDestino(const Value: String);
    procedure SetCodEvento(const Value: Integer);
    procedure SetStatusExportCont(const Value: Integer);
    procedure SetCodLote(const Value: Integer);
    procedure SetStatusCheque(const Value: Integer);
    procedure SetDataEntrega(const Value: TDateTime);
    procedure SetDataProgramacao(const Value: TDateTime);
    procedure SetIdNat(const Value: Integer);
    procedure SetIdNat2(const Value: Integer);
    procedure SetCampoLivre1(const Value: String);
    procedure SetCampoLivre2(const Value: String);
    procedure SetCampoLivre3(const Value: String);
    procedure SetGerouContaTrabalho(const Value: Integer);
    procedure SetGeradoPorContaTrabalho(const Value: Integer);
    procedure SetHorUltimaAlteracao(const Value: TDateTime);
    procedure SetCodLaf(const Value: String);
    procedure SetDataFechamento(const Value: TDateTime);
    procedure SetNSeqDataFechamento(const Value: Integer);
    procedure SetNumeroRecibo(const Value: String);
    procedure SetIdLoteProcesso(const Value: Integer);
    procedure SetIdObjOf(const Value: String);
    procedure SetCodAgendamento(const Value: Integer);
    procedure SetChapaResp(const Value: String);
    procedure SetIdLoteProcessoRefat(const Value: Integer);
    procedure SetIndusoObj(const Value: Extended);
    procedure SetSubSerie(const Value: String);
    procedure SetStsCompras(const Value: String);
    procedure SetCodLocExp(const Value: String);
    procedure SetIdClassMov(const Value: Integer);
    procedure SetCodEntrega(const Value: String);
    procedure SetCodFaixaEntrega(const Value: String);
    procedure SetDthEntrega(const Value: TDateTime);
    procedure SetContabilizadoPorTotal(const Value: Integer);
    procedure SetCodLafe(const Value: String);
    procedure SetIdPrj(const Value: Integer);
    procedure SetNumeroCupom(const Value: Integer);
    procedure SetNumeroCaixa(const Value: Integer);
    procedure SetFlagEfeitoSaldo(const Value: Integer);
    procedure SetIntegradoBonum(const Value: Integer);
    procedure SetCodMoeLancamento(const Value: String);
    procedure SetNaoNumerado(const Value: String);
    procedure SetFlagProcessado(const Value: Integer);
    procedure SetAbatimentoIcms(const Value: Extended);
    procedure SetTipoConsumo(const Value: Integer);
    procedure SetHorarioEmissao(const Value: TDateTime);
    procedure SetDataRetorno(const Value: TDateTime);
    procedure SetUsuarioCriacao(const Value: String);
    procedure SetDataCriacao(const Value: TDateTime);
    procedure SetIdContatoEntrega(const Value: Integer);
    procedure SetIdContatoCobranca(const Value: Integer);
    procedure SetStatusSeparacao(const Value: String);
    procedure SetStsEmail(const Value: Integer);
    procedure SetValorFreteCtrc(const Value: Extended);
    procedure SetPontoVenda(const Value: String);
    procedure SetPrazoEntrega(const Value: Integer);
    procedure SetValorBrutoInterno(const Value: Extended);
    procedure SetIdaIdf(const Value: Integer);
    procedure SetIdSaldoEstoque(const Value: Integer);
    procedure SetVinculadoEstoqueFl(const Value: Integer);
    procedure SetIdReducaoz(const Value: Integer);
    procedure SetHoraSaida(const Value: TDateTime);
    procedure SetCodMunServico(const Value: String);
    procedure SetCodEtdMunServ(const Value: String);
    procedure SetApropriado(const Value: Integer);
    procedure SetCodigoServico(const Value: String);
    procedure SetDataDeducao(const Value: TDateTime);
    procedure SetCodDiario(const Value: String);
    procedure SetSeqDiario(const Value: String);
    procedure SetSeqDiarioEstorno(const Value: String);
    procedure SetInsSemOutraEmpresa(const Value: Extended);
    procedure SetIdMovCtrc(const Value: Integer);
    procedure SetDataProgramacaoAnt(const Value: TDateTime);
    procedure SetCodTdo(const Value: String);
    procedure SetValorDescCondicional(const Value: Extended);
    procedure SetValorDespCondicional(const Value: Extended);
    procedure SetCodigoIrrf(const Value: String);
    procedure SetDeducaoIrrf(const Value: Extended);
    procedure SetPercentBaseInss(const Value: Extended);
    procedure SetPercBaseInssEmpregado(const Value: Extended);
    procedure SetContOrcamentoAntigo(const Value: Integer);
    procedure SetCodDeptoDestino(const Value: String);
    procedure SetDataContabilizacao(const Value: TDateTime);
    procedure SetCodViaTransporte(const Value: String);
    procedure SetValorServico(const Value: Extended);
    procedure SetSequencialEstoque(const Value: Integer);
    procedure SetDistancia(const Value: Integer);
    procedure SetUnCalculo(const Value: String);
    procedure SetFormaCalculo(const Value: String);
    procedure SetIntegradoAutomacao(const Value: Integer);
    procedure SetIntegraAplicacao(const Value: String);
    procedure SetClasseConsumo(const Value: String);
    procedure SetTipoAssinante(const Value: String);
    procedure SetFase(const Value: String);
    procedure SetTipoUtilizacao(const Value: String);
    procedure SetGrupoTensao(const Value: String);
    procedure SetDataLancamento(const Value: TDateTime);
    procedure SetExtenporaneo(const Value: Integer);
    procedure SetReciboNfeStatus(const Value: String);
    procedure SetReciboNfeTipo(const Value: Integer);
    procedure SetReciboNfeNumero(const Value: String);
    procedure SetReciboNfeSituacao(const Value: Integer);
    procedure SetIdMovCfo(const Value: Integer);
    procedure SetOcAutonomo(const Value: Integer);
    procedure SetValorMercadorias(const Value: Extended);
    procedure SetNaturezaVolumes(const Value: String);
    procedure SetVolumes(const Value: String);
    procedure SetCro(const Value: Integer);
    procedure SetUsaRateioValorFin(const Value: Integer);
    procedure SetReciboNfeSerie(const Value: String);
    procedure SetCodColCfoOrigem(const Value: Integer);
    procedure SetCodCfoOrigem(const Value: String);
    procedure SetValorCtrCaratear(const Value: Extended);
    procedure SetCodColCfoAux(const Value: Integer);
    procedure SetVrBaseInssOutraEmpresa(const Value: Extended);
    procedure SetIdCeiCfo(const Value: Integer);
    procedure SetChaveAcessoNfe(const Value: String);
    procedure SetVlrSecCat(const Value: Extended);
    procedure SetVlrDespacho(const Value: Extended);
    procedure SetVlrPedagio(const Value: Extended);
    procedure SetVlrFreteOutros(const Value: Extended);
    procedure SetAbatimentoNaoTrib(const Value: Extended);
    procedure SetRateioCCustoDepto(const Value: Extended);
    procedure SetValorRateioLan(const Value: Extended);
    procedure SetCodColCfoTransFat(const Value: Integer);
    procedure SetCodCfoTransFat(const Value: String);
    procedure SetCodUsuarioAprovaDesc(const Value: String);
    procedure SetIdIntegracao(const Value: String);
    procedure SetStatusAnterior(const Value: String);
    procedure SetValorBrutoOrig(const Value: Extended);
    procedure SetValorLiquidoOrig(const Value: Extended);
    procedure SetValorOutrosOrig(const Value: Extended);
    procedure SetValorRateioLanOrig(const Value: Extended);
    procedure SetDataProcessamento(const Value: TDateTime);
    procedure SetSetarNumeroMov(const Value: Boolean);
  published
    { Published declarations }
    property CODCOLIGADA: Integer read FCodColigada;
    property B_CODCOLIGADA: Boolean read BFCODCOLIGADA;
    property IDMOV: Integer read FIdMov write SetIdMov;
    property B_IDMOV: Boolean read BFIDMOV;
    property CODFILIAL: Integer read FCodFilial write SetCodFilial;
    property B_CODFILIAL: Boolean read BFCODFILIAL;
    property CODLOC: String read FCodLoc write SetCodLoc;
    property B_CODLOC: Boolean read BFCODLOC;
    property CODLOCENTREGA: String read FCodLocentrega write SetCodLocentrega;
    property B_CODLOCENTREGA: Boolean read BFCODLOCENTREGA;
    property CODLOCDESTINO: String read FCodLocDestino write SetCodLocDestino;
    property B_CODLOCDESTINO: Boolean read BFCODLOCDESTINO;
    property CODCFO: String read FCodCfo write SetCodCfo;
    property B_CODCFO:Boolean read BFCODCFO;
    property CODCFONATUREZA: String read FCodCfoNatureza write SetCodCfoNatureza;
    property B_CODCFONATUREZA: Boolean read BFCODCFONATUREZA;
    property NUMEROMOV: String read FNumeroMov write SetNumeroMov;
    property B_NUMEROMOV: Boolean read BFNUMEROMOV;
    property SERIE:String read FSerie write SetSerie;
    property B_SERIE: Boolean read BFSERIE;
    property CODTMV: String read FCodTmv write SetCodTmv;
    property B_CODTMV: Boolean read BFCODTMV;
    property TIPO: String read FTipo write SetTipo;
    property B_TIPO: Boolean read BFTIPO;
    property STATUS: String read FStatus write SetStatus;
    property B_STATUS: Boolean read BFSTATUS;
    property MOVIMPRESSO: Integer read FMovImpresso write SetMovImpresso;
    property B_MOVIMPRESSO: Boolean read BFMOVIMPRESSO;
    property DOCIMPRESSO: Integer read FDocImpresso write SetDocImpresso;
    property B_DOCIMPRESSO: Boolean read BFDOCIMPRESSO;
    property FATIMPRESSA: Integer read FFatImpressa write SetFatImpressa;
    property B_FATIMPRESSA: Boolean read BFFATIMPRESSA;
    property DATAEMISSAO: TDateTime read FDataEmissao write SetDataEmissao;
    property B_DATAEMISSAO: Boolean read BFDATAEMISSAO;
    property DATASAIDA: TDateTime read FDataSaida write SetDataSaida;
    property B_DATASAIDA: Boolean read BFDATASAIDA;
    property DATAEXTRA1: TDateTime read FDataExtra1 write SetDataExtra1;
    property B_DATAEXTRA1: Boolean read BFDATAEXTRA1;
    property DATAEXTRA2: TDateTime read FDataExtra2 write SetDataExtra2;
    property B_DATAEXTRA2: Boolean read BFDATAEXTRA2;
    property CODRPR: String read FCodRpr write SetCodRpr;
    property B_CODRPR: Boolean read BFCODRPR;
    property COMISSAOREPRES: Extended read FComissaoRepres write SetComissaoRepres;
    property B_COMISSAOREPRES: Boolean read BFCOMISSAOREPRES;
    property NORDEM: String read FNOrdem write SetNOrdem;
    property B_NORDEM: Boolean read BFNORDEM;
    property CODCPG: String read FCodCpg write SetCodCpg;
    property B_CODCPG: Boolean read BFCODCPG;
    property NUMEROTRIBUTOS: Integer read FNumeroTributos write SetNumeroTributos;
    property B_NUMEROTRIBUTOS:Boolean read BFNUMEROTRIBUTOS;
    property VALORBRUTO: Extended read FValorBruto write SetValorBruto;
    property B_VALORBRUTO: Boolean read BFVALORBRUTO;
    property VALORLIQUIDO: Extended read FValorLiquido write SetValorLiquido;
    property B_VALORLIQUIDO: Boolean read BFVALORLIQUIDO;
    property VALOROUTROS: Extended read FValorOutros write SetValorOutros;
    property B_VALOROUTROS:Boolean read BFVALOROUTROS;
    property OBSERVACAO: String read FObservacao write SetObservacao;
    property B_OBSERVACAO: Boolean read BFOBSERVACAO;
    property PERCENTUALFRETE: Extended read FPercentualFrete write SetPercentualFrete;
    property B_PERCENTUALFRETE: Boolean read BFPERCENTUALFRETE;
    property VALORFRETE: Extended read FValorFrete write SetValorFrete;
    property B_VALORFRETE: Boolean read BFVALORFRETE;
    property PERCENTUALSEGURO: Extended read FPercentualSeguro write SetPercentualSeguro;
    property B_PERCENTUALSEGURO: Boolean read BFPERCENTUALSEGURO;
    property VALORSEGURO: Extended read FValorSeguro write SetValorSeguro;
    property B_VALORSEGURO: Boolean read BFVALORSEGURO;
    property PERCENTUALDESC: Extended read FPercentualDesc write SetPercentualDesc;
    property B_PERCENTUALDESC: Boolean read BFPERCENTUALDESC;
    property VALORDESC: Extended read FValorDesc write SetValorDesc;
    property B_VALORDESC: Boolean read BFVALORDESC;
    property PERCENTUALDESP: Extended read FPercentualDesp write SetPercentualDesp;
    property B_PERCENTUALDESP: Boolean read BFPERCENTUALDESP;
    property VALORDESP: Extended read FValorDesp write SetValorDesp;
    property B_VALORDESP: Boolean read BFVALORDESP;
    property PERCENTUALEXTRA1: Extended read FPercentualExtra1 write SetPercentualExtra1;
    property B_PERCENTUALEXTRA1: Boolean read BFPERCENTUALEXTRA1;
    property VALOREXTRA1: Extended read FValorExtra1 write SetValorExtra1;
    property B_VALOREXTRA1: Boolean read BFVALOREXTRA1;
    property PERCENTUALEXTRA2: Extended read FPercentualExtra2 write SetPercentualExtra2;
    property B_PERCENTUALEXTRA2: Boolean read BFPERCENTUALEXTRA2;
    property VALOREXTRA2: Extended read FValorExtra2 write SetValorExtra2;
    property B_VALOREXTRA2: Boolean read BFVALOREXTRA2;
    property PERCCOMISSAO: Extended read FPercComissao write SetPercComissao;
    property B_PERCCOMISSAO: Boolean read BFPERCCOMISSAO;
    property CODMEN: String read FCodMen write SetCodMen;
    property B_CODMEN: Boolean read BFCODMEN;
    property CODMEN2: String read FCodMen2 write SetCodMen2;
    property B_CODMEN2: Boolean read BFCODMEN2;
    property VIADETRANSPORTE: String read FViadeTransporte write SetViadeTransporte;
    property B_VIADETRANSPORTE: Boolean read BFVIADETRANSPORTE;
    property PLACA: String read FPlaca write SetPlaca;
    property B_PLACA: Boolean read BFPLACA;
    property CODETDPLACA: String read FCodEtdPlaca write SetCodEtdPlaca;
    property B_CODETDPLACA: Boolean read BFCODETDPLACA;
    property PESOLIQUIDO: Extended read FPesoLiquido write SetPesoLiquido;
    property B_PESOLIQUIDO: Boolean read BFPESOLIQUIDO;
    property PESOBRUTO: Extended read FPesoBruto write SetPesoBruto;
    property B_PESOBRUTO: Boolean read BFPESOBRUTO;
    property MARCA: String read FMarca write SetMarca;
    property B_MARCA: Boolean read BFMARCA;
    property NUMERO: Integer read FNumero write SetNumero;
    property B_NUMERO: Boolean read BFNUMERO;
    property QUANTIDADE: Integer read FQuantidade write SetQuantidade;
    property B_QUANTIDADE: Boolean read BFQUANTIDADE;
    property ESPECIE: String read FEspecie write SetEspecie;
    property B_ESPECIE: Boolean read BFESPECIE;
    property CODTB1FAT: String read FCodTb1Fat write SetCodTb1Fat;
    property B_CODTB1FAT: Boolean read BFCODTB1FAT;
    property CODTB2FAT: String read FCodTb2Fat write SetCodTb2Fat;
    property B_CODTB2FAT: Boolean read BFCODTB2FAT;
    property CODTB3FAT: String read FCodTb3Fat write SetCodTb3Fat;
    property B_CODTB3FAT: Boolean read BFCODTB3FAT;
    property CODTB4FAT: String read FCodTb4Fat write SetCodTb4Fat;
    property B_CODTB4FAT: Boolean read BFCODTB4FAT;
    property CODTB5FAT: String read FCodTb5Fat write SetCodTb5Fat;
    property B_CODTB5FAT: Boolean read BFCODTB5FAT;
    property CODTB1FLX: String read FCodTb1Flx write SetCodTb1Flx;
    property B_CODTB1FLX: Boolean read BFCODTB1FLX;
    property CODTB2FLX: String read FCodTb2Flx write SetCodTb2Flx;
    property B_CODTB2FLX: Boolean read BFCODTB2FLX;
    property CODTB3FLX: String read FCodTb3Flx write SetCodTb3Flx;
    property B_CODTB3FLX: Boolean read BFCODTB3FLX;
    property CODTB4FLX: String read FCodTb4Flx write SetCodTb4Flx;
    property B_CODTB4FLX: Boolean read BFCODTB4FLX;
    property CODTB5FLX: String read FCodTb5Flx write SetCodTb5Flx;
    property B_CODTB5FLX: Boolean read BFCODTB5FLX;
    property IDMOVRELAC: Integer read FIdMovRelac write SetIdMovRelac;
    property B_IDMOVRELAC: Boolean read BFIDMOVRELAC;
    property IDMOVLCTFLUXUS: Integer read FIdMovLctFluxus write SetIdMovLctFluxus;
    property B_IDMOVLCTFLUXUS: Boolean read BFIDMOVLCTFLUXUS;
    property IDMOVPEDDESDOBRADO: Integer read FIdMovPedDesdobrado write SetIdMovPedDesdobrado;
    property B_IDMOVPEDDESDOBRADO: Boolean read BFIDMOVPEDDESDOBRADO;
    property CODMOEVALORLIQUIDO: String read FCodMoeValorLiquido write SetCodMoeValorLiquido;
    property B_CODMOEVALORLIQUIDO: Boolean read BFCODMOEVALORLIQUIDO;
    property DATABASEMOV: TDateTime read FDataBaseMov write SetDataBaseMov;
    property B_DATABASEMOV: Boolean read BFDATABASEMOV;
    property DATAMOVIMENTO: TDateTime read FDataMovimento write SetDataMovimento;
    property B_DATAMOVIMENTO: Boolean read BFDATAMOVIMENTO;
    property NUMEROLCTGERADO: Integer read FNumeroLctGerado write SetNumeroLctGerado;
    property B_NUMEROLCTGERADO: Boolean read BFNUMEROLCTGERADO;
    property GEROUFATURA: Integer read FGerouFatura write SetGerouFatura;
    property B_GEROUFATURA: Boolean read BFGEROUFATURA;
    property NUMEROLCTABERTO: Integer read FNumeroLctAberto write SetNumeroLctAberto;
    property B_NUMEROLCTABERTO: Boolean read BFNUMEROLCTABERTO;
    property FLAGEXPORTACAO: Integer read FFlagExportacao write SetFlagExportacao;
    property B_FLAGEXPORTACAO: Boolean read BFFLAGEXPORTACAO;
    property EMITEBOLETA: String read FEmiteBoleta write SetEmiteBoleta;
    property B_EMITEBOLETA: Boolean read BFEMITEBOLETA;
    property CODMENDESCONTO: String read FCodMenDesconto write SetCodMenDesconto;
    property B_CODMENDESCONTO: Boolean read BFCODMENDESCONTO;
    property CODMENDESPESA: String read FCodMenDespesa write SetCodMenDespesa;
    property B_CODMENDESPESA: Boolean read BFCODMENDESPESA;
    property CODMENFRETE: String read FCodMenFrete write SetCodMenFrete;
    property B_CODMENFRETE: Boolean read BFCODMENFRETE;
    property FRETECIFOUFOB: Integer read FFreteCifouFob write SetFreteCifouFob;
    property B_FRETECIFOUFOB: Boolean read BFFRETECIFOUFOB;
    property USADESPFINANC: Integer read FUsaDespFinanc write SetUsaDespFinanc;
    property B_USADESPFINANC: Boolean read BFUSADESPFINANC;
    property FLAGEXPORFISC: Integer read FFlagExporFisc write SetFlagExporFisc;
    property B_FLAGEXPORFISC: Boolean read BFFLAGEXPORFISC;
    property FLAGEXPORFAZENDA: Integer read FFlagExporFazenda write SetFlagExporFazenda;
    property B_FLAGEXPORFAZENDA: Boolean read BFFLAGEXPORFAZENDA;
    property VALORADIANTAMENTO: Extended read FValorAdiantamento write SetValorAdiantamento;
    property B_VALORADIANTAMENTO: Boolean read BFVALORADIANTAMENTO;
    property CODTRA: String read FCodTra write SetCodTra;
    property B_CODTRA: Boolean read BFCODTRA;
    property CODTRA2: String read FCodTra2 write SetCodTra2;
    property B_CODTRA2: Boolean read BFCODTRA2;
    property STATUSLIBERACAO: Integer read FStatusLiberacao write SetStatusLiberacao;
    property B_STATUSLIBERACAO: Boolean read BFSTATUSLIBERACAO;
    property CODCFOAUX: String read FCodCfoAux write SetCodCfoAux;
    property B_CODCFOAUX: Boolean read BFCODCFOAUX;
    property IDLOT: Integer read FIdLot write SetIdLot;
    property B_IDLOT: Boolean read BFIDLOT;
    property ITENSAGRUPADOS: Integer read FItensAgrupados write SetItensAgrupados;
    property B_ITENSAGRUPADOS: Boolean read BFITENSAGRUPADOS;
    property FLAGIMPRESSAOFAT: String read FFlagImpressaoFat write SetFlagImpressaoFat;
    property B_FLAGIMPRESSAOFAT: Boolean read BFFLAGIMPRESSAOFAT;
    property DATACANCELAMENTOMOV: TDateTime read FDataCancelamentoMov write SetDataCancelamentoMov;
    property B_DATACANCELAMENTOMOV: Boolean read BFDATACANCELAMENTOMOV;
    property VALORRECEBIDO: Extended read FValorRecebido write SetValorRecebido;
    property B_VALORRECEBIDO: Boolean read BFVALORRECEBIDO;
    property SEGUNDONUMERO: String read FSegundoNumero write SetSegundoNumero;
    property B_SEGUNDONUMERO: Boolean read BFSEGUNDONUMERO;
    property CODCCUSTO: String read FCodcCusto write SetCodcCusto;
    property B_CODCCUSTO: Boolean read BFCODCCUSTO;
    property CODCXA: String read FCodCxa write SetCodCxa;
    property B_CODCXA: Boolean read BFCODCXA;
    property CODVEN1: String read FCodVen1 write SetCodVen1;
    property B_CODVEN1: Boolean read BFCODVEN1;
    property CODVEN2: String read FCodVen2 write SetCodVen2;
    property B_CODVEN2: Boolean read BFCODVEN2;
    property CODVEN3: String read FCodVen3 write SetCodVen3;
    property B_CODVEN3: Boolean read BFCODVEN3;
    property CODVEN4: String read FCodVen4 write SetCodVen4;
    property B_CODVEN4: Boolean read BFCODVEN4;
    property PERCCOMISSAOVEN2: Extended read FPercComissaoVen2 write SetPercComissaoVen2;
    property B_PERCCOMISSAOVEN2: Boolean read BFPERCCOMISSAOVEN2;
    property CODCOLCFO: Integer read FCodColCfo write SetCodColCfo;
    property B_CODCOLCFO: Boolean read BFCODCOLCFO;
    property CODCOLCFONATUREZA: Integer read FCodColCfoNatureza write SetCodColCfoNatureza;
    property B_CODCOLCFONATUREZA: Boolean read BFCODCOLCFONATUREZA;
    property CODUSUARIO: String read FCodUsuario write SetCodUsuario;
    property B_CODUSUARIO: Boolean read BFCODUSUARIO;
    property CODFILIALENTREGA: Integer read FCodFilialEntrega write SetCodFilialEntrega;
    property B_CODFILIALENTREGA: Boolean read BFCODFILIALENTREGA;
    property CODFILIALDESTINO: Integer read FCodFilialDestino write SetCodFilialDestino;
    property B_CODFILIALDESTINO: Boolean read BFCODFILIALDESTINO;
    property FLAGAGRUPADOFLUXUS: Integer read FFlagAgrupadoFluxus write SetFlagAgrupadoFluxus;
    property B_FLAGAGRUPADOFLUXUS: Boolean read BFFLAGAGRUPADOFLUXUS;
    property CODCOLCXA: Integer read FCodColCxa write SetCodColCxa;
    property B_CODCOLCXA: Boolean read BFCODCOLCXA;
    property GERADOPORLOTE: Integer read FGeradoPorLote write SetGeradoPorLote;
    property B_GERADOPORLOTE: Boolean read BFGERADOPORLOTE;
    property CODDEPARTAMENTO: String read FCodDepartamento write SetCodDepartamento;
    property B_CODDEPARTAMENTO: Boolean read BFCODDEPARTAMENTO;
    property CODCCUSTODESTINO: String read FCodcCustoDestino write SetCodcCustoDestino;
    property B_CODCCUSTODESTINO: Boolean read BFCODCCUSTODESTINO;
    property CODEVENTO: Integer read FCodEvento write SetCodEvento;
    property B_CODEVENTO: Boolean read BFCODEVENTO;
    property STATUSEXPORTCONT: Integer read FStatusExportCont write SetStatusExportCont;
    property B_STATUSEXPORTCONT: Boolean read BFSTATUSEXPORTCONT;
    property CODLOTE: Integer read FCodLote write SetCodLote;
    property B_CODLOTE: Boolean read BFCODLOTE;
    property STATUSCHEQUE: Integer read FStatusCheque write SetStatusCheque;
    property B_STATUSCHEQUE: Boolean read BFSTATUSCHEQUE;
    property DATAENTREGA: TDateTime read FDataEntrega write SetDataEntrega;
    property B_DATAENTREGA: Boolean read BFDATAENTREGA;
    property DATAPROGRAMACAO: TDateTime read FDataProgramacao write SetDataProgramacao;
    property B_DATAPROGRAMACAO: Boolean read BFDATAPROGRAMACAO;
    property IDNAT: Integer read FIdNat write SetIdNat;
    property B_IDNAT: Boolean read BFIDNAT;
    property IDNAT2: Integer read FIdNat2 write SetIdNat2;
    property B_IDNAT2: Boolean read BFIDNAT2;
    property CAMPOLIVRE1: String read FCampoLivre1 write SetCampoLivre1;
    property B_CAMPOLIVRE1: Boolean read BFCAMPOLIVRE1;
    property CAMPOLIVRE2: String read FCampoLivre2 write SetCampoLivre2;
    property B_CAMPOLIVRE2: Boolean read BFCAMPOLIVRE2;
    property CAMPOLIVRE3: String read FCampoLivre3 write SetCampoLivre3;
    property B_CAMPOLIVRE3: Boolean read BFCAMPOLIVRE3;
    property GEROUCONTATRABALHO: Integer read FGerouContaTrabalho write SetGerouContaTrabalho;
    property B_GEROUCONTATRABALHO: Boolean read BFGEROUCONTATRABALHO;
    property GERADOPORCONTATRABALHO: Integer read FGeradoPorContaTrabalho write SetGeradoPorContaTrabalho;
    property B_GERADOPORCONTATRABALHO: Boolean read BFGERADOPORCONTATRABALHO;
    property HORULTIMAALTERACAO: TDateTime read FHorUltimaAlteracao write SetHorUltimaAlteracao;
    property B_HORULTIMAALTERACAO: Boolean read BFHORULTIMAALTERACAO;
    property CODLAF: String read FCodLaf write SetCodLaf;
    property B_CODLAF: Boolean read BFCODLAF;
    property DATAFECHAMENTO: TDateTime read FDataFechamento write SetDataFechamento;
    property B_DATAFECHAMENTO: Boolean read BFDATAFECHAMENTO;
    property NSEQDATAFECHAMENTO: Integer read FNSeqDataFechamento write SetNSeqDataFechamento;
    property B_NSEQDATAFECHAMENTO: Boolean read BFNSEQDATAFECHAMENTO;
    property NUMERORECIBO: String read FNumeroRecibo write SetNumeroRecibo;
    property B_NUMERORECIBO: Boolean read BFNUMERORECIBO;
    property IDLOTEPROCESSO: Integer read FIdLoteProcesso write SetIdLoteProcesso;
    property B_IDLOTEPROCESSO: Boolean read BFIDLOTEPROCESSO;
    property IDOBJOF: String read FIdObjOf write SetIdObjOf;
    property B_IDOBJOF: Boolean read BFIDOBJOF;
    property CODAGENDAMENTO: Integer read FCodAgendamento write SetCodAgendamento;
    property B_CODAGENDAMENTO: Boolean read BFCODAGENDAMENTO;
    property CHAPARESP: String read FChapaResp write SetChapaResp;
    property B_CHAPARESP: Boolean read BFCHAPARESP;
    property IDLOTEPROCESSOREFAT: Integer read FIdLoteProcessoRefat write SetIdLoteProcessoRefat;
    property B_IDLOTEPROCESSOREFAT: Boolean read BFIDLOTEPROCESSOREFAT;
    property INDUSOOBJ: Extended read FIndusoObj write SetIndusoObj;
    property B_INDUSOOBJ: Boolean read BFINDUSOOBJ;
    property SUBSERIE: String read FSubSerie write SetSubSerie;
    property B_SUBSERIE: Boolean read BFSUBSERIE;
    property STSCOMPRAS: String read FStsCompras write SetStsCompras;
    property B_STSCOMPRAS: Boolean read BFSTSCOMPRAS;
    property CODLOCEXP: String read FCodLocExp write SetCodLocExp;
    property B_CODLOCEXP: Boolean read BFCODLOCEXP;
    property IDCLASSMOV: Integer read FIdClassMov write SetIdClassMov;
    property B_IDCLASSMOV: Boolean read BFIDCLASSMOV;
    property CODENTREGA: String read FCodEntrega write SetCodEntrega;
    property B_CODENTREGA: Boolean read BFCODENTREGA;
    property CODFAIXAENTREGA: String read FCodFaixaEntrega write SetCodFaixaEntrega;
    property B_CODFAIXAENTREGA: Boolean read BFCODFAIXAENTREGA;
    property DTHENTREGA: TDateTime read FDthEntrega write SetDthEntrega;
    property B_DTHENTREGA: Boolean read BFDTHENTREGA;
    property CONTABILIZADOPORTOTAL: Integer read FContabilizadoPorTotal write SetContabilizadoPorTotal;
    property B_CONTABILIZADOPORTOTAL: Boolean read BFCONTABILIZADOPORTOTAL;
    property CODLAFE: String read FCodLafe write SetCodLafe;
    property B_CODLAFE: Boolean read BFCODLAFE;
    property IDPRJ: Integer read FIdPrj write SetIdPrj;
    property B_IDPRJ: Boolean read BFIDPRJ;
    property NUMEROCUPOM: Integer read FNumeroCupom write SetNumeroCupom;
    property B_NUMEROCUPOM: Boolean read BFNUMEROCUPOM;
    property NUMEROCAIXA: Integer read FNumeroCaixa write SetNumeroCaixa;
    property B_NUMEROCAIXA: Boolean read BFNUMEROCAIXA;
    property FLAGEFEITOSALDO: Integer read FFlagEfeitoSaldo write SetFlagEfeitoSaldo;
    property B_FLAGEFEITOSALDO: Boolean read BFFLAGEFEITOSALDO;
    property INTEGRADOBONUM: Integer read FIntegradoBonum write SetIntegradoBonum;
    property B_INTEGRADOBONUM: Boolean read BFINTEGRADOBONUM;
    property CODMOELANCAMENTO: String read FCodMoeLancamento write SetCodMoeLancamento;
    property B_CODMOELANCAMENTO: Boolean read BFCODMOELANCAMENTO;
    property NAONUMERADO: String read FNaoNumerado write SetNaoNumerado;
    property B_NAONUMERADO: Boolean read BFNAONUMERADO;
    property FLAGPROCESSADO: Integer read FFlagProcessado write SetFlagProcessado;
    property B_FLAGPROCESSADO: Boolean read BFFLAGPROCESSADO;
    property ABATIMENTOICMS: Extended read FAbatimentoIcms write SetAbatimentoIcms;
    property B_ABATIMENTOICMS: Boolean read BFABATIMENTOICMS;
    property TIPOCONSUMO: Integer read FTipoConsumo write SetTipoConsumo;
    property B_TIPOCONSUMO: Boolean read BFTIPOCONSUMO;
    property HORARIOEMISSAO: TDateTime read FHorarioEmissao write SetHorarioEmissao;
    property B_HORARIOEMISSAO: Boolean read BFHORARIOEMISSAO;
    property DATARETORNO: TDateTime read FDataRetorno write SetDataRetorno;
    property B_DATARETORNO: Boolean read BFDATARETORNO;
    property USUARIOCRIACAO: String read FUsuarioCriacao write SetUsuarioCriacao;
    property B_USUARIOCRIACAO: Boolean read BFUSUARIOCRIACAO;
    property DATACRIACAO: TDateTime read FDataCriacao write SetDataCriacao;
    property B_DATACRIACAO: Boolean read BFDATACRIACAO;
    property IDCONTATOENTREGA: Integer read FIdContatoEntrega write SetIdContatoEntrega;
    property B_IDCONTATOENTREGA: Boolean read BFIDCONTATOENTREGA;
    property IDCONTATOCOBRANCA: Integer read FIdContatoCobranca write SetIdContatoCobranca;
    property B_IDCONTATOCOBRANCA: Boolean read BFIDCONTATOCOBRANCA;
    property STATUSSEPARACAO: String read FStatusSeparacao write SetStatusSeparacao;
    property B_STATUSSEPARACAO: Boolean read BFSTATUSSEPARACAO;
    property STSEMAIL: Integer read FStsEmail write SetStsEmail;
    property B_STSEMAIL: Boolean read BFSTSEMAIL;
    property VALORFRETECTRC: Extended read FValorFreteCtrc write SetValorFreteCtrc;
    property B_VALORFRETECTRC: Boolean read BFVALORFRETECTRC;
    property PONTOVENDA: String read FPontoVenda write SetPontoVenda;
    property B_PONTOVENDA: Boolean read BFPONTOVENDA;
    property PRAZOENTREGA: Integer read FPrazoEntrega write SetPrazoEntrega;
    property B_PRAZOENTREGA: Boolean read BFPRAZOENTREGA;
    property VALORBRUTOINTERNO: Extended read FValorBrutoInterno write SetValorBrutoInterno;
    property B_VALORBRUTOINTERNO: Boolean read BFVALORBRUTOINTERNO;
    property IDAIDF: Integer read FIdaIdf write SetIdaIdf;
    property B_IDAIDF: Boolean read BFIDAIDF;
    property IDSALDOESTOQUE: Integer read FIdSaldoEstoque write SetIdSaldoEstoque;
    property B_IDSALDOESTOQUE: Boolean read BFIDSALDOESTOQUE;
    property VINCULADOESTOQUEFL: Integer read FVinculadoEstoqueFl write SetVinculadoEstoqueFl;
    property B_VINCULADOESTOQUEFL: Boolean read BFVINCULADOESTOQUEFL;
    property IDREDUCAOZ: Integer read FIdReducaoz write SetIdReducaoz;
    property B_IDREDUCAOZ: Boolean read BFIDREDUCAOZ;
    property HORASAIDA: TDateTime read FHoraSaida write SetHoraSaida;
    property B_HORASAIDA: Boolean read BFHORASAIDA;
    property CODMUNSERVICO: String read FCodMunServico write SetCodMunServico;
    property B_CODMUNSERVICO: Boolean read BFCODMUNSERVICO;
    property CODETDMUNSERV: String read FCodEtdMunServ write SetCodEtdMunServ;
    property B_CODETDMUNSERV: Boolean read BFCODETDMUNSERV;
    property APROPRIADO: Integer read FApropriado write SetApropriado;
    property B_APROPRIADO: Boolean read BFAPROPRIADO;
    property CODIGOSERVICO: String read FCodigoServico write SetCodigoServico;
    property B_CODIGOSERVICO: Boolean read BFCODIGOSERVICO;
    property DATADEDUCAO: TDateTime read FDataDeducao write SetDataDeducao;
    property B_DATADEDUCAO: Boolean read BFDATADEDUCAO;
    property CODDIARIO: String read FCodDiario write SetCodDiario;
    property B_CODDIARIO: Boolean read BFCODDIARIO;
    property SEQDIARIO: String read FSeqDiario write SetSeqDiario;
    property B_SEQDIARIO: Boolean read BFSEQDIARIO;
    property SEQDIARIOESTORNO: String read FSeqDiarioEstorno write SetSeqDiarioEstorno;
    property B_SEQDIARIOESTORNO: Boolean read BFSEQDIARIOESTORNO;
    property INSSEMOUTRAEMPRESA: Extended read FInsSemOutraEmpresa write SetInsSemOutraEmpresa;
    property B_INSSEMOUTRAEMPRESA: Boolean read BFINSSEMOUTRAEMPRESA;
    property IDMOVCTRC: Integer read FIdMovCtrc write SetIdMovCtrc;
    property B_IDMOVCTRC: Boolean read BFIDMOVCTRC;
    property DATAPROGRAMACAOANT: TDateTime read FDataProgramacaoAnt write SetDataProgramacaoAnt;
    property B_DATAPROGRAMACAOANT: Boolean read BFDATAPROGRAMACAOANT;
    property CODTDO: String read FCodTdo write SetCodTdo;
    property B_CODTDO: Boolean read BFCODTDO;
    property VALORDESCCONDICIONAL: Extended read FValorDescCondicional write SetValorDescCondicional;
    property B_VALORDESCCONDICIONAL: Boolean read BFVALORDESCCONDICIONAL;
    property VALORDESPCONDICIONAL: Extended read FValorDespCondicional write SetValorDespCondicional;
    property B_VALORDESPCONDICIONAL: Boolean read BFVALORDESPCONDICIONAL;
    property CODIGOIRRF: String read FCodigoIrrf write SetCodigoIrrf;
    property B_CODIGOIRRF: Boolean read BFCODIGOIRRF;
    property DEDUCAOIRRF: Extended read FDeducaoIrrf write SetDeducaoIrrf;
    property B_DEDUCAOIRRF: Boolean read BFDEDUCAOIRRF;
    property PERCENTBASEINSS: Extended read FPercentBaseInss write SetPercentBaseInss;
    property B_PERCENTBASEINSS: Boolean read BFPERCENTBASEINSS;
    property PERCBASEINSSEMPREGADO: Extended read FPercBaseInssEmpregado write SetPercBaseInssEmpregado;
    property B_PERCBASEINSSEMPREGADO: Boolean read BFPERCBASEINSSEMPREGADO;
    property CONTORCAMENTOANTIGO: Integer read FContOrcamentoAntigo write SetContOrcamentoAntigo;
    property B_CONTORCAMENTOANTIGO: Boolean read BFCONTORCAMENTOANTIGO;
    property CODDEPTODESTINO: String read FCodDeptoDestino write SetCodDeptoDestino;
    property B_CODDEPTODESTINO: Boolean read BFCODDEPTODESTINO;
    property DATACONTABILIZACAO: TDateTime read FDataContabilizacao write SetDataContabilizacao;
    property B_DATACONTABILIZACAO: Boolean read BFDATACONTABILIZACAO;
    property CODVIATRANSPORTE: String read FCodViaTransporte write SetCodViaTransporte;
    property B_CODVIATRANSPORTE: Boolean read BFCODVIATRANSPORTE;
    property VALORSERVICO: Extended read FValorServico write SetValorServico;
    property B_VALORSERVICO: Boolean read BFVALORSERVICO;
    property SEQUENCIALESTOQUE: Integer read FSequencialEstoque write SetSequencialEstoque;
    property B_SEQUENCIALESTOQUE: Boolean read BFSEQUENCIALESTOQUE;
    property DISTANCIA: Integer read FDistancia write SetDistancia;
    property B_DISTANCIA: Boolean read BFDISTANCIA;
    property UNCALCULO: String read FUnCalculo write SetUnCalculo;
    property B_UNCALCULO: Boolean read BFUNCALCULO;
    property FORMACALCULO: String read FFormaCalculo write SetFormaCalculo;
    property B_FORMACALCULO: Boolean read BFFORMACALCULO;
    property INTEGRADOAUTOMACAO: Integer read FIntegradoAutomacao write SetIntegradoAutomacao;
    property B_INTEGRADOAUTOMACAO: Boolean read BFINTEGRADOAUTOMACAO;
    property INTEGRAAPLICACAO: String read FIntegraAplicacao write SetIntegraAplicacao;
    property B_INTEGRAAPLICACAO: Boolean read BFINTEGRAAPLICACAO;
    property CLASSECONSUMO: String read FClasseConsumo write SetClasseConsumo;
    property B_CLASSECONSUMO: Boolean read BFCLASSECONSUMO;
    property TIPOASSINANTE: String read FTipoAssinante write SetTipoAssinante;
    property B_TIPOASSINANTE: Boolean read BFTIPOASSINANTE;
    property FASE: String read FFase write SetFase;
    property B_FASE: Boolean read BFFASE;
    property TIPOUTILIZACAO: String read FTipoUtilizacao write SetTipoUtilizacao;
    property B_TIPOUTILIZACAO: Boolean read BFTIPOUTILIZACAO;
    property GRUPOTENSAO: String read FGrupoTensao write SetGrupoTensao;
    property B_GRUPOTENSAO: Boolean read BFGRUPOTENSAO;
    property DATALANCAMENTO: TDateTime read FDataLancamento write SetDataLancamento;
    property B_DATALANCAMENTO: Boolean read BFDATALANCAMENTO;
    property EXTENPORANEO: Integer read FExtenporaneo write SetExtenporaneo;
    property B_EXTENPORANEO: Boolean read BFEXTENPORANEO;
    property RECIBONFESTATUS: String read FReciboNfeStatus write SetReciboNfeStatus;
    property B_RECIBONFESTATUS: Boolean read BFRECIBONFESTATUS;
    property RECIBONFETIPO: Integer read FReciboNfeTipo write SetReciboNfeTipo;
    property B_RECIBONFETIPO: Boolean read BFRECIBONFETIPO;
    property RECIBONFENUMERO: String read FReciboNfeNumero write SetReciboNfeNumero;
    property B_RECIBONFENUMERO: Boolean read BFRECIBONFENUMERO;
    property RECIBONFESITUACAO: Integer read FReciboNfeSituacao write SetReciboNfeSituacao;
    property B_RECIBONFESITUACAO: Boolean read BFRECIBONFESITUACAO;
    property IDMOVCFO: Integer read FIdMovCfo write SetIdMovCfo;
    property B_IDMOVCFO: Boolean read BFIDMOVCFO;
    property OCAUTONOMO: Integer read FOcAutonomo write SetOcAutonomo;
    property B_OCAUTONOMO: Boolean read BFOCAUTONOMO;
    property VALORMERCADORIAS: Extended read FValorMercadorias write SetValorMercadorias;
    property B_VALORMERCADORIAS: Boolean read BFVALORMERCADORIAS;
    property NATUREZAVOLUMES: String read FNaturezaVolumes write SetNaturezaVolumes;
    property B_NATUREZAVOLUMES: Boolean read BFNATUREZAVOLUMES;
    property VOLUMES: String read FVolumes write SetVolumes;
    property B_VOLUMES: Boolean read BFVOLUMES;
    property CRO: Integer read FCro write SetCro;
    property B_CRO: Boolean read BFCRO;
    property USARATEIOVALORFIN: Integer read FUsaRateioValorFin write SetUsaRateioValorFin;
    property B_USARATEIOVALORFIN: Boolean read BFUSARATEIOVALORFIN;
    property RECIBONFESERIE: String read FReciboNfeSerie write SetReciboNfeSerie;
    property B_RECIBONFESERIE: Boolean read BFRECIBONFESERIE;
    property CODCOLCFOORIGEM: Integer read FCodColCfoOrigem write SetCodColCfoOrigem;
    property B_CODCOLCFOORIGEM: Boolean read BFCODCOLCFOORIGEM;
    property CODCFOORIGEM: String read FCodCfoOrigem write SetCodCfoOrigem;
    property B_CODCFOORIGEM: Boolean read BFCODCFOORIGEM;
    property VALORCTRCARATEAR: Extended read FValorCtrCaratear write SetValorCtrCaratear;
    property B_VALORCTRCARATEAR: Boolean read BFVALORCTRCARATEAR;
    property CODCOLCFOAUX: Integer read FCodColCfoAux write SetCodColCfoAux;
    property B_CODCOLCFOAUX: Boolean read BFCODCOLCFOAUX;
    property VRBASEINSSOUTRAEMPRESA: Extended read FVrBaseInssOutraEmpresa write SetVrBaseInssOutraEmpresa;
    property B_VRBASEINSSOUTRAEMPRESA: Boolean read BFVRBASEINSSOUTRAEMPRESA;
    property IDCEICFO: Integer read FIdCeiCfo write SetIdCeiCfo;
    property B_IDCEICFO: Boolean read BFIDCEICFO;
    property CHAVEACESSONFE: String read FChaveAcessoNfe write SetChaveAcessoNfe;
    property B_CHAVEACESSONFE: Boolean read BFCHAVEACESSONFE;
    property VLRSECCAT: Extended read FVlrSecCat write SetVlrSecCat;
    property B_VLRSECCAT: Boolean read BFVLRSECCAT;
    property VLRDESPACHO: Extended read FVlrDespacho write SetVlrDespacho;
    property B_VLRDESPACHO: Boolean read BFVLRDESPACHO;
    property VLRPEDAGIO: Extended read FVlrPedagio write SetVlrPedagio;
    property B_VLRPEDAGIO: Boolean read BFVLRPEDAGIO;
    property VLRFRETEOUTROS: Extended read FVlrFreteOutros write SetVlrFreteOutros;
    property B_VLRFRETEOUTROS: Boolean read BFVLRFRETEOUTROS;
    property ABATIMENTONAOTRIB: Extended read FAbatimentoNaoTrib write SetAbatimentoNaoTrib;
    property B_ABATIMENTONAOTRIB: Boolean read BFABATIMENTONAOTRIB;
    property RATEIOCCUSTODEPTO: Extended read FRateioCCustoDepto write SetRateioCCustoDepto;
    property B_RATEIOCCUSTODEPTO: Boolean read BFRATEIOCCUSTODEPTO;
    property VALORRATEIOLAN: Extended read FValorRateioLan write SetValorRateioLan;
    property B_VALORRATEIOLAN: Boolean read BFVALORRATEIOLAN;
    property CODCOLCFOTRANSFAT: Integer read FCodColCfoTransFat write SetCodColCfoTransFat;
    property B_CODCOLCFOTRANSFAT: Boolean read BFCODCOLCFOTRANSFAT;
    property CODCFOTRANSFAT: String read FCodCfoTransFat write SetCodCfoTransFat;
    property B_CODCFOTRANSFAT: Boolean read BFCODCFOTRANSFAT;
    property CODUSUARIOAPROVADESC: String read FCodUsuarioAprovaDesc write SetCodUsuarioAprovaDesc;
    property B_CODUSUARIOAPROVADESC: Boolean read BFCODUSUARIOAPROVADESC;
    property IDINTEGRACAO: String read FIdIntegracao write SetIdIntegracao;
    property B_IDINTEGRACAO: Boolean read BFIDINTEGRACAO;
    property STATUSANTERIOR: String read FStatusAnterior write SetStatusAnterior;
    property B_STATUSANTERIOR: Boolean read BFSTATUSANTERIOR;
    property VALORBRUTOORIG: Extended read FValorBrutoOrig write SetValorBrutoOrig;
    property B_VALORBRUTOORIG: Boolean read BFVALORBRUTOORIG;
    property VALORLIQUIDOORIG: Extended read FValorLiquidoOrig write SetValorLiquidoOrig;
    property B_VALORLIQUIDOORIG: Boolean read BFVALORLIQUIDOORIG;
    property VALOROUTROSORIG: Extended read FValorOutrosOrig write SetValorOutrosOrig;
    property B_VALOROUTROSORIG: Boolean read BFVALOROUTROSORIG;
    property VALORRATEIOLANORIG: Extended read FValorRateioLanOrig write SetValorRateioLanOrig;
    property B_VALORRATEIOLANORIG: Boolean read BFVALORRATEIOLANORIG;
    property DATAPROCESSAMENTO: TDateTime read FDataProcessamento write SetDataProcessamento;
    property B_DATAPROCESSAMENTO: Boolean read BFDATAPROCESSAMENTO;
{$ENDREGION Definicoes InsereMovValoresCRM}
  public
    FNUMEROMOVAUTOMATICO: Boolean;
    constructor Create(ACodColigada: Integer; ANumeroMovAutomatico: Boolean = false); reintroduce; overload;
    constructor Create(ACodColigada, AIdMov: Integer); reintroduce; overload;
  end;

implementation

constructor TInsereMovValoresCRM.Create(ACodColigada: Integer; ANumeroMovAutomatico: Boolean = false);
begin
  BFCODCOLIGADA := true;
  FCodColigada := ACodColigada;
  FNUMEROMOVAUTOMATICO := ANumeroMovAutomatico;
end;

constructor TInsereMovValoresCRM.Create(ACodColigada, AIdMov: Integer);
begin
  BFCODCOLIGADA := true;
  FCodColigada := ACodColigada;
  FNUMEROMOVAUTOMATICO := false;

  BFIDMOV := true;
  FIdMov := AIdMov;
end;

{$REGION 'Propriedades InsereMovValoresCRM'}
procedure TInsereMovValoresCRM.SetAbatimentoIcms(const Value: Extended);
begin
  BFABATIMENTOICMS := true;
  FAbatimentoIcms := Value;
end;

procedure TInsereMovValoresCRM.SetAbatimentoNaoTrib(const Value: Extended);
begin
  BFABATIMENTONAOTRIB := true;
  FAbatimentoNaoTrib := Value;
end;

procedure TInsereMovValoresCRM.SetApropriado(const Value: Integer);
begin
  BFAPROPRIADO := true;
  FApropriado := Value;
end;

procedure TInsereMovValoresCRM.SetCampoLivre1(const Value: String);
begin
  BFCAMPOLIVRE1 := true;
  FCampoLivre1 := Value;
end;

procedure TInsereMovValoresCRM.SetCampoLivre2(const Value: String);
begin
  BFCAMPOLIVRE2 := true;
  FCampoLivre2 := Value;
end;

procedure TInsereMovValoresCRM.SetCampoLivre3(const Value: String);
begin
  BFCAMPOLIVRE3 := true;
  FCampoLivre3 := Value;
end;

procedure TInsereMovValoresCRM.SetChapaResp(const Value: String);
begin
  BFCHAPARESP := true;
  FChapaResp := Value;
end;

procedure TInsereMovValoresCRM.SetChaveAcessoNfe(const Value: String);
begin
  BFCHAVEACESSONFE := true;
  FChaveAcessoNfe := Value;
end;

procedure TInsereMovValoresCRM.SetClasseConsumo(const Value: String);
begin
  BFCLASSECONSUMO := true;
  FClasseConsumo := Value;
end;

procedure TInsereMovValoresCRM.SetCodAgendamento(const Value: Integer);
begin
  BFCODAGENDAMENTO := true;
  FCodAgendamento := Value;
end;

procedure TInsereMovValoresCRM.SetCodcCusto(const Value: String);
begin
  BFCODCCUSTO := true;
  FCodcCusto := Value;
end;

procedure TInsereMovValoresCRM.SetCodcCustoDestino(const Value: String);
begin
  BFCODCCUSTODESTINO := true;
  FCodcCustoDestino := Value;
end;

procedure TInsereMovValoresCRM.SetCodCfo(const Value: String);
begin
  BFCODCFO := true;
  FCodCfo := Value;
end;

procedure TInsereMovValoresCRM.SetCodCfoAux(const Value: String);
begin
  BFCODCFOAUX := true;
  FCodCfoAux := Value;
end;

procedure TInsereMovValoresCRM.SetCodCfoNatureza(const Value: String);
begin
  BFCODCFONATUREZA := true;
  FCodCfoNatureza := Value;
end;

procedure TInsereMovValoresCRM.SetCodCfoOrigem(const Value: String);
begin
  BFCODCFOORIGEM := true;
  FCodCfoOrigem := Value;
end;

procedure TInsereMovValoresCRM.SetCodCfoTransFat(const Value: String);
begin
  BFCODCFOTRANSFAT := true;
  FCodCfoTransFat := Value;
end;

procedure TInsereMovValoresCRM.SetCodColCfo(const Value: Integer);
begin
  BFCODCOLCFO := true;
  FCodColCfo := Value;
end;

procedure TInsereMovValoresCRM.SetCodColCfoAux(const Value: Integer);
begin
  BFCODCOLCFOAUX := true;
  FCodColCfoAux := Value;
end;

procedure TInsereMovValoresCRM.SetCodColCfoNatureza(const Value: Integer);
begin
  BFCODCOLCFONATUREZA := true;
  FCodColCfoNatureza := Value;
end;

procedure TInsereMovValoresCRM.SetCodColCfoOrigem(const Value: Integer);
begin
  BFCODCOLCFOORIGEM := true;
  FCodColCfoOrigem := Value;
end;

procedure TInsereMovValoresCRM.SetCodColCfoTransFat(const Value: Integer);
begin
  BFCODCOLCFOTRANSFAT := true;
  FCodColCfoTransFat := Value;
end;

procedure TInsereMovValoresCRM.SetCodColCxa(const Value: Integer);
begin
  BFCODCOLCXA := true;
  FCodColCxa := Value;
end;

procedure TInsereMovValoresCRM.SetCodCpg(const Value: String);
begin
  BFCODCPG := true;
  FCodCpg := Value;
end;

procedure TInsereMovValoresCRM.SetCodCxa(const Value: String);
begin
  BFCODCXA := true;
  FCodCxa := Value;
end;

procedure TInsereMovValoresCRM.SetCodDepartamento(const Value: String);
begin
  BFCODDEPARTAMENTO := true;
  FCodDepartamento := Value;
end;

procedure TInsereMovValoresCRM.SetCodDeptoDestino(const Value: String);
begin
  BFCODDEPTODESTINO := true;
  FCodDeptoDestino := Value;
end;

procedure TInsereMovValoresCRM.SetCodDiario(const Value: String);
begin
  BFCODDIARIO := true;
  FCodDiario := Value;
end;

procedure TInsereMovValoresCRM.SetCodEntrega(const Value: String);
begin
  BFCODENTREGA := true;
  FCodEntrega := Value;
end;

procedure TInsereMovValoresCRM.SetCodEtdMunServ(const Value: String);
begin
  BFCODETDMUNSERV := true;
  FCodEtdMunServ := Value;
end;

procedure TInsereMovValoresCRM.SetCodEtdPlaca(const Value: String);
begin
  BFCODETDPLACA := true;
  FCodEtdPlaca := Value;
end;

procedure TInsereMovValoresCRM.SetCodEvento(const Value: Integer);
begin
  BFCODEVENTO := true;
  FCodEvento := Value;
end;

procedure TInsereMovValoresCRM.SetCodFaixaEntrega(const Value: String);
begin
  BFCODFAIXAENTREGA := true;
  FCodFaixaEntrega := Value;
end;

procedure TInsereMovValoresCRM.SetCodFilial(const Value: Integer);
begin
  BFCODFILIAL := true;
  FCodFilial := Value;
end;

procedure TInsereMovValoresCRM.SetCodFilialDestino(const Value: Integer);
begin
  BFCODFILIALDESTINO := true;
  FCodFilialDestino := Value;
end;

procedure TInsereMovValoresCRM.SetCodFilialEntrega(const Value: Integer);
begin
  BFCODFILIALENTREGA := true;
  FCodFilialEntrega := Value;
end;

procedure TInsereMovValoresCRM.SetCodigoIrrf(const Value: String);
begin
  BFCODIGOIRRF := true;
  FCodigoIrrf := Value;
end;

procedure TInsereMovValoresCRM.SetCodigoServico(const Value: String);
begin
  BFCODIGOSERVICO := true;
  FCodigoServico := Value;
end;

procedure TInsereMovValoresCRM.SetCodLaf(const Value: String);
begin
  BFCODLAF := true;
  FCodLaf := Value;
end;

procedure TInsereMovValoresCRM.SetCodLafe(const Value: String);
begin
  BFCODLAFE := true;
  FCodLafe := Value;
end;

procedure TInsereMovValoresCRM.SetCodLoc(const Value: String);
begin
  BFCODLOC := true;
  FCodLoc := Value;
end;

procedure TInsereMovValoresCRM.SetCodLocDestino(const Value: String);
begin
  BFCODLOCDESTINO := true;
  FCodLocDestino := Value;
end;

procedure TInsereMovValoresCRM.SetCodLocentrega(const Value: String);
begin
  BFCODLOCENTREGA := true;
  FCodLocentrega := Value;
end;

procedure TInsereMovValoresCRM.SetCodLocExp(const Value: String);
begin
  BFCODLOCEXP := true;
  FCodLocExp := Value;
end;

procedure TInsereMovValoresCRM.SetCodLote(const Value: Integer);
begin
  BFCODLOTE := true;
  FCodLote := Value;
end;

procedure TInsereMovValoresCRM.SetCodMen(const Value: String);
begin
  BFCODMEN := true;
  FCodMen := Value;
end;

procedure TInsereMovValoresCRM.SetCodMen2(const Value: String);
begin
  BFCODMEN2 := true;
  FCodMen2 := Value;
end;

procedure TInsereMovValoresCRM.SetCodMenDesconto(const Value: String);
begin
  BFCODMENDESCONTO := true;
  FCodMenDesconto := Value;
end;

procedure TInsereMovValoresCRM.SetCodMenDespesa(const Value: String);
begin
  BFCODMENDESPESA := true;
  FCodMenDespesa := Value;
end;

procedure TInsereMovValoresCRM.SetCodMenFrete(const Value: String);
begin
  BFCODMENFRETE := true;
  FCodMenFrete := Value;
end;

procedure TInsereMovValoresCRM.SetCodMoeLancamento(const Value: String);
begin
  BFCODMOELANCAMENTO := true;
  FCodMoeLancamento := Value;
end;

procedure TInsereMovValoresCRM.SetCodMoeValorLiquido(const Value: String);
begin
  BFCODMOEVALORLIQUIDO := true;
  FCodMoeValorLiquido := Value;
end;

procedure TInsereMovValoresCRM.SetCodMunServico(const Value: String);
begin
  BFCODMUNSERVICO := true;
  FCodMunServico := Value;
end;

procedure TInsereMovValoresCRM.SetCodRpr(const Value: String);
begin
  BFCODRPR := true;
  FCodRpr := Value;
end;

procedure TInsereMovValoresCRM.SetCodTb1Fat(const Value: String);
begin
  BFCODTB1FAT := true;
  FCodTb1Fat := Value;
end;

procedure TInsereMovValoresCRM.SetCodTb1Flx(const Value: String);
begin
  BFCODTB1FLX := true;
  FCodTb1Flx := Value;
end;

procedure TInsereMovValoresCRM.SetCodTb2Fat(const Value: String);
begin
  BFCODTB2FAT := true;
  FCodTb2Fat := Value;
end;

procedure TInsereMovValoresCRM.SetCodTb2Flx(const Value: String);
begin
  BFCODTB2FLX := true;
  FCodTb2Flx := Value;
end;

procedure TInsereMovValoresCRM.SetCodTb3Fat(const Value: String);
begin
  BFCODTB3FAT := true;
  FCodTb3Fat := Value;
end;

procedure TInsereMovValoresCRM.SetCodTb3Flx(const Value: String);
begin
  BFCODTB3FLX := true;
  FCodTb3Flx := Value;
end;

procedure TInsereMovValoresCRM.SetCodTb4Fat(const Value: String);
begin
  BFCODTB4FAT := true;
  FCodTb4Fat := Value;
end;

procedure TInsereMovValoresCRM.SetCodTb4Flx(const Value: String);
begin
  BFCODTB4FLX := true;
  FCodTb4Flx := Value;
end;

procedure TInsereMovValoresCRM.SetCodTb5Fat(const Value: String);
begin
  BFCODTB5FAT := true;
  FCodTb5Fat := Value;
end;

procedure TInsereMovValoresCRM.SetCodTb5Flx(const Value: String);
begin
  BFCODTB5FLX := true;
  FCodTb5Flx := Value;
end;

procedure TInsereMovValoresCRM.SetCodTdo(const Value: String);
begin
  BFCODTDO := true;
  FCodTdo := Value;
end;

procedure TInsereMovValoresCRM.SetCodTmv(const Value: String);
begin
  BFCODTMV := true;
  FCodTmv := Value;
end;

procedure TInsereMovValoresCRM.SetCodTra(const Value: String);
begin
  BFCODTRA := true;
  FCodTra := Value;
end;

procedure TInsereMovValoresCRM.SetCodTra2(const Value: String);
begin
  BFCODTRA2 := true;
  FCodTra2 := Value;
end;

procedure TInsereMovValoresCRM.SetCodUsuario(const Value: String);
begin
  BFCODUSUARIO := true;
  FCodUsuario := Value;
end;

procedure TInsereMovValoresCRM.SetCodUsuarioAprovaDesc(const Value: String);
begin
  BFCODUSUARIOAPROVADESC := true;
  FCodUsuarioAprovaDesc := Value;
end;

procedure TInsereMovValoresCRM.SetCodVen1(const Value: String);
begin
  BFCODVEN1 := true;
  FCodVen1 := Value;
end;

procedure TInsereMovValoresCRM.SetCodVen2(const Value: String);
begin
  BFCODVEN2 := true;
  FCodVen2 := Value;
end;

procedure TInsereMovValoresCRM.SetCodVen3(const Value: String);
begin
  BFCODVEN3 := true;
  FCodVen3 := Value;
end;

procedure TInsereMovValoresCRM.SetCodVen4(const Value: String);
begin
  BFCODVEN4 := true;
  FCodVen4 := Value;
end;

procedure TInsereMovValoresCRM.SetCodViaTransporte(const Value: String);
begin
  BFCODVIATRANSPORTE := true;
  FCodViaTransporte := Value;
end;

procedure TInsereMovValoresCRM.SetComissaoRepres(const Value: Extended);
begin
  BFCOMISSAOREPRES := true;
  FComissaoRepres := Value;
end;

procedure TInsereMovValoresCRM.SetContabilizadoPorTotal(const Value: Integer);
begin
  BFCONTABILIZADOPORTOTAL := true;
  FContabilizadoPorTotal := Value;
end;

procedure TInsereMovValoresCRM.SetContOrcamentoAntigo(const Value: Integer);
begin
  BFCONTORCAMENTOANTIGO := true;
  FContOrcamentoAntigo := Value;
end;

procedure TInsereMovValoresCRM.SetCro(const Value: Integer);
begin
  BFCRO := true;
  FCro := Value;
end;

procedure TInsereMovValoresCRM.SetDataBaseMov(const Value: TDateTime);
begin
  BFDATABASEMOV := true;
  FDataBaseMov := Value;
end;

procedure TInsereMovValoresCRM.SetDataCancelamentoMov(const Value: TDateTime);
begin
  BFDATACANCELAMENTOMOV := true;
  FDataCancelamentoMov := Value;
end;

procedure TInsereMovValoresCRM.SetDataContabilizacao(const Value: TDateTime);
begin
  BFDATACONTABILIZACAO := true;
  FDataContabilizacao := Value;
end;

procedure TInsereMovValoresCRM.SetDataCriacao(const Value: TDateTime);
begin
  BFDATACRIACAO := true;
  FDataCriacao := Value;
end;

procedure TInsereMovValoresCRM.SetDataDeducao(const Value: TDateTime);
begin
  BFDATADEDUCAO := true;
  FDataDeducao := Value;
end;

procedure TInsereMovValoresCRM.SetDataEmissao(const Value: TDateTime);
begin
  BFDATAEMISSAO := true;
  FDataEmissao := Value;
end;

procedure TInsereMovValoresCRM.SetDataEntrega(const Value: TDateTime);
begin
  BFDATAENTREGA := true;
  FDataEntrega := Value;
end;

procedure TInsereMovValoresCRM.SetDataExtra1(const Value: TDateTime);
begin
  BFDATAEXTRA1 := true;
  FDataExtra1 := Value;
end;

procedure TInsereMovValoresCRM.SetDataExtra2(const Value: TDateTime);
begin
  BFDATAEXTRA2 := true;
  FDataExtra2 := Value;
end;

procedure TInsereMovValoresCRM.SetDataFechamento(const Value: TDateTime);
begin
  BFDATAFECHAMENTO := true;
  FDataFechamento := Value;
end;

procedure TInsereMovValoresCRM.SetDataLancamento(const Value: TDateTime);
begin
  BFDATALANCAMENTO := true;
  FDataLancamento := Value;
end;

procedure TInsereMovValoresCRM.SetDataMovimento(const Value: TDateTime);
begin
  BFDATAMOVIMENTO := true;
  FDataMovimento := Value;
end;

procedure TInsereMovValoresCRM.SetDataProcessamento(const Value: TDateTime);
begin
  BFDATAPROCESSAMENTO := true;
  FDataProcessamento := Value;
end;

procedure TInsereMovValoresCRM.SetDataProgramacao(const Value: TDateTime);
begin
  BFDATAPROGRAMACAO := true;
  FDataProgramacao := Value;
end;

procedure TInsereMovValoresCRM.SetDataProgramacaoAnt(const Value: TDateTime);
begin
  BFDATAPROGRAMACAOANT := true;
  FDataProgramacaoAnt := Value;
end;

procedure TInsereMovValoresCRM.SetDataRetorno(const Value: TDateTime);
begin
  BFDATARETORNO := true;
  FDataRetorno := Value;
end;

procedure TInsereMovValoresCRM.SetDataSaida(const Value: TDateTime);
begin
  BFDATASAIDA := true;
  FDataSaida := Value;
end;

procedure TInsereMovValoresCRM.SetDeducaoIrrf(const Value: Extended);
begin
  BFDEDUCAOIRRF := true;
  FDeducaoIrrf := Value;
end;

procedure TInsereMovValoresCRM.SetDistancia(const Value: Integer);
begin
  BFDISTANCIA := true;
  FDistancia := Value;
end;

procedure TInsereMovValoresCRM.SetDocImpresso(const Value: Integer);
begin
  BFDOCIMPRESSO := true;
  FDocImpresso := Value;
end;

procedure TInsereMovValoresCRM.SetDthEntrega(const Value: TDateTime);
begin
  BFDTHENTREGA := true;
  FDthEntrega := Value;
end;

procedure TInsereMovValoresCRM.SetEmiteBoleta(const Value: String);
begin
  BFEMITEBOLETA := true;
  FEmiteBoleta := Value;
end;

procedure TInsereMovValoresCRM.SetEspecie(const Value: String);
begin
  BFESPECIE := true;
  FEspecie := Value;
end;

procedure TInsereMovValoresCRM.SetExtenporaneo(const Value: Integer);
begin
  BFEXTENPORANEO := true;
  FExtenporaneo := Value;
end;

procedure TInsereMovValoresCRM.SetFase(const Value: String);
begin
  BFFASE := true;
  FFase := Value;
end;

procedure TInsereMovValoresCRM.SetFatImpressa(const Value: Integer);
begin
  BFFATIMPRESSA := true;
  FFatImpressa := Value;
end;

procedure TInsereMovValoresCRM.SetFlagAgrupadoFluxus(const Value: Integer);
begin
  BFFLAGAGRUPADOFLUXUS := true;
  FFlagAgrupadoFluxus := Value;
end;

procedure TInsereMovValoresCRM.SetFlagEfeitoSaldo(const Value: Integer);
begin
  BFFLAGEFEITOSALDO := true;
  FFlagEfeitoSaldo := Value;
end;

procedure TInsereMovValoresCRM.SetFlagExporFazenda(const Value: Integer);
begin
  BFFLAGEXPORFAZENDA := true;
  FFlagExporFazenda := Value;
end;

procedure TInsereMovValoresCRM.SetFlagExporFisc(const Value: Integer);
begin
  BFFLAGEXPORFISC := true;
  FFlagExporFisc := Value;
end;

procedure TInsereMovValoresCRM.SetFlagExportacao(const Value: Integer);
begin
  BFFLAGEXPORTACAO := true;
  FFlagExportacao := Value;
end;

procedure TInsereMovValoresCRM.SetFlagImpressaoFat(const Value: String);
begin
  BFFLAGIMPRESSAOFAT := true;
  FFlagImpressaoFat := Value;
end;

procedure TInsereMovValoresCRM.SetFlagProcessado(const Value: Integer);
begin
  BFFLAGPROCESSADO := true;
  FFlagProcessado := Value;
end;

procedure TInsereMovValoresCRM.SetFormaCalculo(const Value: String);
begin
  BFFORMACALCULO := true;
  FFormaCalculo := Value;
end;

procedure TInsereMovValoresCRM.SetFreteCifouFob(const Value: Integer);
begin
  BFFRETECIFOUFOB := true;
  FFreteCifouFob := Value;
end;

procedure TInsereMovValoresCRM.SetGeradoPorContaTrabalho(const Value: Integer);
begin
  BFGERADOPORCONTATRABALHO := true;
  FGeradoPorContaTrabalho := Value;
end;

procedure TInsereMovValoresCRM.SetGeradoPorLote(const Value: Integer);
begin
  BFGERADOPORLOTE := true;
  FGeradoPorLote := Value;
end;

procedure TInsereMovValoresCRM.SetGerouContaTrabalho(const Value: Integer);
begin
  BFGEROUCONTATRABALHO := true;
  FGerouContaTrabalho := Value;
end;

procedure TInsereMovValoresCRM.SetGerouFatura(const Value: Integer);
begin
  BFGEROUFATURA := true;
  FGerouFatura := Value;
end;

procedure TInsereMovValoresCRM.SetGrupoTensao(const Value: String);
begin
  BFGRUPOTENSAO := true;
  FGrupoTensao := Value;
end;

procedure TInsereMovValoresCRM.SetHorarioEmissao(const Value: TDateTime);
begin
  BFHORARIOEMISSAO := true;
  FHorarioEmissao := Value;
end;

procedure TInsereMovValoresCRM.SetHoraSaida(const Value: TDateTime);
begin
  BFHORASAIDA := true;
  FHoraSaida := Value;
end;

procedure TInsereMovValoresCRM.SetHorUltimaAlteracao(const Value: TDateTime);
begin
  BFHORULTIMAALTERACAO := true;
  FHorUltimaAlteracao := Value;
end;

procedure TInsereMovValoresCRM.SetIdaIdf(const Value: Integer);
begin
  BFIDAIDF := true;
  FIdaIdf := Value;
end;

procedure TInsereMovValoresCRM.SetIdCeiCfo(const Value: Integer);
begin
  BFIDCEICFO := true;
  FIdCeiCfo := Value;
end;

procedure TInsereMovValoresCRM.SetIdClassMov(const Value: Integer);
begin
  BFIDCLASSMOV := true;
  FIdClassMov := Value;
end;

procedure TInsereMovValoresCRM.SetIdContatoCobranca(const Value: Integer);
begin
  BFIDCONTATOCOBRANCA := true;
  FIdContatoCobranca := Value;
end;

procedure TInsereMovValoresCRM.SetIdContatoEntrega(const Value: Integer);
begin
  BFIDCONTATOENTREGA := true;
  FIdContatoEntrega := Value;
end;

procedure TInsereMovValoresCRM.SetIdIntegracao(const Value: String);
begin
  BFIDINTEGRACAO := true;
  FIdIntegracao := Value;
end;

procedure TInsereMovValoresCRM.SetIdLot(const Value: Integer);
begin
  BFIDLOT := true;
  FIdLot := Value;
end;

procedure TInsereMovValoresCRM.SetIdLoteProcesso(const Value: Integer);
begin
  BFIDLOTEPROCESSO := true;
  FIdLoteProcesso := Value;
end;

procedure TInsereMovValoresCRM.SetIdLoteProcessoRefat(const Value: Integer);
begin
  BFIDLOTEPROCESSOREFAT := true;
  FIdLoteProcessoRefat := Value;
end;

procedure TInsereMovValoresCRM.SetIdMov(const Value: Integer);
begin
  BFIDMOV := true;
  FIdMov := Value;
end;

procedure TInsereMovValoresCRM.SetIdMovCfo(const Value: Integer);
begin
  BFIDMOVCFO := true;
  FIdMovCfo := Value;
end;

procedure TInsereMovValoresCRM.SetIdMovCtrc(const Value: Integer);
begin
  BFIDMOVCTRC := true;
  FIdMovCtrc := Value;
end;

procedure TInsereMovValoresCRM.SetIdMovLctFluxus(const Value: Integer);
begin
  BFIDMOVLCTFLUXUS := true;
  FIdMovLctFluxus := Value;
end;

procedure TInsereMovValoresCRM.SetIdMovPedDesdobrado(const Value: Integer);
begin
  BFIDMOVPEDDESDOBRADO := true;
  FIdMovPedDesdobrado := Value;
end;

procedure TInsereMovValoresCRM.SetIdMovRelac(const Value: Integer);
begin
  BFIDMOVRELAC := true;
  FIdMovRelac := Value;
end;

procedure TInsereMovValoresCRM.SetIdNat(const Value: Integer);
begin
  BFIDNAT := true;
  FIdNat := Value;
end;

procedure TInsereMovValoresCRM.SetIdNat2(const Value: Integer);
begin
  BFIDNAT2 := true;
  FIdNat2 := Value;
end;

procedure TInsereMovValoresCRM.SetIdObjOf(const Value: String);
begin
  BFIDOBJOF := true;
  FIdObjOf := Value;
end;

procedure TInsereMovValoresCRM.SetIdPrj(const Value: Integer);
begin
  BFIDPRJ := true;
  FIdPrj := Value;
end;

procedure TInsereMovValoresCRM.SetIdReducaoz(const Value: Integer);
begin
  BFIDREDUCAOZ := true;
  FIdReducaoz := Value;
end;

procedure TInsereMovValoresCRM.SetIdSaldoEstoque(const Value: Integer);
begin
  BFIDSALDOESTOQUE := true;
  FIdSaldoEstoque := Value;
end;

procedure TInsereMovValoresCRM.SetIndusoObj(const Value: Extended);
begin
  BFINDUSOOBJ := true;
  FIndusoObj := Value;
end;

procedure TInsereMovValoresCRM.SetInsSemOutraEmpresa(const Value: Extended);
begin
  BFINSSEMOUTRAEMPRESA := true;
  FInsSemOutraEmpresa := Value;
end;

procedure TInsereMovValoresCRM.SetIntegraAplicacao(const Value: String);
begin
  BFINTEGRAAPLICACAO := true;
  FIntegraAplicacao := Value;
end;

procedure TInsereMovValoresCRM.SetIntegradoAutomacao(const Value: Integer);
begin
  BFINTEGRADOAUTOMACAO := true;
  FIntegradoAutomacao := Value;
end;

procedure TInsereMovValoresCRM.SetIntegradoBonum(const Value: Integer);
begin
  BFINTEGRADOBONUM := true;
  FIntegradoBonum := Value;
end;

procedure TInsereMovValoresCRM.SetItensAgrupados(const Value: Integer);
begin
  BFITENSAGRUPADOS := true;
  FItensAgrupados := Value;
end;

procedure TInsereMovValoresCRM.SetMarca(const Value: String);
begin
  BFMARCA := true;
  FMarca := Value;
end;

procedure TInsereMovValoresCRM.SetMovImpresso(const Value: Integer);
begin
  BFMOVIMPRESSO := true;
  FMovImpresso := Value;
end;

procedure TInsereMovValoresCRM.SetNaoNumerado(const Value: String);
begin
  BFNAONUMERADO := true;
  FNaoNumerado := Value;
end;

procedure TInsereMovValoresCRM.SetNaturezaVolumes(const Value: String);
begin
  BFNATUREZAVOLUMES := true;
  FNaturezaVolumes := Value;
end;

procedure TInsereMovValoresCRM.SetNOrdem(const Value: String);
begin
  BFNORDEM := true;
  FNOrdem := Value;
end;

procedure TInsereMovValoresCRM.SetNSeqDataFechamento(const Value: Integer);
begin
  BFNSEQDATAFECHAMENTO := true;
  FNSeqDataFechamento := Value;
end;

procedure TInsereMovValoresCRM.SetNumero(const Value: Integer);
begin
  BFNUMERO := true;
  FNumero := Value;
end;

procedure TInsereMovValoresCRM.SetNumeroCaixa(const Value: Integer);
begin
  BFNUMEROCAIXA := true;
  FNumeroCaixa := Value;
end;

procedure TInsereMovValoresCRM.SetNumeroCupom(const Value: Integer);
begin
  BFNUMEROCUPOM := true;
  FNumeroCupom := Value;
end;

procedure TInsereMovValoresCRM.SetNumeroLctAberto(const Value: Integer);
begin
  BFNUMEROLCTABERTO := true;
  FNumeroLctAberto := Value;
end;

procedure TInsereMovValoresCRM.SetNumeroLctGerado(const Value: Integer);
begin
  BFNUMEROLCTGERADO := true;
  FNumeroLctGerado := Value;
end;

procedure TInsereMovValoresCRM.SetNumeroMov(const Value: String);
begin
  BFNUMEROMOV := true;
  FNumeroMov := Value
end;

procedure TInsereMovValoresCRM.SetNumeroRecibo(const Value: String);
begin
  BFNUMERORECIBO := true;
  FNumeroRecibo := Value;
end;

procedure TInsereMovValoresCRM.SetNumeroTributos(const Value: Integer);
begin
  BFNUMEROTRIBUTOS := true;
  FNumeroTributos := Value;
end;

procedure TInsereMovValoresCRM.SetObservacao(const Value: String);
begin
  BFOBSERVACAO := true;
  FObservacao := Value;
end;

procedure TInsereMovValoresCRM.SetOcAutonomo(const Value: Integer);
begin
  BFOCAUTONOMO := true;
  FOcAutonomo := Value;
end;

procedure TInsereMovValoresCRM.SetPercBaseInssEmpregado(const Value: Extended);
begin
  BFPERCBASEINSSEMPREGADO := true;
  FPercBaseInssEmpregado := Value;
end;

procedure TInsereMovValoresCRM.SetPercComissao(const Value: Extended);
begin
  BFPERCCOMISSAO := true;
  FPercComissao := Value;
end;

procedure TInsereMovValoresCRM.SetPercComissaoVen2(const Value: Extended);
begin
  BFPERCCOMISSAOVEN2 := true;
  FPercComissaoVen2 := Value;
end;

procedure TInsereMovValoresCRM.SetPercentBaseInss(const Value: Extended);
begin
  BFPERCENTBASEINSS := true;
  FPercentBaseInss := Value;
end;

procedure TInsereMovValoresCRM.SetPercentualDesc(const Value: Extended);
begin
  BFPERCENTUALDESC := true;
  FPercentualDesc := Value;
end;

procedure TInsereMovValoresCRM.SetPercentualDesp(const Value: Extended);
begin
  BFPERCENTUALDESP := true;
  FPercentualDesp := Value;
end;

procedure TInsereMovValoresCRM.SetPercentualExtra1(const Value: Extended);
begin
  BFPERCENTUALEXTRA1 := true;
  FPercentualExtra1 := Value;
end;

procedure TInsereMovValoresCRM.SetPercentualExtra2(const Value: Extended);
begin
  BFPERCENTUALEXTRA2 := true;
  FPercentualExtra2 := Value;
end;

procedure TInsereMovValoresCRM.SetPercentualFrete(const Value: Extended);
begin
  BFPERCENTUALFRETE := true;
  FPercentualFrete := Value;
end;

procedure TInsereMovValoresCRM.SetPercentualSeguro(const Value: Extended);
begin
  BFPERCENTUALSEGURO := true;
  FPercentualSeguro := Value;
end;

procedure TInsereMovValoresCRM.SetPesoBruto(const Value: Extended);
begin
  BFPESOBRUTO := true;
  FPesoBruto := Value;
end;

procedure TInsereMovValoresCRM.SetPesoLiquido(const Value: Extended);
begin
  BFPESOLIQUIDO := true;
  FPesoLiquido := Value;
end;

procedure TInsereMovValoresCRM.SetPlaca(const Value: String);
begin
  BFPLACA := true;
  FPlaca := Value;
end;

procedure TInsereMovValoresCRM.SetPontoVenda(const Value: String);
begin
  BFPONTOVENDA := true;
  FPontoVenda := Value;
end;

procedure TInsereMovValoresCRM.SetPrazoEntrega(const Value: Integer);
begin
  BFPRAZOENTREGA := true;
  FPrazoEntrega := Value;
end;

procedure TInsereMovValoresCRM.SetQuantidade(const Value: Integer);
begin
  BFQUANTIDADE := true;
  FQuantidade := Value;
end;

procedure TInsereMovValoresCRM.SetRateioCCustoDepto(const Value: Extended);
begin
  BFRATEIOCCUSTODEPTO := true;
  FRateioCCustoDepto := Value;
end;

procedure TInsereMovValoresCRM.SetReciboNfeNumero(const Value: String);
begin
  BFRECIBONFENUMERO := true;
  FReciboNfeNumero := Value;
end;

procedure TInsereMovValoresCRM.SetReciboNfeSerie(const Value: String);
begin
  BFRECIBONFESERIE := true;
  FReciboNfeSerie := Value;
end;

procedure TInsereMovValoresCRM.SetReciboNfeSituacao(const Value: Integer);
begin
  BFRECIBONFESITUACAO := true;
  FReciboNfeSituacao := Value;
end;

procedure TInsereMovValoresCRM.SetReciboNfeStatus(const Value: String);
begin
  BFRECIBONFESTATUS := true;
  FReciboNfeStatus := Value;
end;

procedure TInsereMovValoresCRM.SetReciboNfeTipo(const Value: Integer);
begin
  BFRECIBONFETIPO := true;
  FReciboNfeTipo := Value;
end;

procedure TInsereMovValoresCRM.SetSegundoNumero(const Value: String);
begin
  BFSEGUNDONUMERO := true;
  FSegundoNumero := Value;
end;

procedure TInsereMovValoresCRM.SetSeqDiario(const Value: String);
begin
  BFSEQDIARIO := true;
  FSeqDiario := Value;
end;

procedure TInsereMovValoresCRM.SetSeqDiarioEstorno(const Value: String);
begin
  BFSEQDIARIOESTORNO := true;
  FSeqDiarioEstorno := Value;
end;

procedure TInsereMovValoresCRM.SetSequencialEstoque(const Value: Integer);
begin
  BFSEQUENCIALESTOQUE := true;
  FSequencialEstoque := Value;
end;

procedure TInsereMovValoresCRM.SetSerie(const Value: String);
begin
  BFSERIE := true;
  FSerie := Value;
end;

procedure TInsereMovValoresCRM.SetSetarNumeroMov(const Value: Boolean);
begin
  FSetarNumeroMov := Value;
end;

procedure TInsereMovValoresCRM.SetStatus(const Value: String);
begin
  BFSTATUS := true;
  FStatus := Value;
end;

procedure TInsereMovValoresCRM.SetStatusAnterior(const Value: String);
begin
  BFSTATUSANTERIOR := true;
  FStatusAnterior := Value;
end;

procedure TInsereMovValoresCRM.SetStatusCheque(const Value: Integer);
begin
  BFSTATUSCHEQUE := true;
  FStatusCheque := Value;
end;

procedure TInsereMovValoresCRM.SetStatusExportCont(const Value: Integer);
begin
  BFSTATUSEXPORTCONT := true;
  FStatusExportCont := Value;
end;

procedure TInsereMovValoresCRM.SetStatusLiberacao(const Value: Integer);
begin
  BFSTATUSLIBERACAO := true;
  FStatusLiberacao := Value;
end;

procedure TInsereMovValoresCRM.SetStatusSeparacao(const Value: String);
begin
  BFSTATUSSEPARACAO := true;
  FStatusSeparacao := Value;
end;

procedure TInsereMovValoresCRM.SetStsCompras(const Value: String);
begin
  BFSTSCOMPRAS := true;
  FStsCompras := Value;
end;

procedure TInsereMovValoresCRM.SetStsEmail(const Value: Integer);
begin
  BFSTSEMAIL := true;
  FStsEmail := Value;
end;

procedure TInsereMovValoresCRM.SetSubSerie(const Value: String);
begin
  BFSUBSERIE := true;
  FSubSerie := Value;
end;

procedure TInsereMovValoresCRM.SetTipo(const Value: String);
begin
  BFTIPO := true;
  FTipo := Value;
end;

procedure TInsereMovValoresCRM.SetTipoAssinante(const Value: String);
begin
  BFTIPOASSINANTE := true;
  FTipoAssinante := Value;
end;

procedure TInsereMovValoresCRM.SetTipoConsumo(const Value: Integer);
begin
  BFTIPOCONSUMO := true;
  FTipoConsumo := Value;
end;

procedure TInsereMovValoresCRM.SetTipoUtilizacao(const Value: String);
begin
  BFTIPOUTILIZACAO := true;
  FTipoUtilizacao := Value;
end;

procedure TInsereMovValoresCRM.SetUnCalculo(const Value: String);
begin
  BFUNCALCULO := true;
  FUnCalculo := Value;
end;

procedure TInsereMovValoresCRM.SetUsaDespFinanc(const Value: Integer);
begin
  BFUSADESPFINANC := true;
  FUsaDespFinanc := Value;
end;

procedure TInsereMovValoresCRM.SetUsaRateioValorFin(const Value: Integer);
begin
  BFUSARATEIOVALORFIN := true;
  FUsaRateioValorFin := Value;
end;

procedure TInsereMovValoresCRM.SetUsuarioCriacao(const Value: String);
begin
  BFUSUARIOCRIACAO := true;
  FUsuarioCriacao := Value;
end;

procedure TInsereMovValoresCRM.SetValorAdiantamento(const Value: Extended);
begin
  BFVALORADIANTAMENTO := true;
  FValorAdiantamento := Value;
end;

procedure TInsereMovValoresCRM.SetValorBruto(const Value: Extended);
begin
  BFVALORBRUTO := true;
  FValorBruto := Value;
end;

procedure TInsereMovValoresCRM.SetValorBrutoInterno(const Value: Extended);
begin
  BFVALORBRUTOINTERNO := true;
  FValorBrutoInterno := Value;
end;

procedure TInsereMovValoresCRM.SetValorBrutoOrig(const Value: Extended);
begin
  BFVALORBRUTOORIG := true;
  FValorBrutoOrig := Value;
end;

procedure TInsereMovValoresCRM.SetValorCtrCaratear(const Value: Extended);
begin
  BFVALORCTRCARATEAR := true;
  FValorCtrCaratear := Value;
end;

procedure TInsereMovValoresCRM.SetValorDesc(const Value: Extended);
begin
  BFVALORDESC := true;
  FValorDesc := Value;
end;

procedure TInsereMovValoresCRM.SetValorDescCondicional(const Value: Extended);
begin
  BFVALORDESCCONDICIONAL := true;
  FValorDescCondicional := Value;
end;

procedure TInsereMovValoresCRM.SetValorDesp(const Value: Extended);
begin
  BFVALORDESP := true;
  FValorDesp := Value;
end;

procedure TInsereMovValoresCRM.SetValorDespCondicional(const Value: Extended);
begin
  BFVALORDESPCONDICIONAL := true;
  FValorDespCondicional := Value;
end;

procedure TInsereMovValoresCRM.SetValorExtra1(const Value: Extended);
begin
  BFVALOREXTRA1 := true;
  FValorExtra1 := Value;
end;

procedure TInsereMovValoresCRM.SetValorExtra2(const Value: Extended);
begin
  BFVALOREXTRA2 := true;
  FValorExtra2 := Value;
end;

procedure TInsereMovValoresCRM.SetValorFrete(const Value: Extended);
begin
  BFVALORFRETE := true;
  FValorFrete := Value;
end;

procedure TInsereMovValoresCRM.SetValorFreteCtrc(const Value: Extended);
begin
  BFVALORFRETECTRC := true;
  FValorFreteCtrc := Value;
end;

procedure TInsereMovValoresCRM.SetValorLiquido(const Value: Extended);
begin
  BFVALORLIQUIDO := true;
  FValorLiquido := Value;
end;

procedure TInsereMovValoresCRM.SetValorLiquidoOrig(const Value: Extended);
begin
  BFVALORLIQUIDOORIG := true;
  FValorLiquidoOrig := Value;
end;

procedure TInsereMovValoresCRM.SetValorMercadorias(const Value: Extended);
begin
  BFVALORMERCADORIAS := true;
  FValorMercadorias := Value;
end;

procedure TInsereMovValoresCRM.SetValorOutros(const Value: Extended);
begin
  BFVALOROUTROS := true;
  FValorOutros := Value;
end;

procedure TInsereMovValoresCRM.SetValorOutrosOrig(const Value: Extended);
begin
  BFVALOROUTROSORIG := true;
  FValorOutrosOrig := Value;
end;

procedure TInsereMovValoresCRM.SetValorRateioLan(const Value: Extended);
begin
  BFVALORRATEIOLAN := true;
  FValorRateioLan := Value;
end;

procedure TInsereMovValoresCRM.SetValorRateioLanOrig(const Value: Extended);
begin
  BFVALORRATEIOLANORIG := true;
  FValorRateioLanOrig := Value;
end;

procedure TInsereMovValoresCRM.SetValorRecebido(const Value: Extended);
begin
  BFVALORRECEBIDO := true;
  FValorRecebido := Value;
end;

procedure TInsereMovValoresCRM.SetValorSeguro(const Value: Extended);
begin
  BFVALORSEGURO := true;
  FValorSeguro := Value;
end;

procedure TInsereMovValoresCRM.SetValorServico(const Value: Extended);
begin
  BFVALORSERVICO := true;
  FValorServico := Value;
end;

procedure TInsereMovValoresCRM.SetViadeTransporte(const Value: String);
begin
  BFVIADETRANSPORTE := true;
  FViadeTransporte := Value;
end;

procedure TInsereMovValoresCRM.SetVinculadoEstoqueFl(const Value: Integer);
begin
  BFVINCULADOESTOQUEFL := true;
  FVinculadoEstoqueFl := Value;
end;

procedure TInsereMovValoresCRM.SetVlrDespacho(const Value: Extended);
begin
  BFVLRDESPACHO := true;
  FVlrDespacho := Value;
end;

procedure TInsereMovValoresCRM.SetVlrFreteOutros(const Value: Extended);
begin
  BFVLRFRETEOUTROS := true;
  FVlrFreteOutros := Value;
end;

procedure TInsereMovValoresCRM.SetVlrPedagio(const Value: Extended);
begin
  BFVLRPEDAGIO := true;
  FVlrPedagio := Value;
end;

procedure TInsereMovValoresCRM.SetVlrSecCat(const Value: Extended);
begin
  BFVLRSECCAT := true;
  FVlrSecCat := Value;
end;

procedure TInsereMovValoresCRM.SetVolumes(const Value: String);
begin
  BFVOLUMES := true;
  FVolumes := Value;
end;

procedure TInsereMovValoresCRM.SetVrBaseInssOutraEmpresa(const Value: Extended);
begin
  BFVRBASEINSSOUTRAEMPRESA := true;
  FVrBaseInssOutraEmpresa := Value;
end;
{$ENDREGION Propriedades InsereMovValoresCRM}

end.
