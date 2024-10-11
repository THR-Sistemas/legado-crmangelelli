object dmAcessos: TdmAcessos
  OldCreateOrder = False
  Height = 217
  Width = 269
  object dspAcessos: TDataSetProvider
    DataSet = sqlAcessos
    Left = 87
    Top = 10
  end
  object cdsAcessos: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end>
    ProviderName = 'dspAcessos'
    Left = 152
    Top = 10
    object cdsAcessosCODPERFIL: TStringField
      Tag = 1
      DisplayLabel = 'Perfil'
      FieldName = 'CODPERFIL'
      Required = True
      Size = 10
    end
    object cdsAcessosNOMEUSU: TStringField
      Tag = 1
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'NOMEUSU'
      Size = 60
    end
    object cdsAcessosNOME: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o Perfil'
      FieldName = 'NOME'
      Size = 50
    end
    object cdsAcessosIDCRMUSUARIO: TIntegerField
      FieldName = 'IDCRMUSUARIO'
    end
    object cdsAcessosCOLIG: TSmallintField
      FieldName = 'COLIG'
      Required = True
    end
    object cdsAcessosPERF: TIntegerField
      FieldName = 'PERF'
      Required = True
    end
    object cdsAcessosCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
    end
    object cdsAcessosIDCRMPERFIL: TIntegerField
      FieldName = 'IDCRMPERFIL'
    end
  end
  object sqlAcessos: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT P.CODCOLIGADA AS COLIG,'#13#10'       P.IDCRMPERFIL AS PERF,'#13#10' ' +
      '      P.CODPERFIL,'#13#10'       P.NOME,'#13#10'       A.IDCRMUSUARIO,'#13#10'    ' +
      '   A.CODCOLIGADA,'#13#10'       A.IDCRMPERFIL,'#13#10'       U.NOME AS NOMEU' +
      'SU'#13#10'  FROM CRMPERFIL P LEFT OUTER JOIN CRMACESSO A ON((P.CODCOLI' +
      'GADA = A.CODCOLIGADA OR P.CODCOLIGADA = 0) AND P.IDCRMPERFIL = A' +
      '.IDCRMPERFIL)'#13#10'       LEFT OUTER JOIN CRMUSUARIO U ON(A.IDCRMUSU' +
      'ARIO= U.IDCRMUSUARIO)'#13#10' WHERE (P.CODCOLIGADA = :PCOLIG OR P.CODC' +
      'OLIGADA = 0)'#13#10'   AND A.IDCRMPERFIL IS NOT NULL'#13#10' ORDER BY  P.COD' +
      'PERFIL'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftUnknown
        Name = 'PCOLIG'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 27
    Top = 10
    object sqlAcessosCOLIG: TSmallintField
      FieldName = 'COLIG'
      Required = True
    end
    object sqlAcessosPERF: TIntegerField
      FieldName = 'PERF'
      Required = True
    end
    object sqlAcessosCODPERFIL: TStringField
      FieldName = 'CODPERFIL'
      Required = True
      Size = 10
    end
    object sqlAcessosNOME: TStringField
      FieldName = 'NOME'
      Size = 50
    end
    object sqlAcessosIDCRMUSUARIO: TIntegerField
      FieldName = 'IDCRMUSUARIO'
    end
    object sqlAcessosCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
    end
    object sqlAcessosIDCRMPERFIL: TIntegerField
      FieldName = 'IDCRMPERFIL'
    end
    object sqlAcessosNOMEUSU: TStringField
      FieldName = 'NOMEUSU'
      Size = 50
    end
  end
  object dtsAcessos: TDataSource
    AutoEdit = False
    DataSet = cdsAcessos
    Left = 217
    Top = 10
  end
  object dspUsu: TDataSetProvider
    DataSet = sqlUsu
    UpdateMode = upWhereKeyOnly
    Left = 80
    Top = 100
  end
  object cdsUsu: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspUsu'
    AfterScroll = cdsUsuAfterScroll
    Left = 146
    Top = 100
    object cdsUsuATIVO: TStringField
      FieldName = 'ATIVO'
      FixedChar = True
      Size = 1
    end
    object cdsUsuIDCRMUSUARIO: TIntegerField
      FieldName = 'IDCRMUSUARIO'
      Required = True
    end
    object cdsUsuMASTERUSER: TStringField
      FieldName = 'MASTERUSER'
      FixedChar = True
      Size = 1
    end
    object cdsUsuNOME: TStringField
      FieldName = 'NOME'
      Size = 60
    end
    object cdsUsuSENHA: TStringField
      FieldName = 'SENHA'
    end
    object cdsUsuUSERNAME: TStringField
      FieldName = 'USERNAME'
      Size = 15
    end
  end
  object sqlUsu: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'select ATIVO,'#13#10'IDCRMUSUARIO,'#13#10'MASTERUSER, '#13#10'NOME, '#13#10'SENHA,'#13#10'USER' +
      'NAME'#13#10'from CRMUSUARIO'#13#10'where masteruser = '#39'N'#39#13#10'and ativo = '#39'S'#39
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 21
    Top = 100
    object sqlUsuATIVO: TStringField
      FieldName = 'ATIVO'
      FixedChar = True
      Size = 1
    end
    object sqlUsuIDCRMUSUARIO: TIntegerField
      FieldName = 'IDCRMUSUARIO'
      Required = True
    end
    object sqlUsuMASTERUSER: TStringField
      FieldName = 'MASTERUSER'
      FixedChar = True
      Size = 1
    end
    object sqlUsuNOME: TStringField
      FieldName = 'NOME'
      Size = 60
    end
    object sqlUsuSENHA: TStringField
      FieldName = 'SENHA'
    end
    object sqlUsuUSERNAME: TStringField
      FieldName = 'USERNAME'
      Size = 15
    end
  end
  object dtsUsu: TDataSource
    AutoEdit = False
    DataSet = cdsUsu
    Left = 210
    Top = 104
  end
  object dspAcess: TDataSetProvider
    DataSet = sqlAcess
    Left = 79
    Top = 150
  end
  object cdsAcess: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspAcess'
    BeforePost = cdsAcessBeforePost
    OnNewRecord = cdsAcessNewRecord
    Left = 144
    Top = 150
    object cdsAcessCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsAcessCODPERFIL: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODPERFIL'
      Required = True
      Size = 10
    end
    object cdsAcessIDCRMPERFIL: TIntegerField
      FieldName = 'IDCRMPERFIL'
      Required = True
    end
    object cdsAcessNOME: TStringField
      FieldName = 'NOME'
      Size = 50
    end
    object cdsAcessSELECIONADO: TStringField
      FieldName = 'SELECIONADO'
      Required = True
      Size = 1
    end
  end
  object sqlAcess: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT G.CODCOLIGADA,'#13#10'       G.CODPERFIL,'#13#10'       G.IDCRMPERFIL' +
      ','#13#10'       G.NOME,'#13#10'       '#39'S'#39' SELECIONADO'#13#10'FROM CRMPERFIL G'#13#10'WHE' +
      'RE G.IDCRMPERFIL IN(SELECT A.IDCRMPERFIL FROM CRMACESSO A WHERE ' +
      'A.IDCRMUSUARIO = :PUSU AND A.CODCOLIGADA = :PCOLIG)'#13#10'     AND (G' +
      '.CODCOLIGADA = :PCOLIG OR G.CODCOLIGADA = 0)'#13#10#13#10'UNION ALL'#13#10#13#10'SEL' +
      'ECT G.CODCOLIGADA,'#13#10'       G.CODPERFIL,'#13#10'       G.IDCRMPERFIL,'#13#10 +
      '       G.NOME,'#13#10'       '#39'N'#39' SELECIONADO'#13#10'FROM CRMPERFIL G'#13#10'WHERE ' +
      'G.IDCRMPERFIL NOT IN(SELECT A.IDCRMPERFIL FROM CRMACESSO A WHERE' +
      ' A.IDCRMUSUARIO = :PUSU AND A.CODCOLIGADA = :PCOLIG )'#13#10'     AND ' +
      '( G.CODCOLIGADA = :PCOLIG OR G.CODCOLIGADA = 0)'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PUSU'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PUSU'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 19
    Top = 150
    object sqlAcessCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlAcessCODPERFIL: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODPERFIL'
      Required = True
      Size = 10
    end
    object sqlAcessIDCRMPERFIL: TIntegerField
      FieldName = 'IDCRMPERFIL'
      Required = True
    end
    object sqlAcessNOME: TStringField
      FieldName = 'NOME'
      Size = 50
    end
    object sqlAcessSELECIONADO: TStringField
      FieldName = 'SELECIONADO'
      Required = True
      Size = 1
    end
  end
  object dtsAcess: TDataSource
    DataSet = cdsAcess
    Left = 209
    Top = 150
  end
end
