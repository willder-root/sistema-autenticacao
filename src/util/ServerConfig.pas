unit ServerConfig;

interface

uses
  database.types;

type
  TServerConfig = class
  private

    FPorta: Integer;
    FDatabaseConfig: TDatabaseConfig;

    constructor Create;
    destructor Destroy; override;
    class procedure Release;
    class function GetInstance: TServerConfig; static;
    class var FInstance: TServerConfig;
  public
    property Porta: Integer read FPorta;
    property DatabaseConfig: TDatabaseConfig read FDatabaseConfig;
    procedure LoadConfiguration;

    class property Instance: TServerConfig read GetInstance;
  end;

implementation

uses
  AcessoIni;

{ TServerConfig }

constructor TServerConfig.Create;
begin
  inherited Create;
  FDatabaseConfig := TDatabaseConfig.Create;
end;

destructor TServerConfig.Destroy;
begin
  FDatabaseConfig.Free;
  inherited;
end;

class function TServerConfig.GetInstance: TServerConfig;
begin
  if not Assigned(FInstance) then
    FInstance := TServerConfig.Create;

  Result := FInstance;
end;

procedure TServerConfig.LoadConfiguration;
begin
  FPorta := TAcessoIni.LerIntegerIni('API', 'PORTA');

  FDatabaseConfig.Usuario := TAcessoIni.LerStringIni('DATABASE', 'USUARIO');
  FDatabaseConfig.Porta := TAcessoIni.LerIntegerIni('DATABASE', 'PORTA');
  FDatabaseConfig.Host := TAcessoIni.LerStringIni('DATABASE', 'HOST');
  FDatabaseConfig.Nome := TAcessoIni.LerStringIni('DATABASE', 'NOME');
  FDatabaseConfig.Senha := TAcessoIni.LerStringIni('DATABASE', 'SENHA');
  FDatabaseConfig.CaminhoBanco := TAcessoIni.LerStringIni('DATABASE', 'CAMINHO_BANCO');
end;

class procedure TServerConfig.Release;
begin
  FInstance.Free;
  FInstance := nil;
end;

initialization

finalization
  TServerConfig.Release;

end.
