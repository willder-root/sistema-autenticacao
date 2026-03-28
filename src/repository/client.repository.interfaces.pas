unit client.repository.interfaces;

interface

uses
  system.generics.collections,
  client.types;

type
  IClientRepository = interface
    ['{08238D4B-81E8-43CE-9F9D-BB1918E4B6D2}']
    function FindClientById(const id: integer): TClient;
    function List(const filter:RClientFilter): TObjectList<TClient>;
  end;

implementation

end.
