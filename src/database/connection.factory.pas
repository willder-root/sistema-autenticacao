unit connection.factory;

interface

uses
  FireDAC.Comp.Client,
  connection.factory.interfaces,
  serverConfig;

type
  TConnectionFactory = class(TInterfacedObject, IConnectionFactory)
  public
    function CreateConnection: TFDConnection;
    class function New: IConnectionFactory;
  end;
implementation

{ TConnectionFactory }

function TConnectionFactory.CreateConnection: TFDConnection;
var
  caminhoBanco: string;
begin
  caminhoBanco := TServerConfig.Instance.DatabaseConfig.Host + ':' +
                  TServerConfig.Instance.DatabaseConfig.CaminhoBanco;

  Result := TFDConnection.Create(nil);
  Result.ResourceOptions.SilentMode := true;
  Result.Params.DriverID := 'FB';
  Result.Params.Database := caminhoBanco;
  Result.Params.UserName := TServerConfig.Instance.DatabaseConfig.Usuario;
  Result.Params.Password := TServerConfig.Instance.DatabaseConfig.Senha;
  Result.Params.Add('CharacterSet=utf8');
end;

class function TConnectionFactory.New: IConnectionFactory;
begin
  result := self.Create;
end;

end.
