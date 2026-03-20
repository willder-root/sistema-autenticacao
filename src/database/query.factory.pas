unit query.factory;

interface

uses
  QueryInterface,
  Query,
  query.factory.interfaces,
  connection.factory.interfaces;

type
  TQueryFactory = class
  private
    FConnection: IConnectionFactory;
  public
    constructor create(connection: IConnectionFactory);
    function CreateQuery: IQuery;
  end;

implementation

{ TQueryFactory }

constructor TQueryFactory.create(connection: IConnectionFactory);
begin
  FConnection := connection;
end;

function TQueryFactory.CreateQuery: IQuery;
begin
  Result := TQuery.StartQuery(FConnection.CreateConnection);
end;

end.
