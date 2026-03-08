unit server;

interface

uses
  System.SysUtils,
  Horse,
  Horse.CORS;

type
  TServer = class
  private
    procedure StartConfig;
  public
    procedure startConsole;
    class function New: TServer;
  end;
implementation

{ TServer }

class function TServer.New: TServer;
begin
  Result := Self.Create;
end;

procedure TServer.StartConfig;
begin
  THorse.Use(CORS);
end;

procedure TServer.startConsole;
begin
  THorse.Port := 9025;
  THorse.Listen(THorse.Port,
      procedure
      begin
        System.Writeln(Format('Servidor rodando na porta: %d',[THorse.Port]));
        System.Readln;
      end
    );

end;

end.
