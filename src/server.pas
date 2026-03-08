unit server;

interface

uses
  System.SysUtils,
  Horse,
  Horse.CORS,
  Horse.GBSwagger,
  GBSwagger.Model.Config,
  serverConfig;

type
  TServer = class
  private
    procedure InitialeSwagger;
    procedure StartConfig;
  public
    procedure startConsole;
    class function New: TServer;
  end;
implementation

{ TServer }

procedure TServer.InitialeSwagger;
begin
  Swagger.Config.CaseDefinition(TCaseDefinition.cdUpper);
  Swagger
    .Info
      .Title('Sistema Autenticação')
      .Description('API para Gerenciar a autenticação e permissão de usuarios')
      .TermsOfService('')
      .License
        .Name(' ')
        .URL(' ')
      .&End
    .&End
      .AddProtocol(TGBSwaggerProtocol.gbHttp)
      .AddProtocol(TGBSwaggerProtocol.gbHttps)
    .&End;

end;


class function TServer.New: TServer;
begin
  Result := Self.Create;
end;

procedure TServer.StartConfig;
begin
  THorse
    .Use(CORS)
    .Use(HorseSwagger);
end;

procedure TServer.startConsole;
begin
  TServerConfig.Instance.LoadConfiguration;
  self.StartConfig;
  self.InitialeSwagger;
  THorse.Port := TServerConfig.Instance.Porta;
  THorse.Listen(THorse.Port,
      procedure
      begin
        System.Writeln(Format('Servidor rodando na porta: %d',[THorse.Port]));
        System.Readln;
      end
    );

end;

end.
