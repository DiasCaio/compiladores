-- Variaveis com let: guardar valores, usar e mudar com <-.
-- Saida esperada: "a + b = 14", "agora a vale 20" e "Oi, COOL".

class Main inherits IO {
    main() : Object {
        let a : Int <- 10,
            b : Int <- 4,
            nome : String <- "COOL"
        in
            {
                out_string("a + b = ").out_int(a + b).out_string("\n");
                a <- a * 2;
                out_string("agora a vale ").out_int(a).out_string("\n");
                out_string("Oi, ").out_string(nome).out_string("\n");
            }
    };
};
