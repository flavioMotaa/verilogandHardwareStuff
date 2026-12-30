module mux_bytes #(
    parameter DAT_WIDTH = 8,
    parameter SEL_WIDTH = 4
)(
    input  wire [2**SEL_WIDTH*DAT_WIDTH-1:0] mux_in,
    input  wire [SEL_WIDTH-1:0]              sel_in,
    output wire [DAT_WIDTH-1:0]              mux_out
);

    assign mux_out = mux_in[sel_in*DAT_WIDTH +: DAT_WIDTH];

endmodule