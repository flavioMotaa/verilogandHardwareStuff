module decoder2to4 #(
    parameter N = 3
) (
    input  wire [N-1:0]       x,
    output wire [(1<<N)-1:0]  y
);
    assign y = 1 << x;
endmodule