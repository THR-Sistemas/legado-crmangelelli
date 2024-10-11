object dmMovFatura: TdmMovFatura
  OldCreateOrder = False
  Height = 350
  Width = 795
  object cdsMov: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'COLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspMov'
    BeforePost = cdsMovBeforePost
    AfterScroll = cdsMovAfterScroll
    OnNewRecord = cdsMovNewRecord
    Left = 32
    Top = 24
    object cdsMovIDMOV: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsMovCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsMovCODFILIAL: TSmallintField
      Tag = 1
      DisplayLabel = 'Filial'
      FieldName = 'CODFILIAL'
    end
    object cdsMovDATAEMISSAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
    end
    object cdsMovCODTMV: TStringField
      Tag = 1
      DisplayLabel = 'Tipo Mov.'
      FieldName = 'CODTMV'
      Size = 10
    end
    object cdsMovCODLOC: TStringField
      Tag = 1
      DisplayLabel = 'Local'
      FieldName = 'CODLOC'
      Size = 15
    end
    object cdsMovNUMEROMOV: TStringField
      Tag = 1
      DisplayLabel = 'N'#176' do Movimento'
      FieldName = 'NUMEROMOV'
      Size = 35
    end
    object cdsMovSERIE: TStringField
      Tag = 1
      DisplayLabel = 'S'#233'rie'
      FieldName = 'SERIE'
      Size = 8
    end
    object cdsMovDATACRIACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Cria'#231#227'o'
      FieldName = 'DATACRIACAO'
    end
    object cdsMovINTEGRAAPLICACAO: TStringField
      Tag = 1
      FieldName = 'INTEGRAAPLICACAO'
      Required = True
      FixedChar = True
      Size = 1
    end
    object cdsMovTIPO: TStringField
      Tag = 1
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      Size = 1
    end
    object cdsMovSTATUS: TStringField
      Tag = 1
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Size = 1
    end
    object cdsMovDATASAIDA: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Sa'#237'da'
      FieldName = 'DATASAIDA'
    end
    object cdsMovDATAMOVIMENTO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Movimento'
      FieldName = 'DATAMOVIMENTO'
    end
    object cdsMovCODUSUARIO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CODUSUARIO'
    end
    object cdsMovOBSERVACAO: TStringField
      Tag = 1
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OBSERVACAO'
      Size = 60
    end
    object cdsMovDATACANCELAMENTOMOV: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Cancelamento'
      FieldName = 'DATACANCELAMENTOMOV'
    end
    object cdsMovCODCFO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Fornecedor'
      FieldName = 'CODCFO'
      Size = 25
    end
    object cdsMovCODCOLCFO: TSmallintField
      FieldName = 'CODCOLCFO'
    end
    object cdsMovFRETECIFOUFOB: TSmallintField
      Tag = 1
      DisplayLabel = 'Frete'
      FieldName = 'FRETECIFOUFOB'
    end
    object cdsMovVALORBRUTO: TFMTBCDField
      Tag = 1
      Alignment = taLeftJustify
      DisplayLabel = 'Valor Bruto'
      FieldName = 'VALORBRUTO'
      DisplayFormat = ' #,##0.0000'
      Precision = 15
      Size = 4
    end
    object cdsMovVALOROUTROS: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor Outros'
      FieldName = 'VALOROUTROS'
      DisplayFormat = ' #,##0.0000'
      Precision = 15
      Size = 4
    end
    object cdsMovVALORLIQUIDO: TFMTBCDField
      Tag = 1
      Alignment = taLeftJustify
      DisplayLabel = 'Valor L'#237'quido'
      FieldName = 'VALORLIQUIDO'
      DisplayFormat = ' #,##0.0000'
      currency = True
      Precision = 15
      Size = 4
    end
    object cdsMovCLIENTE: TStringField
      Tag = 1
      DisplayLabel = 'Fornecedor'
      FieldName = 'CLIENTE'
      ProviderFlags = []
      Size = 60
    end
    object cdsMovCPF: TStringField
      Tag = 1
      DisplayLabel = 'CNPJ/CPF'
      FieldName = 'CPF'
      ProviderFlags = []
    end
    object cdsMovCODMOEVALORLIQUIDO: TStringField
      FieldName = 'CODMOEVALORLIQUIDO'
      Size = 10
    end
    object cdsMovCODTRA: TStringField
      Tag = 1
      DisplayLabel = 'Transportadora'
      FieldName = 'CODTRA'
      Size = 5
    end
    object cdsMovCODCPG: TStringField
      Tag = 1
      DisplayLabel = 'Cond.Pagmto'
      FieldName = 'CODCPG'
      Size = 5
    end
    object cdsMovLOCALEST: TStringField
      FieldName = 'LOCALEST'
      ProviderFlags = []
      Size = 40
    end
    object cdsMovCONDPAG: TStringField
      FieldName = 'CONDPAG'
      ProviderFlags = []
      Size = 100
    end
    object cdsMovTRANSPORTADORA: TStringField
      FieldName = 'TRANSPORTADORA'
      ProviderFlags = []
      Size = 40
    end
    object cdsMovIDNAT: TIntegerField
      FieldName = 'IDNAT'
    end
    object cdsMovCODNAT: TStringField
      DisplayLabel = 'C'#243'd.Natureza'
      FieldName = 'CODNAT'
      ProviderFlags = []
    end
    object cdsMovNATUREZA: TStringField
      DisplayLabel = 'Natureza'
      FieldName = 'NATUREZA'
      ProviderFlags = []
      Size = 50
    end
    object cdsMovVALORBRUTOINTERNO: TFMTBCDField
      FieldName = 'VALORBRUTOINTERNO'
      DisplayFormat = ' #,##0.0000'
      Precision = 15
      Size = 4
    end
    object cdsMovCODTB1FLX: TStringField
      FieldName = 'CODTB1FLX'
      Size = 25
    end
    object cdsMovPLANOFINANC: TStringField
      FieldName = 'PLANOFINANC'
      ProviderFlags = []
      Size = 40
    end
    object cdsMovCODCCUSTO: TStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object cdsMovCCUSTO: TStringField
      FieldName = 'CCUSTO'
      ProviderFlags = []
      Size = 60
    end
    object cdsMovUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
    end
    object cdsMovVALORFRETE: TFMTBCDField
      FieldName = 'VALORFRETE'
      DisplayFormat = ' #,##0.0000'
      Precision = 15
      Size = 4
    end
    object cdsMovVALORDESC: TFMTBCDField
      FieldName = 'VALORDESC'
      DisplayFormat = ' #,##0.0000'
      Precision = 15
      Size = 4
    end
    object cdsMovVALORDESP: TFMTBCDField
      FieldName = 'VALORDESP'
      DisplayFormat = ' #,##0.0000'
      Precision = 15
      Size = 4
    end
    object cdsMovVALORSEGURO: TFMTBCDField
      FieldName = 'VALORSEGURO'
      DisplayFormat = ' #,##0.0000'
      Precision = 15
      Size = 4
    end
    object cdsMovVALOREXTRA2: TFMTBCDField
      FieldName = 'VALOREXTRA2'
      DisplayFormat = ' #,##0.0000'
      Precision = 15
      Size = 4
    end
    object cdsMovCODMENDESCONTO: TStringField
      FieldName = 'CODMENDESCONTO'
      Size = 5
    end
    object cdsMovCODMENFRETE: TStringField
      FieldName = 'CODMENFRETE'
      Size = 5
    end
    object cdsMovCODMENDESPESA: TStringField
      FieldName = 'CODMENDESPESA'
      Size = 5
    end
    object cdsMovCODCOLCFOAUX: TSmallintField
      FieldName = 'CODCOLCFOAUX'
    end
    object cdsMovCODCFOAUX: TStringField
      FieldName = 'CODCFOAUX'
      Size = 25
    end
    object cdsMovDATAENTREGA: TSQLTimeStampField
      FieldName = 'DATAENTREGA'
    end
    object cdsMovVALORBRUTOORIG: TFMTBCDField
      FieldName = 'VALORBRUTOORIG'
      Precision = 15
      Size = 4
    end
    object cdsMovCODTB5FAT: TStringField
      FieldName = 'CODTB5FAT'
      Size = 10
    end
    object cdsMovROMANEIO: TStringField
      FieldName = 'ROMANEIO'
      Size = 100
    end
    object cdsMovPRAZOENTREGA: TIntegerField
      FieldName = 'PRAZOENTREGA'
    end
  end
  object dspMov: TDataSetProvider
    DataSet = sqlMov
    Options = [poPropogateChanges, poUseQuoteChar]
    UpdateMode = upWhereKeyOnly
    OnUpdateError = dspMovUpdateError
    Left = 32
    Top = 88
  end
  object dsMov: TDataSource
    DataSet = cdsMov
    Left = 104
    Top = 88
  end
  object sqlMov: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT  A.CODCOLIGADA, A.IDMOV, A.CODFILIAL, A.DATAEMISSAO, A.CO' +
      'DTMV,A.IDNAT,N.CODNAT,N.NOME NATUREZA,'#13#10'A.CODLOC,L.NOME LOCALEST' +
      ',A.NUMEROMOV, A.SERIE,A.DATACRIACAO,A.INTEGRAAPLICACAO, A.TIPO, ' +
      'A.STATUS, A.DATASAIDA,'#13#10'A.DATAMOVIMENTO, A.CODUSUARIO, A.OBSERVA' +
      'CAO,  A.DATACANCELAMENTOMOV,'#13#10'A.CODCFO, A.CODCOLCFO, A.FRETECIFO' +
      'UFOB, A.VALORBRUTO,A.VALORBRUTOORIG, A.VALOROUTROS, A.VALORLIQUI' +
      'DO,A.VALORBRUTOINTERNO,'#13#10'F.NOME CLIENTE,F.CGCCFO CPF,A.CODMOEVAL' +
      'ORLIQUIDO, A.CODTRA,T.NOME TRANSPORTADORA, A.CODCPG,C.NOME CONDP' +
      'AG,'#13#10'A.CODTB1FLX,FTB1.DESCRICAO PLANOFINANC,A.CODCCUSTO,GCCUSTO.' +
      'NOME CCUSTO,CODCOLCFOAUX, CODCFOAUX,DATAENTREGA,'#13#10'A.USUARIOCRIAC' +
      'AO,VALORFRETE,VALORDESC,VALORDESP,VALORSEGURO,VALOREXTRA2,CODMEN' +
      'DESCONTO,CODMENFRETE,CODMENDESPESA,'#13#10'A.CODTB5FAT, TTB5.DESCRICAO' +
      ' ROMANEIO, A.PRAZOENTREGA'#13#10'FROM TMOV A'#13#10'LEFT JOIN FCFO F ON F.CO' +
      'DCOLIGADA = A.CODCOLCFO AND F.CODCFO = A.CODCFO'#13#10'LEFT JOIN TLOC ' +
      'L ON L.CODLOC = A.CODLOC AND L.CODCOLIGADA = A.CODCOLIGADA AND L' +
      '.CODFILIAL = A.CODFILIAL'#13#10'LEFT JOIN TCPG C ON C.CODCPG = A.CODCP' +
      'G AND C.CODCOLIGADA = A.CODCOLIGADA'#13#10'LEFT JOIN TTRA T ON T.CODTR' +
      'A = A.CODTRA AND T.CODCOLIGADA = A.CODCOLIGADA'#13#10'LEFT JOIN DNATUR' +
      'EZA N ON N.IDNAT = A.IDNAT AND N.CODCOLIGADA = A.CODCOLIGADA '#13#10'L' +
      'EFT JOIN FTB1 ON FTB1.CODTB1FLX = A.CODTB1FLX AND FTB1.CODCOLIGA' +
      'DA = A.CODCOLIGADA'#13#10'LEFT JOIN GCCUSTO ON GCCUSTO.CODCCUSTO = A.C' +
      'ODCCUSTO AND GCCUSTO.CODCOLIGADA = A.CODCOLIGADA'#13#10'LEFT JOIN TMOV' +
      'COMPL CPL ON CPL.IDMOV = A.IDMOV AND CPL.CODCOLIGADA = A.CODCOLI' +
      'GADA'#13#10'LEFT JOIN TTB5 ON TTB5.CODCOLIGADA = A.CODCOLIGADA AND TTB' +
      '5.CODTB5FAT = A.CODTB5FAT'#13#10'WHERE A.CODCOLIGADA =:CODCOLIGADA'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 104
    Top = 24
    object sqlMovCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlMovIDMOV: TIntegerField
      DisplayLabel = 'Identificador'
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlMovCODFILIAL: TSmallintField
      DisplayLabel = 'Filial'
      FieldName = 'CODFILIAL'
    end
    object sqlMovDATAEMISSAO: TSQLTimeStampField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
    end
    object sqlMovCODTMV: TStringField
      DisplayLabel = 'Tipo Mov.'
      FieldName = 'CODTMV'
      Size = 10
    end
    object sqlMovCODLOC: TStringField
      DisplayLabel = 'Local'
      FieldName = 'CODLOC'
      Size = 15
    end
    object sqlMovNUMEROMOV: TStringField
      DisplayLabel = 'N'#176' do Movimento'
      FieldName = 'NUMEROMOV'
      Size = 35
    end
    object sqlMovSERIE: TStringField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'SERIE'
      Size = 8
    end
    object sqlMovDATACRIACAO: TSQLTimeStampField
      DisplayLabel = 'Data Cria'#231#227'o'
      FieldName = 'DATACRIACAO'
    end
    object sqlMovINTEGRAAPLICACAO: TStringField
      FieldName = 'INTEGRAAPLICACAO'
      Required = True
      FixedChar = True
      Size = 1
    end
    object sqlMovTIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      Size = 1
    end
    object sqlMovSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlMovDATASAIDA: TSQLTimeStampField
      DisplayLabel = 'Data Sa'#237'da'
      FieldName = 'DATASAIDA'
    end
    object sqlMovDATAMOVIMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Movimento'
      FieldName = 'DATAMOVIMENTO'
    end
    object sqlMovCODUSUARIO: TStringField
      DisplayLabel = 'C'#243'd.Usu'#225'rio'
      FieldName = 'CODUSUARIO'
    end
    object sqlMovOBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OBSERVACAO'
      Size = 60
    end
    object sqlMovDATACANCELAMENTOMOV: TSQLTimeStampField
      DisplayLabel = 'Data Cancelamento'
      FieldName = 'DATACANCELAMENTOMOV'
    end
    object sqlMovCODCFO: TStringField
      DisplayLabel = 'C'#243'd.Cliente'
      FieldName = 'CODCFO'
      Size = 25
    end
    object sqlMovCODCOLCFO: TSmallintField
      FieldName = 'CODCOLCFO'
    end
    object sqlMovFRETECIFOUFOB: TSmallintField
      DisplayLabel = 'Tipo Frete'
      FieldName = 'FRETECIFOUFOB'
    end
    object sqlMovVALORBRUTO: TFMTBCDField
      DisplayLabel = 'Valor Bruto'
      FieldName = 'VALORBRUTO'
      Precision = 15
      Size = 4
    end
    object sqlMovVALOROUTROS: TFMTBCDField
      DisplayLabel = 'Valor Outros'
      FieldName = 'VALOROUTROS'
      Precision = 15
      Size = 4
    end
    object sqlMovVALORLIQUIDO: TFMTBCDField
      DisplayLabel = 'Valor L'#237'quido'
      FieldName = 'VALORLIQUIDO'
      Precision = 15
      Size = 4
    end
    object sqlMovCLIENTE: TStringField
      DisplayLabel = 'Cliente'
      FieldName = 'CLIENTE'
      ProviderFlags = []
      Size = 60
    end
    object sqlMovCPF: TStringField
      DisplayLabel = 'CNPJ/CPF'
      FieldName = 'CPF'
      ProviderFlags = []
    end
    object sqlMovCODMOEVALORLIQUIDO: TStringField
      FieldName = 'CODMOEVALORLIQUIDO'
      Size = 10
    end
    object sqlMovCODTRA: TStringField
      DisplayLabel = 'Transportadora'
      FieldName = 'CODTRA'
      Size = 5
    end
    object sqlMovCODCPG: TStringField
      DisplayLabel = 'Cond.Pagamento'
      FieldName = 'CODCPG'
      Size = 5
    end
    object sqlMovLOCALEST: TStringField
      FieldName = 'LOCALEST'
      ProviderFlags = []
      Size = 40
    end
    object sqlMovCONDPAG: TStringField
      FieldName = 'CONDPAG'
      ProviderFlags = []
      Size = 100
    end
    object sqlMovTRANSPORTADORA: TStringField
      FieldName = 'TRANSPORTADORA'
      ProviderFlags = []
      Size = 40
    end
    object sqlMovIDNAT: TIntegerField
      FieldName = 'IDNAT'
    end
    object sqlMovCODNAT: TStringField
      FieldName = 'CODNAT'
      ProviderFlags = []
    end
    object sqlMovNATUREZA: TStringField
      FieldName = 'NATUREZA'
      ProviderFlags = []
      Size = 50
    end
    object sqlMovVALORBRUTOINTERNO: TFMTBCDField
      FieldName = 'VALORBRUTOINTERNO'
      Precision = 15
      Size = 4
    end
    object sqlMovCODTB1FLX: TStringField
      FieldName = 'CODTB1FLX'
      Size = 25
    end
    object sqlMovPLANOFINANC: TStringField
      FieldName = 'PLANOFINANC'
      ProviderFlags = []
      Size = 40
    end
    object sqlMovCODCCUSTO: TStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object sqlMovCCUSTO: TStringField
      FieldName = 'CCUSTO'
      ProviderFlags = []
      Size = 60
    end
    object sqlMovUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
    end
    object sqlMovVALORFRETE: TFMTBCDField
      FieldName = 'VALORFRETE'
      Precision = 15
      Size = 4
    end
    object sqlMovVALORDESC: TFMTBCDField
      FieldName = 'VALORDESC'
      Precision = 15
      Size = 4
    end
    object sqlMovVALORDESP: TFMTBCDField
      FieldName = 'VALORDESP'
      Precision = 15
      Size = 4
    end
    object sqlMovVALORSEGURO: TFMTBCDField
      FieldName = 'VALORSEGURO'
      Precision = 15
      Size = 4
    end
    object sqlMovVALOREXTRA2: TFMTBCDField
      FieldName = 'VALOREXTRA2'
      Precision = 15
      Size = 4
    end
    object sqlMovCODMENDESCONTO: TStringField
      FieldName = 'CODMENDESCONTO'
      Size = 5
    end
    object sqlMovCODMENFRETE: TStringField
      FieldName = 'CODMENFRETE'
      Size = 5
    end
    object sqlMovCODMENDESPESA: TStringField
      FieldName = 'CODMENDESPESA'
      Size = 5
    end
    object sqlMovCODCOLCFOAUX: TSmallintField
      FieldName = 'CODCOLCFOAUX'
    end
    object sqlMovCODCFOAUX: TStringField
      FieldName = 'CODCFOAUX'
      Size = 25
    end
    object sqlMovDATAENTREGA: TSQLTimeStampField
      FieldName = 'DATAENTREGA'
    end
    object sqlMovVALORBRUTOORIG: TFMTBCDField
      FieldName = 'VALORBRUTOORIG'
      Precision = 15
      Size = 4
    end
    object sqlMovCODTB5FAT: TStringField
      FieldName = 'CODTB5FAT'
      Size = 10
    end
    object sqlMovROMANEIO: TStringField
      FieldName = 'ROMANEIO'
      Size = 100
    end
    object sqlMovPRAZOENTREGA: TIntegerField
      FieldName = 'PRAZOENTREGA'
    end
  end
  object cdsItmMov: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    ProviderName = 'dspItmMov'
    BeforePost = cdsItmMovBeforePost
    AfterScroll = cdsItmMovAfterScroll
    OnNewRecord = cdsItmMovNewRecord
    Left = 32
    Top = 152
    object cdsItmMovNSEQITMMOV: TIntegerField
      DisplayLabel = 'SEQ'
      FieldName = 'NSEQITMMOV'
      Required = True
    end
    object cdsItmMovSEL: TIntegerField
      DisplayLabel = '   '
      FieldKind = fkInternalCalc
      FieldName = 'SEL'
    end
    object cdsItmMovIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object cdsItmMovCODIGOPRD: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object cdsItmMovNOMEFANTASIA: TStringField
      DisplayLabel = 'Produto'
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object cdsItmMovPRECOUNITARIO: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Unit'#225'rio'
      FieldName = 'PRECOUNITARIO'
      DisplayFormat = ' #,##0.0000'
      Precision = 15
      Size = 4
    end
    object cdsItmMovVALORTOTALITEM: TFMTBCDField
      DisplayLabel = 'Vlr. Total'
      FieldName = 'VALORTOTALITEM'
      DisplayFormat = ' #,##0.0000'
      Precision = 15
      Size = 4
    end
    object cdsItmMovCODUND: TStringField
      DisplayLabel = 'Unidade'
      FieldName = 'CODUND'
      Size = 5
    end
    object cdsItmMovCODTB1FAT: TStringField
      FieldName = 'CODTB1FAT'
      Size = 10
    end
    object cdsItmMovCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsItmMovIDMOV: TIntegerField
      FieldName = 'IDMOV'
      Required = True
    end
    object cdsItmMovQUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde.Receber'
      FieldName = 'QUANTIDADE'
      DisplayFormat = ' #,##0.0000'
      Precision = 15
      Size = 4
    end
    object cdsItmMovNUMEROSEQUENCIAL: TSmallintField
      FieldName = 'NUMEROSEQUENCIAL'
      Required = True
    end
    object cdsItmMovCODCCUSTO: TStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object cdsItmMovCCUSTO: TStringField
      FieldName = 'CCUSTO'
      Size = 60
    end
    object cdsItmMovCODLOC: TStringField
      FieldName = 'CODLOC'
      Size = 15
    end
    object cdsItmMovCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
    end
    object cdsItmMovDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
    end
    object cdsItmMovDATAENTREGA: TSQLTimeStampField
      FieldName = 'DATAENTREGA'
    end
    object cdsItmMovQTDEFATURAR: TFloatField
      DisplayLabel = 'Qtde.Recebida'
      FieldKind = fkInternalCalc
      FieldName = 'QTDEFATURAR'
      OnChange = cdsItmMovQTDEFATURARChange
      DisplayFormat = ' #,##0.0000'
    end
    object cdsItmMovQUANTIDADEORIGINAL: TFMTBCDField
      DisplayLabel = 'Qtde.Original'
      FieldName = 'QUANTIDADEORIGINAL'
      DisplayFormat = ' #,##0.0000'
      Precision = 15
      Size = 4
    end
    object cdsItmMovQUANTIDADETOTAL: TFMTBCDField
      FieldName = 'QUANTIDADETOTAL'
      DisplayFormat = ' #,##0.0000'
      Precision = 15
      Size = 4
    end
    object cdsItmMovQUANTIDADEARECEBER: TFMTBCDField
      DisplayLabel = 'Qtde.Receber'
      FieldName = 'QUANTIDADEARECEBER'
      DisplayFormat = ' #,##0.0000'
      Precision = 15
      Size = 4
    end
    object cdsItmMovIDMOVORIGEM: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'IDMOVORIGEM'
    end
    object cdsItmMovNSEQORIGEM: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'NSEQORIGEM'
    end
    object cdsItmMovIDNAT: TIntegerField
      FieldName = 'IDNAT'
    end
    object cdsItmMovCODNAT: TStringField
      DisplayLabel = 'C'#243'digo Nat.'
      FieldKind = fkLookup
      FieldName = 'CODNAT'
      LookupDataSet = sdsNatureza
      LookupKeyFields = 'IDNAT'
      LookupResultField = 'CODNAT'
      KeyFields = 'IDNAT'
      Lookup = True
    end
    object cdsItmMovNATUREZA: TStringField
      DisplayLabel = 'Natureza'
      FieldKind = fkLookup
      FieldName = 'NATUREZA'
      LookupDataSet = sdsNatureza
      LookupKeyFields = 'IDNAT'
      LookupResultField = 'NOME'
      KeyFields = 'IDNAT'
      Size = 50
      Lookup = True
    end
    object cdsItmMovCODTB2FAT: TStringField
      FieldName = 'CODTB2FAT'
      Size = 10
    end
    object cdsItmMovCODTB3FAT: TStringField
      FieldName = 'CODTB3FAT'
      Size = 10
    end
    object cdsItmMovTOTALITEM: TAggregateField
      FieldName = 'TOTALITEM'
      ProviderFlags = []
      Active = True
      DisplayName = ''
      Expression = 'SUM(VALORTOTALITEM)'
    end
  end
  object dspItmMov: TDataSetProvider
    DataSet = sqlItmMov
    Options = [poPropogateChanges, poUseQuoteChar]
    UpdateMode = upWhereKeyOnly
    OnUpdateError = dspItmMovUpdateError
    Left = 32
    Top = 216
  end
  object dsItmMov: TDataSource
    DataSet = cdsItmMov
    Left = 104
    Top = 216
  end
  object sqlItmMov: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.NSEQITMMOV, A.IDPRD, B.CODIGOPRD, B.NOMEFANTASIA, A.PRE' +
      'COUNITARIO, A.VALORTOTALITEM, A.CODUND, A.CODTB1FAT,'#13#10#9'   A.CODC' +
      'OLIGADA, A.IDMOV, A.QUANTIDADE, A.NUMEROSEQUENCIAL,'#13#10#9'   A.CODCC' +
      'USTO,C.NOME CCUSTO, A.CODLOC, A.CODFILIAL, A.DATAEMISSAO, A.QUAN' +
      'TIDADEORIGINAL,A.QUANTIDADETOTAL,'#13#10#9'   A.QUANTIDADEARECEBER, A.D' +
      'ATAENTREGA,A.IDNAT,N.CODNAT,N.NOME NATUREZA,A.CODTB2FAT,A.CODTB3' +
      'FAT'#13#10'FROM TITMMOV A'#13#10'INNER JOIN TPRD B ON A.CODCOLIGADA = B.CODC' +
      'OLIGADA AND A.IDPRD = B.IDPRD  '#13#10'LEFT JOIN GCCUSTO C ON C.CODCCU' +
      'STO = A.CODCCUSTO AND C.CODCOLIGADA = A.CODCOLIGADA'#13#10'LEFT JOIN D' +
      'NATUREZA N ON N.IDNAT = A.IDNAT AND N.CODCOLIGADA = A.CODCOLIGAD' +
      'A '#13#10'WHERE A.IDMOV = :IDMOV'#13#10'AND A.CODCOLIGADA = :COLIGADA'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'COLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 104
    Top = 152
    object sqlItmMovNSEQITMMOV: TIntegerField
      FieldName = 'NSEQITMMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlItmMovIDPRD: TIntegerField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object sqlItmMovCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      ProviderFlags = []
      Size = 30
    end
    object sqlItmMovNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = []
      Size = 100
    end
    object sqlItmMovPRECOUNITARIO: TFMTBCDField
      FieldName = 'PRECOUNITARIO'
      Precision = 15
      Size = 4
    end
    object sqlItmMovVALORTOTALITEM: TFMTBCDField
      FieldName = 'VALORTOTALITEM'
      Precision = 15
      Size = 4
    end
    object sqlItmMovCODUND: TStringField
      FieldName = 'CODUND'
      Size = 5
    end
    object sqlItmMovCODTB1FAT: TStringField
      FieldName = 'CODTB1FAT'
      Size = 10
    end
    object sqlItmMovCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlItmMovIDMOV: TIntegerField
      FieldName = 'IDMOV'
      Required = True
    end
    object sqlItmMovQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      Precision = 15
      Size = 4
    end
    object sqlItmMovNUMEROSEQUENCIAL: TSmallintField
      FieldName = 'NUMEROSEQUENCIAL'
      Required = True
    end
    object sqlItmMovCODCCUSTO: TStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object sqlItmMovCCUSTO: TStringField
      FieldName = 'CCUSTO'
      Size = 60
    end
    object sqlItmMovCODLOC: TStringField
      FieldName = 'CODLOC'
      Size = 15
    end
    object sqlItmMovCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
    end
    object sqlItmMovDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
    end
    object sqlItmMovDATAENTREGA: TSQLTimeStampField
      FieldName = 'DATAENTREGA'
    end
    object sqlItmMovQUANTIDADEORIGINAL: TFMTBCDField
      FieldName = 'QUANTIDADEORIGINAL'
      Precision = 15
      Size = 4
    end
    object sqlItmMovQUANTIDADETOTAL: TFMTBCDField
      FieldName = 'QUANTIDADETOTAL'
      Precision = 15
      Size = 4
    end
    object sqlItmMovQUANTIDADEARECEBER: TFMTBCDField
      FieldName = 'QUANTIDADEARECEBER'
      Precision = 15
      Size = 4
    end
    object sqlItmMovIDNAT: TIntegerField
      FieldName = 'IDNAT'
    end
    object sqlItmMovCODNAT: TStringField
      FieldKind = fkLookup
      FieldName = 'CODNAT'
      LookupDataSet = sdsNatureza
      LookupKeyFields = 'IDNAT'
      LookupResultField = 'CODNAT'
      KeyFields = 'IDNAT'
      ProviderFlags = []
      Lookup = True
    end
    object sqlItmMovNATUREZA: TStringField
      FieldKind = fkLookup
      FieldName = 'NATUREZA'
      LookupDataSet = sdsNatureza
      LookupKeyFields = 'IDNAT'
      LookupResultField = 'NOME'
      KeyFields = 'IDNAT'
      ProviderFlags = []
      Size = 50
      Lookup = True
    end
    object sqlItmMovCODTB2FAT: TStringField
      FieldName = 'CODTB2FAT'
      Size = 10
    end
    object sqlItmMovCODTB3FAT: TStringField
      FieldName = 'CODTB3FAT'
      Size = 10
    end
  end
  object cdsMovHistorico: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspMovHistorico'
    OnNewRecord = cdsMovHistoricoNewRecord
    Left = 176
    Top = 24
    object cdsMovHistoricoCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsMovHistoricoIDMOV: TIntegerField
      FieldName = 'IDMOV'
      Required = True
    end
    object cdsMovHistoricoHISTORICOLONGO: TMemoField
      FieldName = 'HISTORICOLONGO'
      BlobType = ftMemo
      Size = 1
    end
  end
  object dspMovHistorico: TDataSetProvider
    DataSet = sqlMovHistorico
    Options = [poPropogateChanges, poUseQuoteChar]
    UpdateMode = upWhereKeyOnly
    OnUpdateError = dspMovHistoricoUpdateError
    Left = 176
    Top = 88
  end
  object dsMovHistorico: TDataSource
    DataSet = cdsMovHistorico
    Left = 264
    Top = 88
  end
  object sqlMovHistorico: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT CODCOLIGADA, IDMOV, HISTORICOLONGO'#13#10'FROM TMOVHISTORICO'#13#10'W' +
      'HERE IDMOV =:IDMOV'#13#10'AND  CODCOLIGADA =:CODCOLIGADA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 264
    Top = 24
    object sqlMovHistoricoCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlMovHistoricoIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlMovHistoricoHISTORICOLONGO: TMemoField
      FieldName = 'HISTORICOLONGO'
      BlobType = ftMemo
      Size = 1
    end
  end
  object sdsNatureza: TSimpleDataSet
    Active = True
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT IDNAT,CODNAT,NOME FROM DNATUREZA'#13#10'WHERE CODCOLIGADA = :CO' +
      'DCOLIGADA'#13#10'AND ATIVO = 1'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    Params = <>
    Left = 184
    Top = 152
    object sdsNaturezaIDNAT: TIntegerField
      FieldName = 'IDNAT'
      Required = True
    end
    object sdsNaturezaCODNAT: TStringField
      FieldName = 'CODNAT'
    end
    object sdsNaturezaNOME: TStringField
      FieldName = 'NOME'
      Size = 50
    end
  end
  object dsNatureza: TDataSource
    DataSet = sdsNatureza
    Left = 184
    Top = 216
  end
  object cdsMovCompl: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspMovCompl'
    OnNewRecord = cdsMovComplNewRecord
    Left = 352
    Top = 32
    object cdsMovComplCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsMovComplIDMOV: TIntegerField
      FieldName = 'IDMOV'
      Required = True
    end
    object cdsMovComplMOTORISTA: TStringField
      FieldName = 'MOTORISTA'
      Size = 10
    end
    object cdsMovComplINSCRICAO: TStringField
      FieldName = 'INSCRICAO'
      Size = 12
    end
    object cdsMovComplQTD1: TFMTBCDField
      FieldName = 'QTD1'
      Precision = 15
      Size = 4
    end
    object cdsMovComplQTD2: TFMTBCDField
      FieldName = 'QTD2'
      Precision = 15
      Size = 4
    end
    object cdsMovComplESPECIE: TStringField
      FieldName = 'ESPECIE'
      Size = 15
    end
    object cdsMovComplESPECIES2: TStringField
      FieldName = 'ESPECIES2'
      Size = 15
    end
    object cdsMovComplPESOLIQUIDO: TFMTBCDField
      FieldName = 'PESOLIQUIDO'
      Precision = 15
      Size = 4
    end
    object cdsMovComplPESOLIQUIDO2: TFMTBCDField
      FieldName = 'PESOLIQUIDO2'
      Precision = 15
      Size = 4
    end
    object cdsMovComplPESOBRUTO: TFMTBCDField
      FieldName = 'PESOBRUTO'
      Precision = 15
      Size = 4
    end
    object cdsMovComplPESOBRUTO2: TFMTBCDField
      FieldName = 'PESOBRUTO2'
      Precision = 15
      Size = 4
    end
    object cdsMovComplRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object cdsMovComplRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
    end
    object cdsMovComplRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Size = 50
    end
    object cdsMovComplRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
    end
  end
  object dspMovCompl: TDataSetProvider
    DataSet = sqlMovCompl
    Options = [poPropogateChanges, poUseQuoteChar]
    UpdateMode = upWhereKeyOnly
    OnUpdateError = dspMovComplUpdateError
    Left = 352
    Top = 96
  end
  object dsMovCompl: TDataSource
    DataSet = cdsMovCompl
    Left = 440
    Top = 96
  end
  object sqlMovCompl: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT *'#13#10'FROM TMOVCOMPL'#13#10'WHERE IDMOV = :IDMOV'#13#10'AND CODCOLIGADA ' +
      '= :CODCOLIGADA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 440
    Top = 32
    object sqlMovComplCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlMovComplIDMOV: TIntegerField
      FieldName = 'IDMOV'
      Required = True
    end
    object sqlMovComplMOTORISTA: TStringField
      FieldName = 'MOTORISTA'
      Size = 10
    end
    object sqlMovComplINSCRICAO: TStringField
      FieldName = 'INSCRICAO'
      Size = 12
    end
    object sqlMovComplQTD1: TFMTBCDField
      FieldName = 'QTD1'
      Precision = 15
      Size = 4
    end
    object sqlMovComplQTD2: TFMTBCDField
      FieldName = 'QTD2'
      Precision = 15
      Size = 4
    end
    object sqlMovComplESPECIE: TStringField
      FieldName = 'ESPECIE'
      Size = 15
    end
    object sqlMovComplESPECIES2: TStringField
      FieldName = 'ESPECIES2'
      Size = 15
    end
    object sqlMovComplPESOLIQUIDO: TFMTBCDField
      FieldName = 'PESOLIQUIDO'
      Precision = 15
      Size = 4
    end
    object sqlMovComplPESOLIQUIDO2: TFMTBCDField
      FieldName = 'PESOLIQUIDO2'
      Precision = 15
      Size = 4
    end
    object sqlMovComplPESOBRUTO: TFMTBCDField
      FieldName = 'PESOBRUTO'
      Precision = 15
      Size = 4
    end
    object sqlMovComplPESOBRUTO2: TFMTBCDField
      FieldName = 'PESOBRUTO2'
      Precision = 15
      Size = 4
    end
    object sqlMovComplRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object sqlMovComplRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
    end
    object sqlMovComplRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Size = 50
    end
    object sqlMovComplRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
    end
  end
  object cdsItmMovHistorico: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspItmMovHistorico'
    OnNewRecord = cdsItmMovHistoricoNewRecord
    Left = 336
    Top = 160
    object cdsItmMovHistoricoCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsItmMovHistoricoIDMOV: TIntegerField
      FieldName = 'IDMOV'
      Required = True
    end
    object cdsItmMovHistoricoNSEQITMMOV: TIntegerField
      FieldName = 'NSEQITMMOV'
      Required = True
    end
    object cdsItmMovHistoricoHISTORICOLONGO: TMemoField
      FieldName = 'HISTORICOLONGO'
      BlobType = ftMemo
      Size = 1
    end
  end
  object dspItmMovHistorico: TDataSetProvider
    DataSet = sqlItmMovHistorico
    Options = [poPropogateChanges, poUseQuoteChar]
    UpdateMode = upWhereKeyOnly
    OnUpdateError = dspItmMovUpdateError
    Left = 336
    Top = 224
  end
  object dsItmMovHistorico: TDataSource
    DataSet = cdsItmMovHistorico
    Left = 432
    Top = 224
  end
  object sqlItmMovHistorico: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT CODCOLIGADA, IDMOV, NSEQITMMOV, HISTORICOLONGO'#13#10'FROM   TI' +
      'TMMOVHISTORICO'#13#10'WHERE  CODCOLIGADA =:CODCOLIGADA'#13#10'AND IDMOV =:ID' +
      'MOV'#13#10'AND NSEQITMMOV =:NSEQITMMOV'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NSEQITMMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 432
    Top = 160
    object sqlItmMovHistoricoCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlItmMovHistoricoIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlItmMovHistoricoNSEQITMMOV: TIntegerField
      FieldName = 'NSEQITMMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlItmMovHistoricoHISTORICOLONGO: TMemoField
      FieldName = 'HISTORICOLONGO'
      BlobType = ftMemo
      Size = 1
    end
  end
end
