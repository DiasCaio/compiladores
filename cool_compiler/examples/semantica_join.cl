-- O tipo de um if e o join dos dois ramos: join(Cachorro, Gato) = Animal.
-- Main usa Animal, Cachorro e Gato antes de elas aparecerem no arquivo:
-- funciona porque a semantica registra todas as classes antes dos corpos.

class Main inherits IO {
  escolher(b : Bool) : Animal {
    if b then new Cachorro else new Gato fi
  };
  main() : Object { out_string(escolher(true).som()) };
};
class Animal { som() : String { "..." }; };
class Cachorro inherits Animal { som() : String { "au" }; };
class Gato inherits Animal { som() : String { "miau" }; };
