unit untMovReprovados;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkiniMaginary,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.ComCtrls;

type
  TfrmMovReprovados = class(TfrmBase)
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1CODTMV: TcxGridDBColumn;
    cxGrid1DBTableView1SITUACAO: TcxGridDBColumn;
    cxGrid1DBTableView1NUMEROMOV: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure pRegistros;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMovReprovados: TfrmMovReprovados;

implementation

{$R *.dfm}

uses udmPrincipal;

procedure TfrmMovReprovados.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmMovReprovados := nil;
end;

procedure TfrmMovReprovados.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) then
    self.close;
end;

procedure TfrmMovReprovados.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
end;

procedure TfrmMovReprovados.pRegistros;
begin
  StatusBar1.Panels.Items[0].Text := 'Registros: '+
                                     IntToStr(cxGrid1DBTableView1.DataController.DataSet.RecNo)+'/'+
                                     IntToStr(cxGrid1DBTableView1.DataController.DataSet.RecordCount);
end;

end.
