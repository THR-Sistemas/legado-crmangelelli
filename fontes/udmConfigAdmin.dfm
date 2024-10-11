object dmConfigAdmin: TdmConfigAdmin
  OldCreateOrder = False
  Height = 140
  Width = 251
  object dspPermissao: TDataSetProvider
    DataSet = sqlPermissao
    Left = 110
    Top = 72
  end
  object cdsPermissao: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPermissao'
    OnReconcileError = cdsPermissaoReconcileError
    Left = 107
    Top = 16
    object cdsPermissaoSENHA: TStringField
      FieldName = 'SENHA'
    end
    object cdsPermissaoMENUS: TMemoField
      FieldName = 'MENUS'
      BlobType = ftMemo
      Size = 1
    end
  end
  object sqlPermissao: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 'SELECT'#13#10'       SENHA,'#13#10'       MENUS'#13#10'  FROM CRMCONFIGADMIN'
    MaxBlobSize = 1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 35
    Top = 16
    object sqlPermissaoSENHA: TStringField
      FieldName = 'SENHA'
    end
    object sqlPermissaoMENUS: TMemoField
      FieldName = 'MENUS'
      BlobType = ftMemo
      Size = 1
    end
  end
  object dsPermissao: TDataSource
    DataSet = cdsPermissao
    Left = 183
    Top = 16
  end
  object cdsAcoes: TClientDataSet
    Active = True
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'Index'
        DataType = ftInteger
      end
      item
        Name = 'Texto'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'Codigo'
        DataType = ftString
        Size = 10
      end>
    IndexDefs = <
      item
        Name = 'idxcdsAcoesCod'
        Fields = 'INDEX'
      end>
    IndexName = 'idxcdsAcoesCod'
    Params = <>
    StoreDefs = True
    Left = 35
    Top = 71
    Data = {
      5D0000009619E0BD0100000018000000030000000000030000005D0005496E64
      6578040001000000000005546578746F01004900000001000557494454480200
      0200320006436F6469676F0100490000000100055749445448020002000A0000
      00}
    object cdsAcoesIndex: TIntegerField
      FieldName = 'Index'
    end
    object cdsAcoesTexto: TStringField
      FieldName = 'Texto'
      Size = 50
    end
    object cdsAcoescodigo: TStringField
      FieldName = 'Codigo'
      Size = 10
    end
  end
end
