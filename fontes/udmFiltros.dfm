object dmFiltros: TdmFiltros
  OldCreateOrder = False
  Height = 77
  Width = 282
  object sqlFiltro: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * FROM CRMFILTROS (NOLOCK) WHERE CODCOLIGADA = :CODCOLIGA' +
      'DA'#13#10'AND FORMULARIO = :FORM'#13#10'AND IDCRMUSUARIO = :USUARIO'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'FORM'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'USUARIO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 96
    Top = 8
    object sqlFiltroCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlFiltroIDFILTRO: TIntegerField
      FieldName = 'IDFILTRO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlFiltroID: TIntegerField
      FieldName = 'ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlFiltroDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 60
    end
    object sqlFiltroIDCRMUSUARIO: TIntegerField
      FieldName = 'IDCRMUSUARIO'
    end
    object sqlFiltroFORMULARIO: TStringField
      FieldName = 'FORMULARIO'
      Size = 30
    end
    object sqlFiltroFILTROTXT: TMemoField
      FieldName = 'FILTROTXT'
      BlobType = ftMemo
      Size = 1
    end
    object sqlFiltroLAYOUT: TBlobField
      FieldName = 'LAYOUT'
      Size = 1
    end
    object sqlFiltroULTIMOID: TIntegerField
      FieldName = 'ULTIMOID'
    end
  end
  object dsFiltro: TDataSource
    DataSet = cdsFiltro
    Left = 224
    Top = 8
  end
  object cdsFiltro: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFiltro'
    BeforePost = cdsFiltroBeforePost
    AfterPost = cdsFiltroAfterPost
    AfterDelete = cdsFiltroAfterPost
    AfterScroll = cdsFiltroAfterScroll
    OnNewRecord = cdsFiltroNewRecord
    OnReconcileError = cdsFiltroReconcileError
    Left = 24
    Top = 8
    object cdsFiltroCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsFiltroIDFILTRO: TIntegerField
      FieldName = 'IDFILTRO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsFiltroID: TIntegerField
      FieldName = 'ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsFiltroDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 60
    end
    object cdsFiltroIDCRMUSUARIO: TIntegerField
      FieldName = 'IDCRMUSUARIO'
    end
    object cdsFiltroFORMULARIO: TStringField
      FieldName = 'FORMULARIO'
      Size = 30
    end
    object cdsFiltroFILTROTXT: TMemoField
      FieldName = 'FILTROTXT'
      BlobType = ftMemo
      Size = 1
    end
    object cdsFiltroLAYOUT: TBlobField
      FieldName = 'LAYOUT'
      Size = 1
    end
    object cdsFiltroULTIMOID: TIntegerField
      FieldName = 'ULTIMOID'
    end
  end
  object dspFiltro: TDataSetProvider
    DataSet = sqlFiltro
    UpdateMode = upWhereKeyOnly
    BeforeApplyUpdates = dspFiltroBeforeApplyUpdates
    Left = 160
    Top = 8
  end
end
