unit Database;

interface
uses
  QueryInterface,
  Query,
  Connection;

Type
  TDatabase = class
    class function Query: IQuery;
  end;

implementation

{ TDatabase }

class function TDatabase.Query: IQuery;
begin
  Result := TQuery.StartQuery(TConnectionDatabase.Connect);
end;
end.
