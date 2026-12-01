-- Erros semanticos DE PROPOSITO, para mostrar o tipo coringa (<erro>).
-- Cada variavel nao declarada gera UM erro so: a expressao em volta aceita
-- o coringa e nao reclama de novo. A ultima linha e o contraexemplo: ali
-- saem DOIS erros, porque o + sempre devolve Int, e Int nao tem length().

class Main inherits IO {
  main() : Object {
    {
      out_int(z + 1);
      zz.length();
      (x + "a").length();
    }
  };
  x : Int;
};
