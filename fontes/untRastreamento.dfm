inherited frmRastreamento: TfrmRastreamento
  Caption = 'Rastreamento dos Movimentos'
  ClientHeight = 427
  ClientWidth = 794
  FormStyle = fsNormal
  OnShow = FormShow
  ExplicitWidth = 800
  ExplicitHeight = 456
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 408
    Width = 794
    Visible = False
  end
  object cxGrid1: TcxGrid
    Left = 393
    Top = 0
    Width = 401
    Height = 408
    Align = alClient
    TabOrder = 1
    ExplicitLeft = 98
    ExplicitTop = -63
    ExplicitWidth = 432
    ExplicitHeight = 418
    object cxGrid1DBTableView1: TcxGridDBTableView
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
      DataController.DataSource = dmMovimentos.dsRastrear
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      DateTimeHandling.IgnoreTimeForFiltering = True
      DateTimeHandling.DateFormat = 'DD/MM/YYYY'
      DateTimeHandling.Grouping = dtgByDate
      DateTimeHandling.HourFormat = 'HH:NN:SS'
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.InvertSelect = False
      OptionsSelection.MultiSelect = True
      OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object cxGrid1DBTableView1CODTMV: TcxGridDBColumn
        DataBinding.FieldName = 'CODTMV'
      end
      object cxGrid1DBTableView1TIPOMOV: TcxGridDBColumn
        DataBinding.FieldName = 'TIPOMOV'
        Width = 149
      end
      object cxGrid1DBTableView1NUMEROMOV: TcxGridDBColumn
        DataBinding.FieldName = 'NUMEROMOV'
        Width = 93
      end
      object cxGrid1DBTableView1STATUS: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS'
        Width = 79
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object Tv: TcxTreeView
    Left = 0
    Top = 0
    Width = 393
    Height = 408
    Align = alLeft
    ParentFont = False
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -11
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = []
    Style.TextStyle = []
    Style.IsFontAssigned = True
    TabOrder = 2
    OnClick = TvClick
    OnAdvancedCustomDrawItem = TvAdvancedCustomDrawItem
    OnCreateNodeClass = TvCreateNodeClass
  end
end
