unit Connection;

interface

uses
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Error,
  FireDAC.UI.Intf,
  FireDAC.Phys.Intf,
  FireDAC.Stan.Def,
  FireDAC.Stan.Pool,
  FireDAC.Stan.Async,
  FireDAC.Phys,
  Data.DB,
  FireDAC.Comp.Client,
  Firedac.DApt,
  FireDAC.Phys.FB,
  FireDAC.Phys.FBDef,
  serverConfig;

type
  TConnectionDatabase = class
    class function Connect : TFDConnection;
  end;

implementation

class function TConnectionDatabase.Connect: TFDConnection;
var
  caminhoBanco: string;
begin
  caminhoBanco := TServerConfig.Instance.DatabaseConfig.Host + ':' +
                  TServerConfig.Instance.DatabaseConfig.CaminhoBanco;

  Result := TFDConnection.Create(nil);
  Result.Params.DriverID := 'FB';
  Result.Params.Database := caminhoBanco;
  Result.Params.UserName := TServerConfig.Instance.DatabaseConfig.Usuario;
  Result.Params.Password := TServerConfig.Instance.DatabaseConfig.Senha;
  Result.Params.Add('CharacterSet=utf8');
end;

end.
