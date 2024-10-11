unit untRastreamento;

interface

uses
 Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,Data.SqlExpr, Vcl.ComCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore,
  dxSkiniMaginary, cxContainer, cxEdit, cxTreeView, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, Data.DB,
  cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, untBase;

type
  TMyTreeNode = class(TTreeNode)
  private
    fID : Integer;
  public
    property ID : Integer read fID write fID;
  end;
  TfrmRastreamento = class(TfrmBase)
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1CODTMV: TcxGridDBColumn;
    cxGrid1DBTableView1TIPOMOV: TcxGridDBColumn;
    cxGrid1DBTableView1NUMEROMOV: TcxGridDBColumn;
    cxGrid1DBTableView1STATUS: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    Tv: TcxTreeView;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure TvClick(Sender: TObject);
    procedure TvAdvancedCustomDrawItem(Sender: TCustomTreeView; Node: TTreeNode;
      State: TCustomDrawState; Stage: TCustomDrawStage; var PaintImages,
      DefaultDraw: Boolean);
    procedure TvCreateNodeClass(Sender: TCustomTreeView;
      var NodeClass: TTreeNodeClass);
  private
    { Private declarations }
    procedure ProcuraMov( nIdMov : Integer; n : TTreeNode );
  public
    { Public declarations }
    IdOrcamento :Integer;
  end;

var
  frmRastreamento: TfrmRastreamento;

implementation
uses untfuncoes,udmMovimentos;

{$R *.dfm}

procedure TfrmRastreamento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmRastreamento := nil;
end;

procedure TfrmRastreamento.FormShow(Sender: TObject);
var qAux, qSelect2 : TSQLquery;
    n,n2,n3,n4:TMyTreeNode;
    idmov : integer;
    sAux,sIdMov: String;
    bContinua :Boolean;
begin
   inherited;
   TV.Style.TextStyle := TV.Style.TextStyle + [fsBold];
   n :=  TMyTreeNode(TV.Items.AddChild(NIL, IntToStr(fgetcoligada) + ' - ' + fGetNomeColigada )) ;
   TV.Style.TextStyle := TV.Style.TextStyle - [fsBold];

   sIdMov := dmmovimentos.cdsMovIDMOV.AsString;


   CriaQuery(qAux);
   bContinua := True;

   while bContinua do
   begin
     qAux.Close;
     qAux.SQL.Clear;
     qAux.SQL.Add(' SELECT IDMOVORIGEM FROM TMOVRELAC WHERE IDMOVDESTINO = ' + sIdMov);
     qAux.SQL.Add(' AND CODCOLDESTINO = ' + IntToStr(fGetColigada) );
     qAux.Open;

     if not qAux.IsEmpty then
     begin
       sIdMov := qAux.Fields[0].AsString;
       bContinua := True;
     end
     else
       bContinua := False;
   end;

   qAux.Close;
   qAux.SQL.Clear;
   qAux.SQL.Add(' SELECT IDMOV,CODTMV,NUMEROMOV,SERIE FROM TMOV WHERE IDMOV = ' + sIdMov );
   qAux.SQL.Add(' AND CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND STATUS <> ''C''' );
   qAux.Open;


   n2 := TMyTreeNode(TV.Items.AddChild(n, qAux.FieldByName('CODTMV').AsString + ' - ' + qAux.FieldByName('SERIE').AsString + ' - ' +  qAux.FieldByName('NUMEROMOV').AsString )) ;
   n2.ID :=  qAux.FieldByName('IDMOV').AsInteger;

   ProcuraMov(StrToInt(sIdMov),n2);

   TV.FullExpand;
   FreeAndNil(qAux);
end;

// função recursive para percorrer os movimentos gerados após o 2.1.30


procedure TfrmRastreamento.ProcuraMov( nIdMov : Integer; n : TTreeNode );
var qSelect : TSQLquery;
    nAux :  TMyTreeNode;
begin
   CriaQuery(qSelect);

   qSelect.Close;
   qSelect.SQL.Clear;
   qSelect.SQL.Add( ' SELECT M.CODTMV, M.NUMEROMOV, M.SERIE, M.IDMOV, M.DATAMOVIMENTO, CAMPOLIVRE1 MOTORISTA,  ' );

   qSelect.SQL.Add( ' ( SELECT T.NOME FROM TTRA T(NOLOCK) WHERE T.CODTRA = M.CODTRA AND T.CODCOLIGADA = M.CODCOLIGADA ) TRANSPORTADORA  ' );

   qSelect.SQL.Add( ' FROM TMOVRELAC R(NOLOCK), TMOV M(NOLOCK) ' );
   qSelect.SQL.Add( ' WHERE R.IDMOVORIGEM = '+IntToStr(nIdMov)+' AND R.CODCOLORIGEM = '+IntToStr( fgetcoligada ) );
   qSelect.SQL.Add( ' AND M.IDMOV = R.IDMOVDESTINO AND M.CODCOLIGADA = R.CODCOLDESTINO AND M.STATUS <> '+QuotedStr( 'C') );
   qSelect.Open;

   while not qSelect.Eof do
   begin

      nAux := TMyTreeNode(TV.Items.AddChild(n,
                 qSelect.FieldByName('CODTMV').AsString+ ' - ' +
                 qSelect.FieldByName('SERIE').AsString + ' - ' +
                 qSelect.FieldByName('NUMEROMOV').AsString

               )) ;

      nAux.ID :=  qSelect.FieldByName('IDMOV').AsInteger;

      ProcuraMov( qSelect.FieldByName('IDMOV').AsInteger, nAux );

      qSelect.Next;

   end;

   qSelect.Close;

   FreeAndNil(qSelect);
end;


procedure TfrmRastreamento.TvAdvancedCustomDrawItem(Sender: TCustomTreeView;
  Node: TTreeNode; State: TCustomDrawState; Stage: TCustomDrawStage;
  var PaintImages, DefaultDraw: Boolean);
begin
  if Node.IsFirstNode then
    node.TreeView.Canvas.Font.Style := node.TreeView.Canvas.Font.Style + [fsBold]
  else
    node.TreeView.Canvas.Font.Style := node.TreeView.Canvas.Font.Style - [fsBold]
end;


procedure TfrmRastreamento.TvClick(Sender: TObject);
begin
  dmMovimentos.cdsRastrear.Close;
  dmMovimentos.sqlRatrear.Params[0].AsInteger := TMyTreeNode(tv.items.Item[tv.Selected.AbsoluteIndex]).ID;
  dmMovimentos.sqlRatrear.Params[1].AsInteger := fgetcoligada;
  dmMovimentos.cdsRastrear.Open;
end;

procedure TfrmRastreamento.TvCreateNodeClass(Sender: TCustomTreeView;
  var NodeClass: TTreeNodeClass);
begin
  inherited;
  NodeClass := TMyTreeNode;
end;

end.
