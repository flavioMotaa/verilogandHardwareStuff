`timescale 1ns/1ps

module tb_ripple_adder;

    localparam WIDTH = 4;

    reg  [WIDTH-1:0] a, b;
    reg              cin;
    wire [WIDTH-1:0] sum;
    wire             cout;

    ripple_adder #(.WIDTH(WIDTH)) dut (
        .a   (a),
        .b   (b),
        .cin (cin),
        .sum (sum),
        .cout(cout)
    );

    integer ia, ib, ic;
    reg [WIDTH:0] esperado;   // {cout, sum}
    reg [WIDTH:0] obtido;
    integer falhas = 0;

    initial begin
        // Varredura exaustiva: 16*16*2 = 512 combinações
        for (ic = 0; ic < 2; ic = ic + 1)
            for (ia = 0; ia < 2**WIDTH; ia = ia + 1)
                for (ib = 0; ib < 2**WIDTH; ib = ib + 1) begin
                    a   = ia;
                    b   = ib;
                    cin = ic;
                    #1;
                    esperado = ia + ib + ic;
                    obtido   = {cout, sum};
                    if (obtido !== esperado) begin
                        $display("FALHA: a=%0d b=%0d cin=%0d  esperado=%0d (cout=%0b sum=%0d)  obtido=%0d (cout=%0b sum=%0d)",
                                 ia, ib, ic,
                                 esperado, esperado[WIDTH], esperado[WIDTH-1:0],
                                 obtido,   obtido[WIDTH],   obtido[WIDTH-1:0]);
                        falhas = falhas + 1;
                    end
                end

        // Casos que forçam carry longo pelo ripple
        $display("--- casos de carry prolongado ---");
        a = 4'b1111; b = 4'b0001; cin = 1'b0; #1;
        if ({cout,sum} !== 5'b10000) begin
            $display("FALHA carry longo: a=1111 b=0001 -> {cout,sum}=%b", {cout,sum});
            falhas = falhas + 1;
        end
        a = 4'b1111; b = 4'b1111; cin = 1'b0; #1;
        if ({cout,sum} !== 5'b11110) begin
            $display("FALHA carry longo: a=1111 b=1111 -> {cout,sum}=%b", {cout,sum});
            falhas = falhas + 1;
        end
        a = 4'b1111; b = 4'b1111; cin = 1'b1; #1;
        if ({cout,sum} !== 5'b11111) begin
            $display("FALHA carry longo: a=1111 b=1111 cin=1 -> {cout,sum}=%b", {cout,sum});
            falhas = falhas + 1;
        end

        if (falhas == 0)
            $display("OK: ripple_adder WIDTH=%0d passou em todas as 512+3 combinações.", WIDTH);
        else
            $fatal(1, "ripple_adder falhou em %0d casos.", falhas);

        $finish;
    end

endmodule