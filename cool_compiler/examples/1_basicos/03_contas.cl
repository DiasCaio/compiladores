-- As quatro operacoes e a precedencia: * e / sao feitas antes de + e -.
-- Saida esperada, uma por linha: 7, 4, 12, 3, 7 e 9.

class Main inherits IO {
    main() : Object {
        {
            out_int(5 + 2).out_string("\n");
            out_int(9 - 5).out_string("\n");
            out_int(3 * 4).out_string("\n");
            out_int(10 / 3).out_string("\n");        -- divisao inteira: 3
            out_int(1 + 2 * 3).out_string("\n");     -- o * vem primeiro: 7
            out_int((1 + 2) * 3).out_string("\n");   -- os parenteses mudam a ordem: 9
        }
    };
};
