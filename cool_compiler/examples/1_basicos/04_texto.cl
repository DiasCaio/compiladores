-- Textos (String): imprimir, juntar com concat e medir com length.
-- Saida esperada: "Oi, turma!", "Compiladores" e 4.

class Main inherits IO {
    main() : Object {
        {
            out_string("Oi, turma!\n");
            out_string("Com".concat("pila").concat("dores\n"));
            out_int("COOL".length()).out_string("\n");
        }
    };
};
