unit uInsereMovRelac;

interface

type
  TInsereMovRelac = class(TObject)
{$REGION 'Definicoes InsereMovRelac'}
  private
    { Private declarations }
    FCodColOrigem: Integer;
    BFCODCOLORIGEM: Boolean;
    FIdMovOrigem: Integer;
    BFIDMOVORIGEM: Boolean;
    FCodColDestino: Integer;
    BFCODCOLDESTINO: Boolean;
    FIdMovDestino: Integer;
    BFIDMOVDESTINO: Boolean;
    FTipoRelac: String;
    BFTIPORELAC: Boolean;
    FIdProcesso: Integer;
    BFIDPROCESSO: Boolean;
    procedure SetCodColDestino(const Value: Integer);
    procedure SetIdMovDestino(const Value: Integer);
    procedure SetTipoRelac(const Value: String);
    procedure SetIdProcesso(const Value: Integer);
  published
    property CODCOLORIGEM: Integer read FCodColOrigem;
    property B_CODCOLORIGEM: Boolean read BFCODCOLORIGEM;
    property IDMOVORIGEM: Integer read FIdMovOrigem;
    property B_IDMOVORIGEM: Boolean read BFIDMOVORIGEM;
    property CODCOLDESTINO: Integer read FCodColDestino write SetCodColDestino;
    property B_CODCOLDESTINO: Boolean read BFCODCOLDESTINO;
    property IDMOVDESTINO: Integer read FIdMovDestino write SetIdMovDestino;
    property B_IDMOVDESTINO: Boolean read BFIDMOVDESTINO;
    property TIPORELAC: String read FTipoRelac write SetTipoRelac;
    property B_TIPORELAC: Boolean read BFTIPORELAC;
    property IDPROCESSO: Integer read FIdProcesso write SetIdProcesso;
    property B_IDPROCESSO: Boolean read BFIDPROCESSO;

{$ENDREGION Definicoes InsereMovRelac}
  public
    { Public declarations }
    constructor Create(ACodColigadaOrigem, AIdMovOrigem: Integer); reintroduce; overload;
  end;


implementation

{ TInsereMovRelac }

constructor TInsereMovRelac.Create(ACodColigadaOrigem,
  AIdMovOrigem: Integer);
begin
  BFCODCOLORIGEM := true;
  FCodColOrigem := ACodColigadaOrigem;

  BFIDMOVORIGEM := true;
  FIdMovOrigem := AIdMovOrigem;
end;

procedure TInsereMovRelac.SetCodColDestino(const Value: Integer);
begin
  BFCODCOLDESTINO := true;
  FCodColDestino := Value;
end;

procedure TInsereMovRelac.SetIdMovDestino(const Value: Integer);
begin
  BFIDMOVDESTINO := true;
  FIdMovDestino := Value;
end;

procedure TInsereMovRelac.SetIdProcesso(const Value: Integer);
begin
  BFIDPROCESSO := true;
  FIdProcesso := Value;
end;

procedure TInsereMovRelac.SetTipoRelac(const Value: String);
begin
  BFTIPORELAC := true;
  FTipoRelac := Value;
end;

end.
