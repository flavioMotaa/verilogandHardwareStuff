`timescale 1ns/1ps
module tb_full_adder;
    reg a, b, cin;
    wire sum, cout;
    integer i, errors;
    reg exp_sum, exp_cout;
    full_adder dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));
    initial begin
        $dumpfile("build/full_adder.vcd"); $dumpvars(0, tb_full_adder);
        errors = 0;
        for (i = 0; i < 8; i = i + 1) begin
            {a, b, cin} = i[2:0]; #10;
            
            {exp_cout, exp_sum} = a + b + cin;
            if (sum !== exp_sum || cout !== exp_cout) begin
                errors = errors + 1;
                $display("FAIL a=%b b=%b cin=%b -> sum=%b cout=%b (esperado %b %b)", a,b,cin,sum,cout,exp_sum,exp_cout);
            end
        end
        if (errors == 0) $display("PASS full_adder (8/8)"); else $display("FAIL full_adder (%0d erros)", errors);
        $finish;
    end
endmodule
