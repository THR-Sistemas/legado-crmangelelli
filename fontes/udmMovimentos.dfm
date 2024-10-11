object dmMovimentos: TdmMovimentos
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 483
  Width = 867
  object dsTipMov: TDataSource
    DataSet = sdsTipMov
    Left = 352
    Top = 88
  end
  object dsFilial: TDataSource
    DataSet = sdsFilial
    Left = 424
    Top = 88
  end
  object sdsFilial: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT CODFILIAL,NOMEFANTASIA FROM GFILIAL'#13#10'WHERE CODCOLIGADA = ' +
      ':COLIGADA'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftSmallint
        Name = 'COLIGADA'
        ParamType = ptInput
      end>
    Params = <>
    Left = 424
    Top = 24
  end
  object sdsTipMov: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT A.CODTMV, B.NOME'#13#10'FROM CRMMOVIMENTO A'#13#10'INNER JOIN TTMV B ' +
      'ON B.CODCOLIGADA = A.CODCOLIGADA AND B.CODTMV = A.CODTMV'#13#10'WHERE ' +
      'A.CODCOLIGADA =:CODCOLIGADA'#13#10'ORDER BY A.CODTMV'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    Params = <>
    Left = 352
    Top = 24
    object sdsTipMovCODTMV: TStringField
      FieldName = 'CODTMV'
      Required = True
      Size = 10
    end
    object sdsTipMovNOME: TStringField
      FieldName = 'NOME'
      Size = 100
    end
  end
  object cdsMov: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'COLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspMov'
    AfterInsert = cdsMovAfterInsert
    BeforeEdit = cdsMovBeforeEdit
    BeforePost = cdsMovBeforePost
    AfterScroll = cdsMovAfterScroll
    OnNewRecord = cdsMovNewRecord
    Left = 33
    Top = 24
    object cdsMovCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsMovIDMOV: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsMovCODTB5FAT: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Romaneio'
      FieldName = 'CODTB5FAT'
      Size = 10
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
    object cdsMovUSUARIOCRIACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Cria'#231#227'o'
      FieldName = 'USUARIOCRIACAO'
    end
    object cdsMovINTEGRAAPLICACAO: TStringField
      FieldName = 'INTEGRAAPLICACAO'
      Required = True
      FixedChar = True
      Size = 1
    end
    object cdsMovTIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      Size = 1
    end
    object cdsMovSTATUS: TStringField
      Tag = 1
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      OnGetText = cdsMovSTATUSGetText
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
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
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
      EditMask = '99.9999;1;_'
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
      DisplayFormat = ' #,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsMovVALOROUTROS: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor Outros'
      FieldName = 'VALOROUTROS'
      DisplayFormat = ' #,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsMovVALORLIQUIDO: TFMTBCDField
      Tag = 1
      Alignment = taLeftJustify
      DisplayLabel = 'Valor L'#237'quido'
      FieldName = 'VALORLIQUIDO'
      DisplayFormat = ' #,##0.00'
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
      DisplayLabel = 'Cond.Pagto'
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
      FieldName = 'CODNAT'
      ProviderFlags = []
    end
    object cdsMovNATUREZA: TStringField
      FieldName = 'NATUREZA'
      ProviderFlags = []
      Size = 50
    end
    object cdsMovVALORBRUTOINTERNO: TFMTBCDField
      FieldName = 'VALORBRUTOINTERNO'
      Precision = 15
      Size = 4
    end
    object cdsMovCODTB1FLX: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Plan.Financ.'
      FieldName = 'CODTB1FLX'
      Size = 25
    end
    object cdsMovPLANOFINANC: TStringField
      Tag = 1
      DisplayLabel = 'Plano Financeiro'
      FieldName = 'PLANOFINANC'
      ProviderFlags = []
      Size = 40
    end
    object cdsMovCODCCUSTO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.C.Custo'
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object cdsMovCCUSTO: TStringField
      Tag = 1
      DisplayLabel = 'Centro de Custo'
      FieldName = 'CCUSTO'
      ProviderFlags = []
      Size = 60
    end
    object cdsMovCODCOLCFOAUX: TSmallintField
      FieldName = 'CODCOLCFOAUX'
    end
    object cdsMovCODCFOAUX: TStringField
      FieldName = 'CODCFOAUX'
      Size = 25
    end
    object cdsMovDATAENTREGA: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Entrega'
      FieldName = 'DATAENTREGA'
    end
    object cdsMovAPROVACAO: TStringField
      DisplayLabel = 'Aprovado'
      FieldName = 'APROVACAO'
      ProviderFlags = []
      Size = 1
    end
    object cdsMovVALORFRETE: TFMTBCDField
      FieldName = 'VALORFRETE'
      DisplayFormat = ' #,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsMovVALORDESC: TFMTBCDField
      FieldName = 'VALORDESC'
      DisplayFormat = ' #,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsMovVALORDESP: TFMTBCDField
      FieldName = 'VALORDESP'
      DisplayFormat = ' #,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsMovVALORSEGURO: TFMTBCDField
      FieldName = 'VALORSEGURO'
      DisplayFormat = ' #,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsMovVALOREXTRA2: TFMTBCDField
      FieldName = 'VALOREXTRA2'
      DisplayFormat = ' #,##0.00'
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
    object cdsMovVALORBRUTOORIG: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Vlr.Bruto Original'
      FieldName = 'VALORBRUTOORIG'
      DisplayFormat = ' #,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsMovROMANEIO: TStringField
      Tag = 1
      DisplayLabel = 'Romaneio'
      FieldName = 'ROMANEIO'
      ProviderFlags = []
      Size = 100
    end
    object cdsMovPRAZOENTREGA: TIntegerField
      FieldName = 'PRAZOENTREGA'
    end
    object cdsMovINTEGRADO: TIntegerField
      Tag = 1
      DisplayLabel = 'Integrado'
      FieldName = 'INTEGRADO'
      ProviderFlags = []
    end
    object cdsMovPLACA: TStringField
      Tag = 1
      DisplayLabel = 'Placa'
      FieldName = 'PLACA'
      Size = 10
    end
    object cdsMovCODRPR: TStringField
      FieldName = 'CODRPR'
      Size = 15
    end
    object cdsMovCAMINHAO: TStringField
      DisplayLabel = 'Caminh'#227'o'
      FieldName = 'CAMINHAO'
      ProviderFlags = []
      Size = 40
    end
    object cdsMovNOMEFANTASIA: TStringField
      Tag = 1
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = []
      Size = 100
    end
  end
  object dspMov: TDataSetProvider
    DataSet = sqlMov
    Options = [poPropogateChanges, poUseQuoteChar]
    UpdateMode = upWhereKeyOnly
    OnUpdateError = dspMovUpdateError
    OnGetTableName = dspMovGetTableName
    Left = 32
    Top = 88
  end
  object dsMov: TDataSource
    DataSet = cdsMov
    OnStateChange = dsMovStateChange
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
      'NOME CCUSTO,CODCOLCFOAUX, CODCFOAUX,DATAENTREGA,'#13#10'CASE WHEN (SEL' +
      'ECT IDMOV FROM TMOVAPROVA WHERE TMOVAPROVA.IDMOV = A.IDMOV AND T' +
      'MOVAPROVA.CODCOLIGADA = A.CODCOLIGADA) > 0 THEN '#39'A'#39#13#10'ELSE '#39'N'#39' EN' +
      'D APROVACAO, A.USUARIOCRIACAO,VALORFRETE,VALORDESC,VALORDESP,VAL' +
      'ORSEGURO,VALOREXTRA2,CODMENDESCONTO,CODMENFRETE,CODMENDESPESA,'#13#10 +
      'A.CODTB5FAT, TTB5.DESCRICAO ROMANEIO, A.PRAZOENTREGA,'#13#10'CASE WHEN' +
      ' ('#13#10#9#9#9'SELECT X.IDMOVORIGEM FROM CRMINTEGRACAO X (NOLOCK)'#13#10#9#9#9'WH' +
      'ERE X.CODCOLORIGEM = A.CODCOLIGADA AND X.IDMOVORIGEM = A.IDMOV '#13 +
      #10') > 0 THEN 1 ELSE 0 END INTEGRADO, A.PLACA, A.CODRPR,  F.CAMPOL' +
      'IVRE CAMINHAO, F.NOMEFANTASIA NOMEFANTASIA'#13#10'FROM TMOV A'#13#10'LEFT JO' +
      'IN FCFO F ON F.CODCOLIGADA = A.CODCOLCFO AND F.CODCFO = A.CODCFO' +
      #13#10'LEFT JOIN TLOC L ON L.CODLOC = A.CODLOC AND L.CODCOLIGADA = A.' +
      'CODCOLIGADA AND L.CODFILIAL = A.CODFILIAL'#13#10'LEFT JOIN TCPG C ON C' +
      '.CODCPG = A.CODCPG AND C.CODCOLIGADA = A.CODCOLIGADA'#13#10'LEFT JOIN ' +
      'TTRA T ON T.CODTRA = A.CODTRA AND T.CODCOLIGADA = A.CODCOLIGADA'#13 +
      #10'LEFT JOIN DNATUREZA N ON N.IDNAT = A.IDNAT AND N.CODCOLIGADA = ' +
      'A.CODCOLIGADA '#13#10'LEFT JOIN FTB1 ON FTB1.CODTB1FLX = A.CODTB1FLX A' +
      'ND FTB1.CODCOLIGADA = A.CODCOLIGADA'#13#10'LEFT JOIN GCCUSTO ON GCCUST' +
      'O.CODCCUSTO = A.CODCCUSTO AND GCCUSTO.CODCOLIGADA = A.CODCOLIGAD' +
      'A'#13#10'LEFT JOIN TMOVCOMPL CPL ON CPL.IDMOV = A.IDMOV AND CPL.CODCOL' +
      'IGADA = A.CODCOLIGADA'#13#10'LEFT JOIN TTB5 ON TTB5.CODCOLIGADA = A.CO' +
      'DCOLIGADA AND TTB5.CODTB5FAT = A.CODTB5FAT'#13#10'WHERE A.CODCOLIGADA ' +
      '=:CODCOLIGADA'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftUnknown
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
    object sqlMovUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
    end
    object sqlMovAPROVACAO: TStringField
      FieldName = 'APROVACAO'
      ProviderFlags = []
      Size = 1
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
    object sqlMovVALORBRUTOORIG: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Vlr.Bruto Orig.'
      FieldName = 'VALORBRUTOORIG'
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
    object sqlMovCODTB5FAT: TStringField
      FieldName = 'CODTB5FAT'
      Size = 10
    end
    object sqlMovROMANEIO: TStringField
      FieldName = 'ROMANEIO'
      ProviderFlags = []
      Size = 100
    end
    object sqlMovPRAZOENTREGA: TIntegerField
      FieldName = 'PRAZOENTREGA'
    end
    object sqlMovINTEGRADO: TIntegerField
      FieldName = 'INTEGRADO'
      ProviderFlags = []
    end
    object sqlMovPLACA: TStringField
      FieldName = 'PLACA'
      Size = 10
    end
    object sqlMovCODRPR: TStringField
      FieldName = 'CODRPR'
      Size = 15
    end
    object sqlMovCAMINHAO: TStringField
      DisplayLabel = 'Caminh'#227'o'
      FieldName = 'CAMINHAO'
      ProviderFlags = []
      Size = 40
    end
    object sqlMovNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
  end
  object cdsItmMov: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    ProviderName = 'dspItmMov'
    BeforeEdit = cdsMovBeforeEdit
    BeforePost = cdsItmMovBeforePost
    BeforeDelete = cdsItmMovBeforeDelete
    AfterScroll = cdsItmMovAfterScroll
    OnNewRecord = cdsItmMovNewRecord
    Left = 32
    Top = 152
    object cdsItmMovCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsItmMovIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsItmMovNSEQITMMOV: TIntegerField
      DisplayLabel = 'SEQ'
      FieldName = 'NSEQITMMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsItmMovIDPRD: TIntegerField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate]
    end
    object cdsItmMovPRECOUNITARIO: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Unit'#225'rio'
      FieldName = 'PRECOUNITARIO'
      DisplayFormat = ' #,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmMovVALORTOTALITEM: TFMTBCDField
      DisplayLabel = 'Vlr. Total'
      FieldName = 'VALORTOTALITEM'
      DisplayFormat = ' #,##0.00'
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
    object cdsItmMovQUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'QUANTIDADE'
      DisplayFormat = ' #,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmMovNUMEROSEQUENCIAL: TSmallintField
      FieldName = 'NUMEROSEQUENCIAL'
      Required = True
    end
    object cdsItmMovCODCCUSTO: TStringField
      DisplayLabel = 'C'#243'd.CCusto'
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object cdsItmMovCCUSTO: TStringField
      DisplayLabel = 'Centro de Custo'
      FieldName = 'CCUSTO'
      ProviderFlags = []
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
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
    end
    object cdsItmMovDATAENTREGA: TSQLTimeStampField
      DisplayLabel = 'Data Entrega'
      FieldName = 'DATAENTREGA'
    end
    object cdsItmMovQUANTIDADEORIGINAL: TFMTBCDField
      DisplayLabel = 'Qtde. Original'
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
    object cdsItmMovIDNAT: TIntegerField
      FieldName = 'IDNAT'
    end
    object cdsItmMovCODNAT: TStringField
      DisplayLabel = 'C'#243'digo.Nat'
      FieldName = 'CODNAT'
      ProviderFlags = []
    end
    object cdsItmMovNATUREZA: TStringField
      DisplayLabel = 'Natureza'
      FieldName = 'NATUREZA'
      ProviderFlags = []
      Size = 50
    end
    object cdsItmMovCODTB2FAT: TStringField
      FieldName = 'CODTB2FAT'
      Size = 10
    end
    object cdsItmMovCODTB3FAT: TStringField
      FieldName = 'CODTB3FAT'
      Size = 10
    end
    object cdsItmMovCODIGOAUXILIAR: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo Auxiliar'
      FieldName = 'CODIGOAUXILIAR'
      ProviderFlags = []
    end
    object cdsItmMovCODIGOPRD: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODIGOPRD'
      ProviderFlags = []
      Size = 30
    end
    object cdsItmMovNOMEFANTASIA: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = []
      Size = 100
    end
    object cdsItmMovQTDUNDPEDIDO: TFMTBCDField
      DisplayLabel = 'Qtd. Und. Pedido'
      FieldName = 'QTDUNDPEDIDO'
      DisplayFormat = ' #,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmMovCODUNDCOMPRA: TStringField
      FieldName = 'CODUNDCOMPRA'
      ProviderFlags = []
      Size = 5
    end
    object cdsItmMovCAMPOLIVRE: TStringField
      Tag = 1
      DisplayLabel = 'Campo Livre'
      FieldName = 'CAMPOLIVRE'
      Size = 15
    end
    object cdsItmMovCODTB4FAT: TStringField
      FieldName = 'CODTB4FAT'
      Size = 10
    end
    object cdsItmMovTB2DESC: TStringField
      FieldName = 'TB2DESC'
      Size = 100
    end
    object cdsItmMovTB3DESC: TStringField
      FieldName = 'TB3DESC'
      Size = 100
    end
    object cdsItmMovTB4DESC: TStringField
      FieldName = 'TB4DESC'
      Size = 100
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
    OnGetTableName = dspItmMovGetTableName
    Left = 32
    Top = 216
  end
  object dsItmMov: TDataSource
    DataSet = cdsItmMov
    OnStateChange = dsItmMovStateChange
    Left = 104
    Top = 216
  end
  object sqlItmMov: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.NSEQITMMOV, A.IDPRD, A.PRECOUNITARIO, A.VALORTOTALITEM,' +
      ' A.CODUND, A.CODTB1FAT,'#13#10#9'   A.CODCOLIGADA, A.IDMOV, A.QUANTIDAD' +
      'E, A.NUMEROSEQUENCIAL,'#13#10#9'   A.CODCCUSTO,C.NOME CCUSTO, A.CODLOC,' +
      ' A.CODFILIAL, A.DATAEMISSAO, A.QUANTIDADEORIGINAL,A.QUANTIDADETO' +
      'TAL,'#13#10#9'   A.QUANTIDADEARECEBER, A.DATAENTREGA,A.IDNAT,N.CODNAT,N' +
      '.NOME NATUREZA,'#13#10#9'   A.CODTB2FAT, T2.DESCRICAO TB2DESC,'#13#10#9'   A.C' +
      'ODTB3FAT, T3.DESCRICAO TB3DESC,'#13#10#9'   A.CODTB4FAT, T4.DESCRICAO T' +
      'B4DESC,'#13#10' B.CODIGOAUXILIAR, B.CODIGOPRD, B.NOMEFANTASIA, A.QTDUN' +
      'DPEDIDO, B.CODUNDCOMPRA, A.CAMPOLIVRE'#13#10'FROM TITMMOV A'#13#10'INNER JOI' +
      'N TPRD B ON A.CODCOLIGADA = B.CODCOLIGADA AND A.IDPRD = B.IDPRD ' +
      ' '#13#10'LEFT JOIN GCCUSTO C ON C.CODCCUSTO = A.CODCCUSTO AND C.CODCOL' +
      'IGADA = A.CODCOLIGADA'#13#10'LEFT JOIN DNATUREZA N ON N.IDNAT = A.IDNA' +
      'T AND N.CODCOLIGADA = A.CODCOLIGADA '#13#10'LEFT JOIN TTB2 T2 ON T2.CO' +
      'DCOLIGADA = A.CODCOLIGADA AND T2.CODTB2FAT = A.CODTB2FAT'#13#10'LEFT J' +
      'OIN TTB3 T3 ON T3.CODCOLIGADA = A.CODCOLIGADA AND T3.CODTB3FAT =' +
      ' A.CODTB3FAT'#13#10'LEFT JOIN TTB4 T4 ON T4.CODCOLIGADA = A.CODCOLIGAD' +
      'A AND T4.CODTB4FAT = A.CODTB4FAT'#13#10'WHERE A.IDMOV = :IDMOV'#13#10'AND A.' +
      'CODCOLIGADA = :COLIGADA'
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
      ProviderFlags = [pfInUpdate]
    end
    object sqlItmMovIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlItmMovCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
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
    object sqlItmMovCCUSTO: TStringField
      FieldName = 'CCUSTO'
      ProviderFlags = []
      Size = 60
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
      FieldName = 'CODNAT'
      ProviderFlags = []
    end
    object sqlItmMovNATUREZA: TStringField
      FieldName = 'NATUREZA'
      ProviderFlags = []
      Size = 50
    end
    object sqlItmMovCODTB2FAT: TStringField
      FieldName = 'CODTB2FAT'
      Size = 10
    end
    object sqlItmMovCODTB3FAT: TStringField
      FieldName = 'CODTB3FAT'
      Size = 10
    end
    object sqlItmMovCODIGOAUXILIAR: TStringField
      FieldName = 'CODIGOAUXILIAR'
      ProviderFlags = []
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
    object sqlItmMovQTDUNDPEDIDO: TFMTBCDField
      FieldName = 'QTDUNDPEDIDO'
      Precision = 15
      Size = 4
    end
    object sqlItmMovCODUNDCOMPRA: TStringField
      FieldName = 'CODUNDCOMPRA'
      Size = 5
    end
    object sqlItmMovCAMPOLIVRE: TStringField
      FieldName = 'CAMPOLIVRE'
      Size = 15
    end
    object sqlItmMovCODTB4FAT: TStringField
      FieldName = 'CODTB4FAT'
      Size = 10
    end
    object sqlItmMovTB2DESC: TStringField
      FieldName = 'TB2DESC'
      ProviderFlags = []
      Size = 100
    end
    object sqlItmMovTB3DESC: TStringField
      FieldName = 'TB3DESC'
      ProviderFlags = []
      Size = 100
    end
    object sqlItmMovTB4DESC: TStringField
      FieldName = 'TB4DESC'
      ProviderFlags = []
      Size = 100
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
    OnUpdateError = dspMovUpdateError
    Left = 176
    Top = 88
  end
  object dsMovHistorico: TDataSource
    DataSet = cdsMovHistorico
    OnStateChange = dsMovHistoricoStateChange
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
  object cdsItmMovHistorico: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspItmMovHistorico'
    OnNewRecord = cdsItmMovHistoricoNewRecord
    Left = 184
    Top = 152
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
    OnUpdateError = dspItmMovHistoricoUpdateError
    Left = 184
    Top = 216
  end
  object dsItmMovHistorico: TDataSource
    DataSet = cdsItmMovHistorico
    OnStateChange = dsItmMovHistoricoStateChange
    Left = 280
    Top = 216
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
    Left = 280
    Top = 152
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
  object dsTipMovFatura: TDataSource
    DataSet = sdsTipMovFatura
    Left = 512
    Top = 88
  end
  object sdsTipMovFatura: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT F.CODTMVFAT,T.NOME FROM TTMVFATURAMENTO F '#13#10'INNER JOIN TT' +
      'MV T ON  T.CODTMV = F.CODTMVFAT AND T.CODCOLIGADA = F.CODCOLIGAD' +
      'A'#13#10'WHERE F.CODTMV = :CODTMV'#13#10'AND F.CODCOLIGADA = :COLIGADA'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftString
        Name = 'CODTMV'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'COLIGADA'
        ParamType = ptInput
      end>
    Params = <>
    Left = 512
    Top = 24
    object sdsTipMovFaturaCODTMVFAT: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODTMVFAT'
      Required = True
      Size = 10
    end
    object sdsTipMovFaturaNOME: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NOME'
      Size = 100
    end
  end
  object dsRastrear: TDataSource
    DataSet = cdsRastrear
    Left = 575
    Top = 149
  end
  object dspRastrear: TDataSetProvider
    DataSet = sqlRatrear
    OnUpdateError = dspMovUpdateError
    Left = 432
    Top = 149
  end
  object cdsRastrear: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspRastrear'
    Left = 512
    Top = 149
    object cdsRastrearCODTMV: TStringField
      DisplayLabel = 'Tipo Mov.'
      FieldName = 'CODTMV'
      Size = 10
    end
    object cdsRastrearTIPOMOV: TStringField
      DisplayLabel = 'Nome Mov.'
      FieldName = 'TIPOMOV'
      Size = 100
    end
    object cdsRastrearNUMEROMOV: TStringField
      DisplayLabel = 'N'#250'mero Mov.'
      FieldName = 'NUMEROMOV'
      Size = 35
    end
    object cdsRastrearSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      OnGetText = cdsMovSTATUSGetText
      Size = 1
    end
  end
  object sqlRatrear: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT TMOV.CODTMV,TTMV.NOME TIPOMOV,NUMEROMOV,STATUS FROM TMOV'#13 +
      #10'INNER JOIN TTMV  ON TTMV.CODTMV = TMOV.CODTMV AND TTMV.CODCOLIG' +
      'ADA = TMOV.CODCOLIGADA '#13#10'WHERE IDMOV IN ( SELECT IDMOVORIGEM FRO' +
      'M TMOVRELAC WHERE IDMOVDESTINO = :IDMOVDESTINO AND CODCOLDESTINO' +
      ' = TMOV.CODCOLIGADA)'#13#10'AND TMOV.CODCOLIGADA = :CODCOLIGADA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'IDMOVDESTINO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 352
    Top = 149
    object sqlRatrearCODTMV: TStringField
      FieldName = 'CODTMV'
      Size = 10
    end
    object sqlRatrearTIPOMOV: TStringField
      FieldName = 'TIPOMOV'
      Size = 100
    end
    object sqlRatrearNUMEROMOV: TStringField
      FieldName = 'NUMEROMOV'
      Size = 35
    end
    object sqlRatrearSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
  end
  object sdsQualifica: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT CODINTERNO,DESCRICAO FROM GCONSIST (NOLOCK)  WHERE APLICA' +
      'CAO = '#39'T'#39#13#10'AND CODCOLIGADA = :CODCOLIGADA AND CODTABELA = '#39'TABQU' +
      'AL'#39
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    Params = <>
    Left = 376
    Top = 216
    object sdsQualificaCODINTERNO: TStringField
      FieldName = 'CODINTERNO'
      Required = True
      Size = 10
    end
    object sdsQualificaDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 70
    end
  end
  object dsQualifica: TDataSource
    DataSet = sdsQualifica
    Left = 456
    Top = 216
  end
  object cdsMovCompl: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspMovCompl'
    OnNewRecord = cdsMovComplNewRecord
    Left = 608
    Top = 24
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
    OnUpdateError = dspMovUpdateError
    Left = 608
    Top = 88
  end
  object dsMovCompl: TDataSource
    DataSet = cdsMovCompl
    OnStateChange = dsMovComplStateChange
    Left = 696
    Top = 88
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
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 696
    Top = 24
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
  object sdsMen: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT CODMEN,DESCRICAO FROM TMEN'#13#10'WHERE CODCOLIGADA = :CODCOLIG' +
      'ADA'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    Params = <>
    Left = 528
    Top = 216
    object sdsMenCODMEN: TStringField
      FieldName = 'CODMEN'
      Required = True
      Size = 5
    end
    object sdsMenDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 100
    end
  end
  object dsMen: TDataSource
    DataSet = sdsMen
    Left = 576
    Top = 216
  end
  object sqlDadosPrd: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT CODIGOPRD, NOMEFANTASIA, CODIGOAUXILIAR'#13#10'FROM TPRD'#13#10'WHERE' +
      ' CODCOLIGADA =:CODCOLIGADA'#13#10'AND IDPRD =:IDPRD'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDPRD'
        ParamType = ptInput
      end>
    Params = <>
    Left = 688
    Top = 200
    object sqlDadosPrdCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object sqlDadosPrdNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object sqlDadosPrdCODIGOAUXILIAR: TStringField
      FieldName = 'CODIGOAUXILIAR'
    end
  end
  object dtsDadosPrd: TDataSource
    DataSet = sqlDadosPrd
    Left = 776
    Top = 200
  end
  object cdsSelecionados: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 144
    Top = 336
    object cdsSelecionadosIDMOV: TIntegerField
      FieldName = 'IDMOV'
    end
  end
end
