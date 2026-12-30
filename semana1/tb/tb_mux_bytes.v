`timescale 1ns/1ps

module tb_mux_bytes;

    localparam DAT_WIDTH = 8;
    localparam SEL_WIDTH = 4;
    localparam N         = 2**SEL_WIDTH;

    reg  [N*DAT_WIDTH-1:0] mux_in;
    reg  [SEL_WIDTH-1:0]   sel_in;
    wire [DAT_WIDTH-1:0]   mux_out;

    // DUT: instancie a versão que está testando
    mux_bytes #(
        .DAT_WIDTH(DAT_WIDTH),
        .SEL_WIDTH(SEL_WIDTH)
    ) dut (
        .mux_in (mux_in),
        .sel_in (sel_in),
        .mux_out(mux_out)
    );

    integer k;
    reg [DAT_WIDTH-1:0] esperado;

    initial begin
        // Segmento i recebe o padrão 0xA0 + i — distinto e reconhecível.
        // Segmento 0 mora em mux_in[7:0] (bits menos significativos).
        for (k = 0; k < N; k = k + 1)
            mux_in[k*DAT_WIDTH +: DAT_WIDTH] = 8'hA0 + k;

        // Varre sel_in de 0 a 15
        for (k = 0; k < N; k = k + 1) begin
            sel_in  = k;
            esperado = 8'hA0 + k;
            #1;
            if (mux_out !== esperado) begin
                $display("FALHA: sel_in=%0d  esperado=0x%02h  obtido=0x%02h",
                         k, esperado, mux_out);
                $fatal(1, "mux_out incorreto — bug de else/prioridade ou ordem de segmento");
            end else begin
                $display("OK:    sel_in=%0d  mux_out=0x%02h", k, mux_out);
            end
        end

        $display("Todos os %0d segmentos conferem.", N);
        $finish;
    end

endmodule