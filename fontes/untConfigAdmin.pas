unit untConfigAdmin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, JvExComCtrls, JvComCtrls,
  Vcl.StdCtrls, Vcl.ExtCtrls;



type
  TfrmConfigAdmin = class(TForm)
    treeAcoes: TJvTreeView;
    Panel1: TPanel;
    Button1: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
    procedure pPopulaTree;
    procedure pGuardarDireitos;
  public
    { Public declarations }
  end;

var
  frmConfigAdmin: TfrmConfigAdmin;

implementation

{$R *.dfm}

uses udmConfigAdmin, untPrincipal, ActnList, ActnMan, untFuncoes,udmPrincipal;

procedure TfrmConfigAdmin.Button1Click(Sender: TObject);
begin
  self.Close;
end;

procedure TfrmConfigAdmin.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if dmConfigAdmin.cdsPermissao.IsEmpty then
    dmConfigAdmin.cdsPermissao.Append
  else
    dmConfigAdmin.cdsPermissao.edit;

  pGuardarDireitos;
  dmConfigAdmin.cdsPermissao.Post;
  dmConfigAdmin.cdsPermissao.ApplyUpdates(0);
  frmPrincipal.pSetaDireitosVisualizacao;

  FreeAndNil(dmConfigAdmin);
  frmConfigAdmin := nil;
  Action := CaFree;
end;

procedure TfrmConfigAdmin.FormCreate(Sender: TObject);
begin
  Application.CreateForm(TdmConfigAdmin,dmConfigAdmin);
  dmConfigAdmin.cdsPermissao.Open;
end;

procedure TfrmConfigAdmin.FormShow(Sender: TObject);
begin
  pPopulaTree;
end;

procedure TfrmConfigAdmin.pPopulaTree;
var
  Component :TComponent;
  I,x,y,z, posi,codcat,iCabecalho :integer;
  tn, n :TTreeNode;
  aux :string;
  cod,categoria: string;
  ListCat :TStringList;

begin
  with dmConfigAdmin do
  begin
    if not(cdsAcoes.Active) then
      cdsAcoes.CreateDataSet
    else
      cdsAcoes.EmptyDataSet;

    codCat := 1;
    Component := frmprincipal.actPrincipal;
    ListCat := TStringList.Create;


    for x := 0 to TActionManager(Component).ActionCount - 1 do
    begin
      if TAction(TActionManager(Component).Actions[x]).Category <> categoria then
      begin
        if  ListCat.IndexOf(TAction(TActionManager(Component).Actions[x]).Category) = -1 then
          ListCat.Add(TAction(TActionManager(Component).Actions[x]).Category);
      end;
      categoria :=  TAction(TActionManager(Component).Actions[x]).Category;
    end;

    z:= 0;
    for y := 0  to ListCat.Count - 1 do
    begin
      iCabecalho := 0;
      categoria := ListCat[y];
      for I := 0 to TActionManager(Component).ActionCount - 1 do
      begin
        if (TActionManager(Component).Actions[i] is TAction) and  (TAction(TActionManager(Component).Actions[i]).Category = categoria) then
        begin
          If (Length(TAction(TActionManager(Component).Actions[i]).Name) = 4) then
          begin
            if  iCabecalho = 0 then
            begin
               cdsAcoes.Append;
               cdsAcoesIndex.AsInteger := z+1;
               cdsAcoescodigo.AsString := 'T' + IntToStr(codcat);
               cdsAcoesTexto.AsString := TAction(TActionManager(Component).Actions[i]).Category;
               cdsAcoes.Post;
               codcat := codcat + 1;
            end;

            cdsAcoes.Append;
            cdsAcoesIndex.AsInteger := z+1;
            cdsAcoescodigo.AsString := TAction(TActionManager(Component).Actions[i]).Name;
            cdsAcoesTexto.AsString := TAction(TActionManager(Component).Actions[i]).Caption;
            cdsAcoes.Post;

            iCabecalho := iCabecalho + 1;
          end;
        end;
      end;
    end;

    treeAcoes.Items.Clear;

    cdsAcoes.First;
    while not(cdsAcoes.Eof) do
    begin
      cod := cdsAcoescodigo.AsString;
      aux := cdsAcoesTexto.AsString;

      if (length(cod) = 2) then
      begin
        tn := treeAcoes.Items.Add(nil,cod+'. '+aux);
        n := tn;
      end
      else if (length(cod) = 4) then
      begin
        posi := pos('-',aux);
        if (posi > 0) then
          aux := Copy(aux,posi+2,length(aux)-posi+2);

        n := treeAcoes.Items.AddChild(tn,cod+'. '+aux);
      end;
      //
      if not(cdsPermissao.FieldByName('MENUS').IsNull) then
        if (pos(cod, cdsPermissao.FieldByName('MENUS').AsString) > 0) then
          treeAcoes.Checked[n] := true;

      cdsAcoes.Next;
    end;//while

  end;//with

 // if (chkExpandido.Checked) then
    pExpandTree(treeAcoes);
end;

procedure TfrmConfigAdmin.pGuardarDireitos;
var
  I, posi :Integer;
  aux, cod :String;
begin
  aux := '';
  for I := 0 to treeAcoes.Items.Count - 1 do
  begin
    if treeAcoes.Checked[treeAcoes.Items.Item[i]] then
    begin
      cod := treeAcoes.Items.Item[i].Text;
      posi := pos('. ', cod);
      if (posi > 0) then
        cod := copy(cod,1,posi);

      aux := aux + cod;
    end;
  end;//for

  dmConfigAdmin.cdsPermissao.FieldByName('MENUS').AsString := aux;
end;

end.
