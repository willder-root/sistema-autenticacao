unit query.factory.interfaces;

interface

uses
  QueryInterface;

type
  IQueryFactory = interface
    ['{B40D7AA5-6198-4734-80ED-D92900E585A3}']
    function CreateQuery: IQuery;
  end;
implementation

end.
