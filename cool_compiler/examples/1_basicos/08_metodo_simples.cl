-- Uma classe com metodos: a Calculadora sabe dobrar e somar.
-- Saida esperada: 42 e 5.

class Calculadora {
    dobro(x : Int) : Int { x * 2 };
    soma(x : Int, y : Int) : Int { x + y };
};

class Main inherits IO {
    main() : Object {
        let c : Calculadora <- new Calculadora in
            {
                out_int(c.dobro(21)).out_string("\n");
                out_int(c.soma(2, 3)).out_string("\n");
            }
    };
};
