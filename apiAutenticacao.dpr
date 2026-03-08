program apiAutenticacao;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils,
  server in 'src\server.pas';

begin
  try
    TServer.New.startConsole;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.
