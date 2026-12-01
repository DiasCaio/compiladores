-- if: escolher entre dois caminhos. Em COOL o else e obrigatorio.
-- Saida esperada: "maior de idade".

class Main inherits IO {
    main() : Object {
        let idade : Int <- 20 in
            if idade < 18
            then out_string("menor de idade\n")
            else out_string("maior de idade\n")
            fi
    };
};
