-- Despacho com uma subclasse que NAO reescreve o metodo: Poodle herda de
-- Cachorro e usa o som() dele, porque a faixa de tags de Cachorro cobre Poodle.

class Animal { som() : String { "..." }; };
class Cachorro inherits Animal { som() : String { "au" }; };
class Poodle inherits Cachorro { };
class Gato inherits Animal { som() : String { "miau" }; };
class Main inherits IO {
  falar(a : Animal) : Object { out_string(a.som().concat("\n")) };
  main() : Object { { falar(new Animal); falar(new Cachorro); falar(new Poodle); falar(new Gato); } };
};
