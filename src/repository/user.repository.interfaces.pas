unit user.repository.interfaces;

interface

uses
  user.types,
  system.generics.collections;

type
  IUserRepositroy = interface
    ['{E8D73F7D-26FD-4D2A-9DF9-6CB8622055DB}']
    function FindByUserId(Id: integer): TUser;
    function List(Filter: RUSerFilter): TObjectList<TUser>;
  end;

implementation

end.
