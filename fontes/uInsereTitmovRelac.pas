unit uInsereTitmovRelac;

interface

type
  TInsereTitmovRelac = class(TObject)
{$REGION 'Definicoes InsereMovRelac'}
  private
    { Private declarations }
    FCodColOrigem: Integer;
    BFCODCOLORIGEM: Boolean;
    FIdMovOrigem: Integer;
    BFIDMOVORIGEM: Boolean;
    FNSeqItmMovOrigem: Integer;
    BFNSEQITMMOVORIGEM: Boolean;
    FCodColDestino: Integer;
    BFCODCOLDESTINO: Boolean;
    FIdMovDestino: Integer;
    BFIDMOVDESTINO: Boolean;
    FNSeqItmMovDestino: Integer;
    BFNSEQITMMOVDESTINO: Boolean;
    FQuantidade: Extended;
    BFQUANTIDADE: Boolean;
    procedure SetCodColDestino(const Value: Integer);
    procedure SetIdMovDestino(const Value: Integer);
    procedure SetNSeqItmMovDestino(const Value: Integer);
    procedure SetFQuantidade(const Value: Extended);
  published
    property CODCOLORIGEM: Integer read FCodColOrigem;
    property B_CODCOLORIGEM: Boolean read BFCODCOLORIGEM;
    property IDMOVORIGEM: Integer read FIdMovOrigem;
    property B_IDMOVORIGEM: Boolean read BFIDMOVORIGEM;
    property NSEQITMMOVORIGEM: Integer read FNSeqItmMovOrigem;
    property B_NSEQITMMOVORIGEM: Boolean read BFNSEQITMMOVORIGEM;
    property CODCOLDESTINO: Integer read FCodColDestino write SetCodColDestino;
    property B_CODCOLDESTINO: Boolean read BFCODCOLDESTINO;
    property IDMOVDESTINO: Integer read FIdMovDestino write SetIdMovDestino;
    property B_IDMOVDESTINO: Boolean read BFIDMOVDESTINO;
    property NSEQITMMOVDESTINO: Integer read FNSeqItmMovDestino write SetNSeqItmMovDestino;
    property B_NSEQITMMOVDESTINO: Boolean read BFNSEQITMMOVDESTINO;
    property QUANTIDADE: Extended read FQuantidade write SetFQuantidade;
    property B_QUANTIDADE: Boolean read BFQUANTIDADE;
{$ENDREGION Definicoes InsereMovRelac}
  public
    { Public declarations }
    constructor Create(ACodColigadaOrigem, AIdMovOrigem, ANSeqItmMovOrigem: Integer); reintroduce; overload;
  end;

implementation

{ TInsereTitmovRelac }


constructor TInsereTitmovRelac.Create(ACodColigadaOrigem,
  AIdMovOrigem, ANSeqItmMovOrigem: Integer);
begin
  BFCODCOLORIGEM := true;
  FCodColOrigem := ACodColigadaOrigem;

  BFIDMOVORIGEM := true;
  FIdMovOrigem := AIdMovOrigem;

  BFNSEQITMMOVORIGEM := true;
  FNSeqItmMovOrigem := ANSeqItmMovOrigem;
end;

procedure TInsereTitmovRelac.SetCodColDestino(const Value: Integer);
begin
  BFCODCOLDESTINO := true;
  FCodColDestino := Value;
end;

procedure TInsereTitmovRelac.SetIdMovDestino(const Value: Integer);
begin
  BFIDMOVDESTINO := true;
  FIdMovDestino := Value;
end;

procedure TInsereTitmovRelac.SetNSeqItmMovDestino(const Value: Integer);
begin
  BFNSEQITMMOVDESTINO := true;
  FNSeqItmMovDestino := Value;
end;

procedure TInsereTitmovRelac.SetFQuantidade(const Value: Extended);
begin
  BFQUANTIDADE := true;
  FQuantidade := Value;
end;

end.
