object frmCadIntegracaoEntradaCaixa: TfrmCadIntegracaoEntradaCaixa
  Left = 0
  Top = 0
  Caption = 'Integra'#231#227'o de Entrada - Caixas'
  ClientHeight = 368
  ClientWidth = 727
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poDesktopCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pTopo: TPanel
    Left = 0
    Top = 0
    Width = 727
    Height = 121
    Align = alTop
    TabOrder = 0
    object Label3: TLabel
      Left = 8
      Top = 8
      Width = 59
      Height = 13
      Caption = 'C'#243'd. Cliente'
    end
    object DBText1: TDBText
      Left = 8
      Top = 27
      Width = 72
      Height = 17
      DataField = 'CODCFO'
      DataSource = dmMovimentos.dsMov
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBText2: TDBText
      Left = 96
      Top = 27
      Width = 465
      Height = 17
      DataField = 'CLIENTE'
      DataSource = dmMovimentos.dsMov
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 96
      Top = 8
      Width = 33
      Height = 13
      Caption = 'Cliente'
    end
    object lblDescricao: TLabel
      Left = 439
      Top = 80
      Width = 102
      Height = 16
      Caption = 'Total de Caixas:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object GroupBox1: TGroupBox
      Left = 8
      Top = 54
      Width = 385
      Height = 55
      Caption = ' Entrada '
      TabOrder = 0
      object edtEntrada: TEdit
        Left = 3
        Top = 24
        Width = 379
        Height = 21
        TabOrder = 0
        OnKeyPress = edtEntradaKeyPress
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 328
    Width = 727
    Height = 40
    Align = alBottom
    TabOrder = 1
    object btnGravar: TJvXPButton
      Tag = 1
      Left = 519
      Top = 6
      Width = 94
      Height = 29
      Hint = 'CRMi|Gravar Pesos|0'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'Gravar Pesos'
      TabOrder = 0
      ParentShowHint = False
      ShowHint = True
      OnClick = btnGravarClick
    end
    object btnCancelar: TJvXPButton
      Tag = 1
      Left = 619
      Top = 6
      Width = 94
      Height = 29
      Hint = 'CRMi|Cancelar|0'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'Cancelar'
      TabOrder = 1
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelarClick
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 121
    Width = 727
    Height = 207
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object cxGrid1DBTableView1: TcxGridDBTableView
      PopupMenu = popItens
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.PriorPage.Enabled = False
      Navigator.Buttons.PriorPage.Visible = False
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.NextPage.Enabled = False
      Navigator.Buttons.NextPage.Visible = False
      Navigator.Buttons.Insert.Enabled = False
      Navigator.Buttons.Insert.Visible = False
      Navigator.Buttons.Append.Enabled = False
      Navigator.Buttons.Delete.Enabled = False
      Navigator.Buttons.Delete.Visible = False
      Navigator.Buttons.Edit.Enabled = False
      Navigator.Buttons.Edit.Visible = False
      Navigator.Buttons.Post.Enabled = False
      Navigator.Buttons.Post.Visible = False
      Navigator.Buttons.Cancel.Enabled = False
      Navigator.Buttons.Cancel.Visible = False
      Navigator.Buttons.Refresh.Enabled = False
      Navigator.Buttons.Refresh.Visible = False
      Navigator.Buttons.SaveBookmark.Enabled = False
      Navigator.Buttons.SaveBookmark.Visible = False
      Navigator.Buttons.GotoBookmark.Enabled = False
      Navigator.Buttons.GotoBookmark.Visible = False
      Navigator.Buttons.Filter.Enabled = False
      Navigator.Buttons.Filter.Visible = False
      FilterBox.CustomizeDialog = False
      DataController.DataSource = dsConf
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skSum
        end
        item
          Kind = skSum
        end
        item
          Kind = skSum
        end>
      DataController.Summary.SummaryGroups = <>
      DateTimeHandling.IgnoreTimeForFiltering = True
      DateTimeHandling.DateFormat = 'DD/MM/YYYY'
      DateTimeHandling.Grouping = dtgByDate
      DateTimeHandling.HourFormat = 'HH:NN:SS'
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
      OptionsView.FooterAutoHeight = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object cxGrid1DBTableView1SEQ: TcxGridDBColumn
        DataBinding.FieldName = 'SEQ'
      end
      object cxGrid1DBTableView1CODAUXILIAR: TcxGridDBColumn
        DataBinding.FieldName = 'CODAUXILIAR'
      end
      object cxGrid1DBTableView1PESO: TcxGridDBColumn
        DataBinding.FieldName = 'PESO'
      end
      object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
        DataBinding.FieldName = 'DESCRICAO'
        Width = 300
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object jvItens: TJvCaptionPanel
    Left = 112
    Top = 127
    Width = 481
    Height = 145
    Buttons = []
    Caption = 'Inclus'#227'o de Itens'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 3
    Visible = False
    object Label1: TLabel
      Left = 8
      Top = 29
      Width = 38
      Height = 13
      Caption = 'Produto'
    end
    object Label2: TLabel
      Left = 8
      Top = 75
      Width = 57
      Height = 13
      Caption = 'N'#186' de Caixa'
    end
    object Label5: TLabel
      Left = 97
      Top = 75
      Width = 23
      Height = 13
      Caption = 'Peso'
    end
    object lcbProd: TcxDBLookupComboBox
      Left = 7
      Top = 46
      DataBinding.DataField = 'IDPRD'
      DataBinding.DataSource = dtsTemp
      Properties.ImmediatePost = True
      Properties.KeyFieldNames = 'IDPRD'
      Properties.ListColumns = <
        item
          FieldName = 'CODIGOAUXILIAR'
        end
        item
          FieldName = 'DESCRICAO'
        end>
      Properties.ListSource = dtsPRD
      TabOrder = 0
      OnKeyPress = lcbProdKeyPress
      Width = 163
    end
    object lcbProd2: TcxDBLookupComboBox
      Left = 176
      Top = 46
      DataBinding.DataField = 'IDPRD'
      DataBinding.DataSource = dtsTemp
      Properties.ImmediatePost = True
      Properties.KeyFieldNames = 'IDPRD'
      Properties.ListColumns = <
        item
          FieldName = 'CODIGOAUXILIAR'
        end
        item
          FieldName = 'DESCRICAO'
        end>
      Properties.ListFieldIndex = 1
      Properties.ListSource = dtsPRD
      TabOrder = 1
      OnKeyPress = lcbProdKeyPress
      Width = 273
    end
    object dbCaixa: TDBEdit
      Left = 8
      Top = 94
      Width = 74
      Height = 21
      Color = clWhite
      DataField = 'CAIXA'
      DataSource = dtsTemp
      TabOrder = 2
      OnKeyPress = lcbProdKeyPress
    end
    object dbQtde: TDBEdit
      Left = 97
      Top = 94
      Width = 74
      Height = 21
      Color = clWhite
      DataField = 'QTDE'
      DataSource = dtsTemp
      TabOrder = 3
      OnKeyPress = lcbProdKeyPress
    end
    object btnSalvarItem: TJvXPButton
      Tag = 1
      Left = 257
      Top = 94
      Width = 94
      Height = 29
      Hint = 'CRMi|Gravar Pesos|0'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'Salvar'
      TabOrder = 4
      ParentShowHint = False
      ShowHint = True
      OnClick = btnSalvarItemClick
    end
    object btnCancelarItem: TJvXPButton
      Tag = 1
      Left = 357
      Top = 94
      Width = 94
      Height = 29
      Hint = 'CRMi|Cancelar|0'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'Cancelar'
      TabOrder = 5
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelarItemClick
    end
  end
  object sqlConf: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.*, B.DESCRICAO '#13#10'FROM ZTCONFERENCIA A'#13#10'INNER JOIN TPRD ' +
      'B ON A.CODCOLIGADA = B.CODCOLIGADA AND A.IDPRD = B.IDPRD'#13#10'WHERE ' +
      'A.CODCOLIGADA =:CODCOLIGADA'#13#10'AND A.IDMOV =:IDMOV'#13#10'AND A.CODUND =' +
      ' '#39'CX'#39
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 616
    Top = 9
    object sqlConfCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlConfIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlConfIDPRD: TIntegerField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlConfSEQ: TIntegerField
      FieldName = 'SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlConfCODAUXILIAR: TStringField
      FieldName = 'CODAUXILIAR'
      Size = 30
    end
    object sqlConfPESO: TFMTBCDField
      FieldName = 'PESO'
      Precision = 15
      Size = 4
    end
    object sqlConfSEQCONF: TIntegerField
      FieldName = 'SEQCONF'
      ProviderFlags = [pfInWhere]
    end
    object sqlConfCODUND: TStringField
      FieldName = 'CODUND'
      Size = 5
    end
    object sqlConfRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object sqlConfRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
    end
    object sqlConfRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Size = 50
    end
    object sqlConfRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
    end
    object sqlConfDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = []
      Size = 240
    end
  end
  object dspConf: TDataSetProvider
    DataSet = sqlConf
    UpdateMode = upWhereKeyOnly
    Left = 657
    Top = 9
  end
  object dsConf: TDataSource
    DataSet = cdsConf
    Left = 657
    Top = 65
  end
  object cdsConf: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Filtered = True
    Params = <>
    ProviderName = 'dspConf'
    OnNewRecord = cdsConfNewRecord
    Left = 616
    Top = 65
    object cdsConfCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsConfIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsConfIDPRD: TIntegerField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsConfSEQ: TIntegerField
      DisplayLabel = 'Sequencial'
      FieldName = 'SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsConfCODAUXILIAR: TStringField
      DisplayLabel = 'C'#243'd. Auxiliar'
      FieldName = 'CODAUXILIAR'
      Size = 30
    end
    object cdsConfPESO: TFMTBCDField
      DisplayLabel = 'Peso'
      FieldName = 'PESO'
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsConfCODUND: TStringField
      FieldName = 'CODUND'
      Size = 5
    end
    object cdsConfRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object cdsConfRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
    end
    object cdsConfRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Size = 50
    end
    object cdsConfRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
    end
    object cdsConfSEQCONF: TIntegerField
      DisplayLabel = 'Seq. Config'
      FieldName = 'SEQCONF'
      ProviderFlags = []
    end
    object cdsConfDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      ProviderFlags = []
      Size = 240
    end
    object cdsConfULTIMO: TAggregateField
      FieldName = 'ULTIMO'
      Active = True
      DisplayName = ''
      Expression = 'COUNT(CODAUXILIAR)'
    end
    object cdsConfSEQUENCIAL: TAggregateField
      FieldName = 'SEQUENCIAL'
      Active = True
      DisplayName = ''
      Expression = 'MAX(SEQCONF)'
    end
    object cdsConfSOMAPESOS: TAggregateField
      FieldName = 'SOMAPESOS'
      Active = True
      DisplayName = ''
      Expression = 'SUM(PESO)'
    end
  end
  object sqlPRD: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT A.IDPRD, B.CODIGOAUXILIAR, B.DESCRICAO'#13#10'FROM TITMMOV A (N' +
      'OLOCK)'#13#10'INNER JOIN TPRD B (NOLOCK) ON A.CODCOLIGADA = B.CODCOLIG' +
      'ADA '#13#10'AND A.IDPRD = B.IDPRD'#13#10'WHERE A.CODCOLIGADA =:CODCOLIGADA'#13#10 +
      'AND A.IDMOV =:IDMOV'#13#10'AND A.CODUND = '#39'CX'#39
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
    Params = <>
    Left = 520
    Top = 8
    object sqlPRDIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object sqlPRDCODIGOAUXILIAR: TStringField
      FieldName = 'CODIGOAUXILIAR'
    end
    object sqlPRDDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 240
    end
  end
  object popItens: TPopupMenu
    Left = 72
    Top = 232
    object Incluso1: TMenuItem
      Caption = 'Inclus'#227'o'
      OnClick = Incluso1Click
    end
    object Excluso1: TMenuItem
      Caption = 'Exclus'#227'o'
      OnClick = Excluso1Click
    end
  end
  object cdsTemp: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 432
    Top = 8
    object cdsTempIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object cdsTempCAIXA: TIntegerField
      FieldName = 'CAIXA'
    end
    object cdsTempQTDE: TFloatField
      FieldName = 'QTDE'
      DisplayFormat = '##,###,###0.00'
    end
  end
  object dtsTemp: TDataSource
    DataSet = cdsTemp
    Left = 360
    Top = 8
  end
  object dtsPRD: TDataSource
    DataSet = sqlPRD
    Left = 568
    Top = 48
  end
end
