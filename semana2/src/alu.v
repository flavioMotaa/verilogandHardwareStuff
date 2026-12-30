module alu #(
    parameter WIDTH = 8
) (
    input wire [WIDTH-1:0] a,
    input wire [WIDTH-1:0] b,
    input wire [2:0] op,
    output wire [WIDTH-1:0] y,
    output wire zero,
    output wire negative, 
    output wire carry_out,
    output wire overflow
);
    wire [WIDTH-1:0] b_adder;
    wire is_sub;
    assign is_sub = (op == 3'b001);

    wire [WIDTH-1:0] sum_adder;
    wire carry_adder;

    wire [WIDTH-1:0] and_result;
    wire [WIDTH-1:0] or_result;
    wire [WIDTH-1:0] xor_result;
    wire [WIDTH-1:0] shiftleft_result;

    assign b_adder = is_sub ? ~b : b;

    assign and_result = a & b;
    assign or_result = a | b;
    assign xor_result = a ^ b;
    assign shiftleft_result = a << b[$clog2(WIDTH)-1:0];

    ripple_adder #(
        .WIDTH(WIDTH)
    ) u_rippleadder (
        .a (a),
        .b (b_adder),
        .cin (is_sub),
        .sum (sum_adder),
        .cout (carry_adder)
    );

    assign y = (op == 3'b000 || op == 3'b001) ? sum_adder  :
               (op == 3'b010)                 ? and_result :
               (op == 3'b011)                 ? or_result  :
               (op == 3'b100)                 ? xor_result :
               (op == 3'b101)                 ? shiftleft_result :
               {WIDTH{1'b0}};

    assign zero = y == {WIDTH{1'b0}};
    assign negative = y[WIDTH-1]; //Note to self: it's always inverted, so if WIDTH = 8, MSB = 7
    assign carry_out = (op == 3'b000 || op == 3'b001) ? carry_adder : 1'b0;
    assign overflow = (op == 3'b000 || op == 3'b001) ? 
                  (a[WIDTH-1] == b_adder[WIDTH-1] && 
                   sum_adder[WIDTH-1] != a[WIDTH-1]) 
                  : 1'b0;

endmodule