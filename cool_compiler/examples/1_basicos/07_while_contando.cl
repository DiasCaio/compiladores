-- while: repetir enquanto a condicao for verdadeira. Conta de 1 a 5.
-- Saida esperada: 1, 2, 3, 4 e 5, um por linha.

class Main inherits IO {
    main() : Object {
        let i : Int <- 1 in
            while i <= 5 loop
                {
                    out_int(i).out_string("\n");
                    i <- i + 1;
                }
            pool
    };
};
