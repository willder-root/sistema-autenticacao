unit repository.base;

interface

uses
  system.classes,
  query.factory.interfaces;

type
  TRepositoryBase = class(TInterfacedObject)
  protected
    FQueryFactory: IQueryFactory;
  public
    constructor create(aQueryFactory: IQueryFactory);
  end;

implementation

{ TRepositoryBase }

constructor TRepositoryBase.create(aQueryFactory: IQueryFactory);
begin
  FQueryFactory := aQueryFactory;
end;

end.
