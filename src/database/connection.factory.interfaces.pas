unit connection.factory.interfaces;

interface

uses
  FireDAC.Comp.Client;


type
  IConnectionFactory = Interface
    ['{E7B4A6E5-D66A-4126-A209-A47524C391D4}']
    function CreateConnection: TFDConnection;
  end;

implementation

end.
