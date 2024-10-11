unit untPrincipal;

interface

uses Windows, Forms, Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer,
  cxEdit, ImgList, Controls, Classes, ActnList, ActnMan, ComCtrls, StdCtrls,
  ActnCtrls, Ribbon, ToolWin, ActnMenus, RibbonActnMenus,
  RibbonLunaStyleActnCtrls, jpeg, cxImage, ExtCtrls, StdActns,
  PlatformDefaultStyleActnCtrls, System.Actions,
  Vcl.RibbonObsidianStyleActnCtrls, Vcl.ScreenTips, Vcl.Graphics, Data.FMTBcd,
  Data.SqlExpr, Data.DB,Datasnap.Provider,
  Datasnap.DBClient,DBXcommon,
  DBCtrls, frxClass,dxSkinTheAsphaltWorld,dxBar, cxClasses, dxRibbon,
  dxBarApplicationMenu, Vcl.Menus, dxGDIPlusClasses,dxRibbonForm,ShellApi,
  dxSkinsdxRibbonPainter, dxBarExtDBItems, dxBarExtItems,Variants,
  dxRibbonSkins, dxSkinsCore, dxSkinsdxBarPainter, dxSkiniMaginary, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxPC, dxSkinscxPCPainter,
  cxPCdxBarPopupMenu, dxTabbedMDI;

type
  TfrmPrincipal = class(TdxRibbonForm)
    StatusBar1: TStatusBar;
    imgMenu: TcxImageList;
    actPrincipal: TActionManager;
    A001: TAction;
    A00101: TAction;
    A00102: TAction;
    A00103: TAction;
    A00104: TAction;
    A00105: TAction;
    A00106: TAction;
    A002: TAction;
    A00201: TAction;
    A00202: TAction;
    A00203: TAction;
    A00204: TAction;
    A00205: TAction;
    A003: TAction;
    A00305: TAction;
    actTrocaUsu: TAction;
    actTrocaEmpresa: TAction;
    actTrocaSenha: TAction;
    actSair: TAction;
    A004: TAction;
    A015: TAction;
    A01501: TAction;
    A01502: TAction;
    A01503: TAction;
    A01504: TAction;
    A01505: TAction;
    A01506: TAction;
    A01507: TAction;
    A01508: TAction;
    A01509: TAction;
    actRibbon: TActionManager;
    WindowClose1: TWindowClose;
    WindowCascade1: TWindowCascade;
    WindowTileHorizontal1: TWindowTileHorizontal;
    WindowTileVertical1: TWindowTileVertical;
    WindowMinimizeAll1: TWindowMinimizeAll;
    WindowArrange1: TWindowArrange;
    SmallImages: TImageList;
    SmallDisabledImages: TImageList;
    LargeDisabledImages: TImageList;
    LargeImages: TImageList;
    dxBarManager1: TdxBarManager;
    dxBarManager1Bar1: TdxBar;
    dxBarLargeButton1: TdxBarLargeButton;
    dxBarLargeButton10: TdxBarLargeButton;
    dxBarSeguranca: TdxBar;
    dxBarParametros: TdxBar;
    dxBarJanela: TdxBar;
    btnPerfil: TdxBarLargeButton;
    btnAcesso: TdxBarLargeButton;
    btnUsuario: TdxBarLargeButton;
    btnParametros: TdxBarLargeButton;
    dxBarLargeButton19: TdxBarLargeButton;
    dxBarButton2: TdxBarButton;
    dxBarButton3: TdxBarButton;
    dxBarButton5: TdxBarButton;
    dxBarButton7: TdxBarButton;
    dxBarButton8: TdxBarButton;
    btnGerador: TdxBarLargeButton;
    dxBarApplicationMenu1: TdxBarApplicationMenu;
    dxBarLargeButton22: TdxBarLargeButton;
    dxBarLargeButton23: TdxBarLargeButton;
    dxBarLargeButton24: TdxBarLargeButton;
    dxBarRelatorios: TdxBar;
    Image24: TcxImageList;
    mImport: TMemo;
    memDetalhes: TMemo;
    imgCRM: TImage;
    ribMenu: TdxRibbon;
    ribMenuGerencial: TdxRibbonTab;
    ribMenuRelatorios: TdxRibbonTab;
    dxBarSubItem1: TdxBarSubItem;
    dxBarButton1: TdxBarButton;
    dxBarLargeButton2: TdxBarLargeButton;
    btnFinanceiro: TdxBarLargeButton;
    dxBarLargeButton3: TdxBarLargeButton;
    btnEntradaSaida: TdxBarLargeButton;
    btnAnaliseCli: TdxBarLargeButton;
    A005: TAction;
    dxBarLargeButton7: TdxBarLargeButton;
    dxBarButton4: TdxBarButton;
    dxtab: TdxTabbedMDIManager;
    ribMenuOperacoes: TdxRibbonTab;
    A019: TAction;
    dxbarEntradaSaida: TdxBar;
    A01901: TAction;
    A01902: TAction;
    A01903: TAction;
    A01904: TAction;
    A01905: TAction;
    btnMovimentos: TdxBarLargeButton;
    btnMedicao: TdxBarLargeButton;
    btnDiarioObras: TdxBarLargeButton;
    btnCliFor: TdxBarLargeButton;
    btnApropriacao: TdxBarLargeButton;
    A01906: TAction;
    A01907: TAction;
    btnRessuprimento: TdxBarLargeButton;
    dxBarSubItem2: TdxBarSubItem;
    btnProdutos: TdxBarLargeButton;
    A01908: TAction;
    btnContrato: TdxBarLargeButton;
    btnAvancoFisico: TdxBarLargeButton;
    btnAcompObras: TdxBarLargeButton;
    A029: TAction;
    dxBarLargeButton4: TdxBarLargeButton;
    dxBarLargeButton5: TdxBarLargeButton;
    dxBarLargeButton6: TdxBarLargeButton;
    A01909: TAction;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormResize(Sender: TObject);
    procedure A001Execute(Sender: TObject);
    procedure A002Execute(Sender: TObject);
    procedure A003Execute(Sender: TObject);
    procedure imgCRMClick(Sender: TObject);
    procedure actSairExecute(Sender: TObject);
    procedure actTrocaEmpresaExecute(Sender: TObject);
    procedure actTrocaSenhaExecute(Sender: TObject);
    procedure actTrocaUsuExecute(Sender: TObject);
    procedure A004Execute(Sender: TObject);
    procedure A015Execute(Sender: TObject);
    procedure cdsFolderReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure dxBarLookupCombo3KeyValueChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure dxBarButton35Click(Sender: TObject);
    procedure dxBarButton30Click(Sender: TObject);
    procedure dxBarButton8Click(Sender: TObject);
    procedure A005Execute(Sender: TObject);
    procedure actRibbonExecute(Action: TBasicAction; var Handled: Boolean);
    procedure A019Execute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    trocandoEmpresa,flag_comp_Enter,flag_comp,flag_cancela,flag_permiteglobal:boolean;
    TipoMov,Motivo :String;
    IdMotivo,Filial :Integer;
    bFiltroOK :Boolean;

    Procedure pSetaAmbiente;
    Procedure pSetaDireitosMenus;
    Procedure pSetaDireitosVisualizacao;
    Function fGetVersao(Par :String):String;

  end;

var
  frmPrincipal: TfrmPrincipal;

{*******************************************************************************
   MUDAR SEMPRE AQUI PARA CONTROLE DE VERSÃO DO APLICATIVO E SCRIPT PARA
   ATUALIZAR O B.D. E CONTROLAR VERSÃO DO BANCO.
*******************************************************************************}
//Const
//  VersaoAplicativo :String = '2.0.0.0';
//  VersaoBDAbilitado :String = '2.0.0.0';
{******************************************************************************}

implementation

uses udmPrincipal, untLogin, untVisaoUsuarios, untSetaEmpresa, SysUtils,
  untVisaoPerfil, untVisaoAcessos, untFuncoes, untTrocaSenha,untParametros,
  untGeradorRel,udmParametros, untFiltroTipMov, untVisaoMovimentos;

{$R *.dfm}

procedure TfrmPrincipal.A003Execute(Sender: TObject);
begin
  if MDIChildCount > 0 then
    ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoAcessos,frmVisaoAcessos);
end;

procedure TfrmPrincipal.A004Execute(Sender: TObject);
begin
  if MDIChildCount > 0 then
    ExecuteAction(WindowMinimizeAll1);
  pAbreCadastro(TfrmParametros,frmParametros);
end;

procedure TfrmPrincipal.A005Execute(Sender: TObject);
begin
   if dxtab.Active then
     dxtab.Active := False
   else
     dxtab.Active := True;
end;

procedure TfrmPrincipal.A015Execute(Sender: TObject);
begin
  pAbreCadastro(TfrmGeradorRel,frmGeradorRel);
end;

procedure TfrmPrincipal.A019Execute(Sender: TObject);
begin
  if MDIChildCount > 0 then
    ExecuteAction(WindowMinimizeAll1);

  pAbreCadastro(TFrmFiltroTipMov,FrmFiltroTipMov);
  if bFiltroOK then
     pAbreVisao(TfrmVisaoMovimentos,frmVisaoMovimentos);
end;

procedure TfrmPrincipal.actRibbonExecute(Action: TBasicAction;
  var Handled: Boolean);
begin
   if not (Action.Name = 'WindowClose1') then
    dxtab.Active := False;
end;

procedure TfrmPrincipal.actSairExecute(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TfrmPrincipal.actTrocaEmpresaExecute(Sender: TObject);
var
 i :Integer;
 qAux :TSQLQuery;
begin
  trocandoEmpresa := True;

  for i := 0 to Screen.FormCount-1 do
  begin
    if Screen.Forms[ i ] <> self then
      Screen.Forms[ i ].Close;
  end;

  if frmSetaEmpresa = nil then
    Application.CreateForm(TfrmSetaEmpresa, frmSetaEmpresa);
  frmSetaEmpresa.ShowModal;
//  frmPrincipal.ribMenuTab2.Visible := (fGetColigada <> 14) or (dmPrincipal.cdsUsuario.FieldByName('MASTERUSER').AsString = 'S') ;
//  frmPrincipal.ribMenuTab3.Visible := (fGetColigada <> 14) or (dmPrincipal.cdsUsuario.FieldByName('MASTERUSER').AsString = 'S') ;

  CriaQuery(qAux);
  qAux.SQL.Clear;
  qAux.SQL.Add('SELECT ISNULL(INTEIRO,0) FROM FPARAM WHERE ID = 78 AND CODCOLIGADA = ' + IntToStr(fGetColigada));
  qAux.Open;

  frmPrincipal.flag_permiteglobal := qAux.Fields[0].AsInteger = 1;
  FreeAndNil(qAux);
end;

procedure TfrmPrincipal.actTrocaSenhaExecute(Sender: TObject);
begin
  Application.CreateForm(TfrmTrocaSenha, frmTrocaSenha);
  frmTrocaSenha.userName := dmprincipal.cdsUsuario.FieldByName('NOME').AsString;
  frmTrocaSenha.userPass := dmprincipal.cdsUsuario.FieldByName('USERNAME').AsString;
  frmTrocaSenha.userID   := dmPrincipal.cdsUsuario.FieldByName('IDCRMUSUARIO').AsString;
  frmTrocaSenha.Caption := 'Trocar Senha';
  frmTrocaSenha.ShowModal;
end;

procedure TfrmPrincipal.actTrocaUsuExecute(Sender: TObject);
var
  i, result :Integer;
begin
  for i := 0 to Screen.FormCount-1 do
  begin
    if Screen.Forms[ i ] <> self then
      Screen.Forms[ i ].Close;
  end;

  frmLogin := TfrmLogin.Create(Self);
  result := frmLogin.ShowModal;

  if result = 7 then
    try
      frmLogin.Close;
      Application.Terminate;
    except
    end
  else
  begin
    frmLogin.close;
    //frmPrincipal.Show;

    frmPrincipal.trocandoEmpresa := false;
{    if dmPrincipal.cdsUsuario.FieldByName('SKIN').AsString <> '' then
    begin
      dmPrincipal.dxSkinController1.SkinName := dmPrincipal.cdsUsuario.FieldByName('SKIN').AsString;
      frmPrincipal.ribMenu.ColorSchemeName := dmPrincipal.dxSkinController1.SkinName;
    end;    }

    Application.CreateForm(TfrmSetaEmpresa, frmSetaEmpresa);
    frmSetaEmpresa.ShowModal;
    dmPrincipal.pAbreFormAtrasados;
    dmPrincipal.pAbreFormPedProg
  end;
  pSetaAmbiente;
  //Release;// hide the active form
end;

procedure TfrmPrincipal.cdsFolderReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
   showmessage(E.Message);
end;

procedure TfrmPrincipal.dxBarButton30Click(Sender: TObject);
begin
  if ribMenu.ShowTabGroups  then
    ribMenu.ShowTabGroups := False
  else
    ribMenu.ShowTabGroups := True;
end;

procedure TfrmPrincipal.dxBarButton35Click(Sender: TObject);
begin
  ShellExecute(Handle, 'OPEN', 'calc.exe', nil, nil, sw_shownormal);
end;

procedure TfrmPrincipal.dxBarButton8Click(Sender: TObject);
begin
  if ribMenu.ShowTabGroups  then
    ribMenu.ShowTabGroups := False
  else
    ribMenu.ShowTabGroups := True;
end;

procedure TfrmPrincipal.dxBarLookupCombo3KeyValueChange(Sender: TObject);
begin
 { dmPrincipal.dxSkinController1.SkinName := dxBarLookupCombo3.Text;
  ribMenu.ColorSchemeName := dxBarLookupCombo3.Text;
  SQLExecute('UPDATE CRMUSUARIO SET SKIN = ' + QuotedStr(dxBarLookupCombo3.Text) +
             ' WHERE IDCRMUSUARIO = ' + IntToStr(fGetUsuario));      }
end;

function TfrmPrincipal.fGetVersao(Par: String): String;
var
 qAux :TSQLQuery;
begin
  CriaQuery(qAux);
  qAux.SQL.Add(' SELECT VERSAOBD FROM CRMVERSAO ');
  qAux.Open;

  if (Par = 'A') then
    Result := VersaoExe
  else if (Par = 'B') then
    Result := qAux.Fields[0].AsString
  else
  begin
    Result := '';
    raise Exception.Create('Parâmetro inválido.');
  end;
  qAux.Close;
  FreeAndNil(qAux);
end;

procedure TfrmPrincipal.A002Execute(Sender: TObject);
begin
   if MDIChildCount > 0 then
    ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoPerfil,frmVisaoPerfil);
end;

procedure TfrmPrincipal.A001Execute(Sender: TObject);
begin
  if MDIChildCount > 0 then
    ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoUsuarios,frmVisaoUsuarios);
end;

procedure TfrmPrincipal.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  dmPrincipal.Conn.close;
  Application.Terminate;
end;

procedure TfrmPrincipal.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var
 I :Integer;
begin
   if (Abs(GetKeyState(VK_SHIFT)) <> 127) and (Abs(GetKeyState(VK_SHIFT)) <> 128) then
    IF Application.MessageBox('Deseja Realmente Sair do Sistema ?','CRM', mb_YesNo + MB_ICONQUESTION )= idYes then
    begin
      for  I := 0 to Screen.FormCount-1 do
      if Screen.Forms[I].Name <> 'frmPrincipal' then
        Screen.Forms[I].Close;
      Release;
    end
    else
      CanClose := false;
end;

procedure TfrmPrincipal.FormResize(Sender: TObject);
begin
  imgCRM.Top := round(((self.Height - ribMenu.Height - StatusBar1.Height)/2) - (imgCRM.Height / 2)) + ribMenu.Height;
  imgCRM.Left := round((self.Width/2) - (imgCRM.Width/2));
end;

procedure TfrmPrincipal.imgCRMClick(Sender: TObject);
begin
  imgCRM.SendToBack;
end;

procedure TfrmPrincipal.pSetaAmbiente;
var
  qAux :TSQLQuery;
begin
  frmPrincipal.Caption := 'CRMi -'{Fixo}+
                 //    'BAS'+{nome sistema}
                     '   (Empresa: '+dmPrincipal.cdsEmpresa.FieldByName('NOMEFANTASIA').AsString+')';
  StatusBar1.Panels.Items[0].Text := 'CRMi';//Fixo
  StatusBar1.Panels.Items[1].Text := 'Versão: '+ VersaoExe;
  StatusBar1.Panels.Items[2].Text := 'BD: '+dmPrincipal.cdsVersao.FieldByName('VERSAOBD').AsString;
  StatusBar1.Panels.Items[3].Text := 'Base: '+dmPrincipal.Conn.ConnectionName;
  StatusBar1.Panels.Items[4].Text := 'Usuário: '+dmPrincipal.cdsUsuario.FieldByName('NOME').AsString;

  pSetaDireitosMenus;

  dmPrincipal.cdsParametros.Close;
  dmPrincipal.cdsParametros.Params[0].AsInteger := fGetColigada;
  dmPrincipal.cdsParametros.Open;
end;

procedure TfrmPrincipal.pSetaDireitosMenus;
var
  Component: TComponent;
  I: Integer;
  act :string;
  status :boolean;
begin
  if (dmPrincipal.cdsUsuario.FieldByName('MASTERUSER').AsString = 'S') then
    status := true
  else
    status := false;

  Component := frmprincipal.actPrincipal;
  for I := 0 to TActionManager(Component).ActionCount-1 do
    if TActionManager(Component).Actions[i] is TAction then
      If (TAction(TActionManager(Component).Actions[i]).Category <> 'Basico') then
        TAction(TActionManager(Component).Actions[i]).Enabled := status;

  if (dmPrincipal.cdsUsuario.FieldByName('MASTERUSER').AsString = 'S') then
    exit;

  with dmPrincipal.cdsDireitos do
  begin
    close;
    Params.ParamByName('PCOLIG').AsInteger := fGetColigada;
    Params.ParamByName('PUSU').AsInteger := fGetUsuario;
    Open;

    First;
    while not(Eof) do
    begin
      for I := 0 to TActionManager(Component).ActionCount-1 do
      begin
        if TActionManager(Component).Actions[i] is TAction then
        begin
          act := TAction(TActionManager(Component).Actions[i]).Name;
          If (Pos(act, FieldByName('MENUS').AsString) > 0) then
            TAction(TActionManager(Component).Actions[i]).Enabled := true;
        end;
      end;//for

      next;
    end;//while

  end;//with
end;

procedure TfrmPrincipal.pSetaDireitosVisualizacao;
var
  Component: TComponent;
  I: Integer;
  act :string;
  status :boolean;
begin
  status := false;

  Component := frmprincipal.actPrincipal;
  for I := 0 to TActionManager(Component).ActionCount-1 do
    if TActionManager(Component).Actions[i] is TAction then
      If (TAction(TActionManager(Component).Actions[i]).Category <> 'Basico') then
        TAction(TActionManager(Component).Actions[i]).Visible := status;

  ribMenuGerencial.Visible  := False;
  ribMenuRelatorios.Visible := False;
  ribMenuOperacoes.Visible  := false;


  with dmPrincipal.cdsPermissao do
  begin
    close;
    Open;

    First;
    while not(Eof) do
    begin
      if (Pos('T1.', FieldByName('MENUS').AsString) > 0)then
        ribMenuGerencial.Visible := True
      else
        ribMenuGerencial.Visible := False;


      if (Pos('T2.', FieldByName('MENUS').AsString) > 0)then
        ribMenuRelatorios.Visible := True
      else
        ribMenuRelatorios.Visible := False;


      if (Pos('T4.', FieldByName('MENUS').AsString) > 0)then
        ribMenuOperacoes.Visible := True
      else
        ribMenuOperacoes.Visible := False;



      for I := 0 to TActionManager(Component).ActionCount-1 do
      begin
        if TActionManager(Component).Actions[i] is TAction then
        begin
          act := TAction(TActionManager(Component).Actions[i]).Name;
          If (Pos(act, FieldByName('MENUS').AsString) > 0) then
            TAction(TActionManager(Component).Actions[i]).Visible := true;
        end;
      end;//for
      next;
    end;//while

    for I := 0 to dxBarManager1.Bars.Count- 1 do
    begin
      if dxBarManager1.Bars[i].ItemLinks.VisibleItemCount = 0 then
        dxBarManager1.Bars[i].Visible := False
      else
         dxBarManager1.Bars[i].Visible := True;
    end;


    for I := 0 to ribMenu.Tabs.Count - 1 do
    begin
      if (ribMenu.Tabs[i].Visible) then
      begin
         ribMenu.Tabs[i].Active := True;
         break;
      end;
    end;


  //   if  dxBarCadastros.ItemLinks.VisibleItemCount = 0 then
  //   dxBarCadastros.Visible := False;
  end;//with
end;


end.
