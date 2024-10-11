object dmUsuarios: TdmUsuarios
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 272
  Width = 481
  object dspUsu: TDataSetProvider
    DataSet = sqlUsu
    Options = [poCascadeDeletes, poUseQuoteChar]
    UpdateMode = upWhereKeyOnly
    OnUpdateError = dspUsuUpdateError
    Left = 80
    Top = 16
  end
  object cdsUsu: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspUsu'
    BeforePost = cdsUsuBeforePost
    AfterScroll = cdsUsuAfterScroll
    OnNewRecord = cdsUsuNewRecord
    Left = 122
    Top = 16
    object cdsUsuIDCRMUSUARIO: TIntegerField
      Tag = 1
      DisplayLabel = 'ID'
      FieldName = 'IDCRMUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsUsuNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Size = 60
    end
    object cdsUsuUSERNAME: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USERNAME'
    end
    object cdsUsuSENHA: TStringField
      Tag = 1
      DisplayLabel = 'Senha'
      FieldName = 'SENHA'
    end
    object cdsUsuEMAIL: TStringField
      Tag = 1
      DisplayLabel = 'Email'
      FieldName = 'EMAIL'
      FixedChar = True
      Size = 100
    end
    object cdsUsuATIVO: TStringField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      FixedChar = True
      Size = 1
    end
    object cdsUsuMASTERUSER: TStringField
      FieldName = 'MASTERUSER'
      FixedChar = True
      Size = 1
    end
    object cdsUsuTELEFONE: TStringField
      Tag = 1
      DisplayLabel = 'Telefone'
      FieldName = 'TELEFONE'
      Size = 30
    end
    object cdsUsuCELULAR: TStringField
      Tag = 1
      DisplayLabel = 'Celular'
      FieldName = 'CELULAR'
      Size = 30
    end
  end
  object sqlUsu: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 'SELECT * FROM '#13#10'CRMUSUARIO'#13#10'ORDER BY IDCRMUSUARIO'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 37
    Top = 16
    object sqlUsuIDCRMUSUARIO: TIntegerField
      FieldName = 'IDCRMUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlUsuNOME: TStringField
      FieldName = 'NOME'
      Size = 60
    end
    object sqlUsuUSERNAME: TStringField
      DisplayWidth = 20
      FieldName = 'USERNAME'
      Size = 15
    end
    object sqlUsuSENHA: TStringField
      FieldName = 'SENHA'
    end
    object sqlUsuEMAIL: TStringField
      FieldName = 'EMAIL'
      FixedChar = True
      Size = 100
    end
    object sqlUsuATIVO: TStringField
      FieldName = 'ATIVO'
      FixedChar = True
      Size = 1
    end
    object sqlUsuMASTERUSER: TStringField
      FieldName = 'MASTERUSER'
      FixedChar = True
      Size = 1
    end
    object sqlUsuTELEFONE: TStringField
      FieldName = 'TELEFONE'
    end
    object sqlUsuCELULAR: TStringField
      FieldName = 'CELULAR'
    end
  end
  object dtsUsu: TDataSource
    DataSet = cdsUsu
    OnStateChange = dtsUsuStateChange
    Left = 166
    Top = 16
  end
  object dspCol: TDataSetProvider
    DataSet = sqlCol
    Options = [poCascadeDeletes, poUseQuoteChar]
    UpdateMode = upWhereKeyOnly
    OnUpdateError = dspColUpdateError
    Left = 80
    Top = 80
  end
  object cdsCol: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCol'
    OnReconcileError = cdsColReconcileError
    Left = 122
    Top = 80
    object cdsColCODCOLIGADA: TIntegerField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsColNOMEFANTASIA: TStringField
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = []
      Size = 60
    end
    object cdsColACESSO: TIntegerField
      DisplayLabel = 'Ativar ?'
      FieldName = 'ACESSO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsColIDCRMUSUARIO: TIntegerField
      FieldName = 'IDCRMUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object sqlCol: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.CODCOLIGADA, B.NOMEFANTASIA, A.ACESSO, A.IDCRMUSUARIO'#13#10 +
      'FROM CRMACESSOCOLIGADA A'#13#10'INNER JOIN GCOLIGADA B ON A.CODCOLIGAD' +
      'A = B.CODCOLIGADA'#13#10'WHERE A.IDCRMUSUARIO =:IDCRMUSUARIO'#13#10'ORDER BY' +
      ' A.CODCOLIGADA'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'IDCRMUSUARIO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 37
    Top = 80
    object sqlColCODCOLIGADA: TIntegerField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlColNOMEFANTASIA: TStringField
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = []
      Size = 60
    end
    object sqlColACESSO: TIntegerField
      DisplayLabel = 'Ativar?'
      FieldName = 'ACESSO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlColIDCRMUSUARIO: TIntegerField
      FieldName = 'IDCRMUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object dtsCol: TDataSource
    DataSet = cdsCol
    OnStateChange = dtsColStateChange
    Left = 166
    Top = 80
  end
  object sdsRMUsu: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT CODUSUARIO FROM GUSUARIO WHERE STATUS = 1'#13#10'AND CODUSUARIO' +
      ' NOT IN (SELECT USERNAME FROM CRMUSUARIO WHERE ATIVO = '#39'S'#39' AND I' +
      'DCRMUSUARIO <> :IDUSU)'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftInteger
        Name = 'IDUSU'
        ParamType = ptInput
      end>
    Params = <>
    Left = 216
    Top = 16
  end
  object dsRMUsu: TDataSource
    DataSet = sdsRMUsu
    Left = 216
    Top = 80
  end
  object dspUsuTipMov: TDataSetProvider
    DataSet = sqlUsuTipMov
    Options = [poCascadeDeletes, poUseQuoteChar]
    UpdateMode = upWhereKeyOnly
    OnUpdateError = dspUsuTipMovUpdateError
    Left = 112
    Top = 144
  end
  object cdsUsuTipMov: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspUsuTipMov'
    AfterPost = cdsUsuTipMovAfterPost
    AfterDelete = cdsUsuTipMovAfterPost
    OnNewRecord = cdsUsuTipMovNewRecord
    Left = 186
    Top = 144
    object cdsUsuTipMovIDCRMUSUARIO: TIntegerField
      FieldName = 'IDCRMUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsUsuTipMovCODTMV: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODTMV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object cdsUsuTipMovNOME: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NOME'
      ProviderFlags = []
      Size = 100
    end
  end
  object sqlUsuTipMov: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT U.IDCRMUSUARIO, U.CODTMV,TTMV.NOME FROM CRMUSUARIOTIPMOV ' +
      'U'#13#10'INNER JOIN TTMV ON TTMV.CODTMV = U.CODTMV'#13#10'WHERE TTMV.CODCOLI' +
      'GADA = :CODCOLIGADA'#13#10'AND U.IDCRMUSUARIO = :IDCRMUSUARIO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMUSUARIO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 37
    Top = 144
    object sqlUsuTipMovIDCRMUSUARIO: TIntegerField
      FieldName = 'IDCRMUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlUsuTipMovCODTMV: TStringField
      FieldName = 'CODTMV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object sqlUsuTipMovNOME: TStringField
      FieldName = 'NOME'
      Size = 100
    end
  end
  object dsUsuTipMov: TDataSource
    DataSet = cdsUsuTipMov
    OnStateChange = dtsColStateChange
    Left = 254
    Top = 144
  end
  object sdsTipMov: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 'SELECT CODTMV,NOME FROM TTMV '#13#10'WHERE CODCOLIGADA = :COLIGADA'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftSmallint
        Name = 'COLIGADA'
        ParamType = ptInput
      end>
    Params = <>
    Left = 272
    Top = 16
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
  object dsTipMov: TDataSource
    DataSet = sdsTipMov
    Left = 272
    Top = 80
  end
  object sdsUsu: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 'SELECT IDCRMUSUARIO,USERNAME FROM CRMUSUARIO'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <>
    Params = <>
    Left = 336
    Top = 16
    object sdsUsuIDCRMUSUARIO: TIntegerField
      FieldName = 'IDCRMUSUARIO'
      Required = True
    end
    object sdsUsuUSERNAME: TStringField
      FieldName = 'USERNAME'
    end
  end
  object dsUsu: TDataSource
    DataSet = sdsUsu
    Left = 336
    Top = 80
  end
end
