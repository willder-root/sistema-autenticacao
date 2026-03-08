program apiAutenticacao;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils,
  server in 'src\server.pas',
  Connection in 'src\database\Connection.pas',
  Database in 'src\database\Database.pas',
  Query in 'src\database\Query.pas',
  QueryInterface in 'src\database\QueryInterface.pas',
  AcessoIni in 'src\util\AcessoIni.pas',
  ServerConfig in 'src\util\ServerConfig.pas',
  database.types in 'src\types\database.types.pas',
  responseError in 'src\util\responseError.pas';

begin
  try
    TServer.New.startConsole;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.





