-- Despacho com uma subclasse que reescreve o metodo: o despachante testa
-- Poodle antes de Cachorro (a classe mais funda primeiro).

class Animal { som() : String { "..." }; };
class Cachorro inherits Animal { som() : String { "au" }; };
class Poodle inherits Cachorro { som() : String { "au au fino" }; };
class Gato inherits Animal { som() : String { "miau" }; };
class Main inherits IO {
  falar(a : Animal) : Object { out_string(a.som().concat("\n")) };
  main() : Object { { falar(new Animal); falar(new Cachorro); falar(new Poodle); falar(new Gato); } };
};
