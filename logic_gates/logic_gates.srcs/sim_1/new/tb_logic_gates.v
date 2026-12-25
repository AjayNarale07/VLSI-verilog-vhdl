
`timescale 1ns / 1ps

module tb_Logic_gates;

reg a, b;

wire y_nand;
wire y_not;
wire y_nor;
wire y_xor;
wire y_xnor;

// Instantiate DUT
Logic_gates uut (
    .a(a),
    .b(b),
    .y_nand(y_nand),
    .y_not(y_not),
    .y_nor(y_nor),
    .y_xor(y_xor),
    .y_xnor(y_xnor)
);

// Apply test inputs
initial begin

    $monitor("Time=%0t | a=%b b=%b | NAND=%b NOT=%b NOR=%b XOR=%b XNOR=%b",
             $time, a, b, y_nand, y_not, y_nor, y_xor, y_xnor);

    a = 0; b = 0;
    #10;

    a = 0; b = 1;
    #10;

    a = 1; b = 0;
    #10;

    a = 1; b = 1;
    #10;

    $finish;

end

endmodule
