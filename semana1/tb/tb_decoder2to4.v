`timescale 1ns/1ps
module tb_decoder2to4;
    reg [1:0] x;
    wire [3:0] y;
    integer i, errors;
    reg [3:0] exp_y;
    decoder2to4 dut (.x(x), .y(y));
    initial begin
        $dumpfile("build/decoder2to4.vcd"); $dumpvars(0, tb_decoder2to4);
        errors = 0;
        for (i = 0; i < 4; i = i + 1) begin
            x = i[1:0]; #10;
            exp_y = 4'b0001 << i;
            if (y !== exp_y) begin
                errors = errors + 1;
                $display("FAIL x=%b -> y=%b (esperado %b)", x,y,exp_y);
            end
        end
        if (errors == 0) $display("PASS decoder2to4 (4/4)"); else $display("FAIL decoder2to4 (%0d erros)", errors);
        $finish;
    end
endmodule
