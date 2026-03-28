program apiAutenticacao;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils,
  server in 'src\server.pas',
  Query in 'src\database\Query.pas',
  QueryInterface in 'src\database\QueryInterface.pas',
  AcessoIni in 'src\util\AcessoIni.pas',
  ServerConfig in 'src\util\ServerConfig.pas',
  database.types in 'src\types\database.types.pas',
  responseError in 'src\util\responseError.pas',
  user.types in 'src\types\user.types.pas',
  user.repository in 'src\repository\user.repository.pas',
  user.sql in 'src\sql\user.sql.pas',
  user.repository.interfaces in 'src\repository\user.repository.interfaces.pas',
  query.factory in 'src\database\query.factory.pas',
  query.factory.interfaces in 'src\database\query.factory.interfaces.pas',
  connection.factory.interfaces in 'src\database\connection.factory.interfaces.pas',
  connection.factory in 'src\database\connection.factory.pas',
  client.repository.interfaces in 'src\repository\client.repository.interfaces.pas',
  client.types in 'src\types\client.types.pas',
  client.repository in 'src\repository\client.repository.pas',
  repository.base in 'src\repository\repository.base.pas';

begin
  try
    TServer.New.startConsole;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.





