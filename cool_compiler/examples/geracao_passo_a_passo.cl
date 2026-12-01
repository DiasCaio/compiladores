-- Programa acompanhado passo a passo na apresentacao da geracao de codigo:
-- new Cachorro, o _init do pai, o despachante de som() e o out_string.
-- Imprime "au".

class Animal {
  idade : Int <- 3;
  som() : String { "..." };
};
class Cachorro inherits Animal {
  som() : String { "au" };
};
class Main inherits IO {
  main() : Object {
    let a : Animal <- new Cachorro
    in out_string(a.som())
  };
};
