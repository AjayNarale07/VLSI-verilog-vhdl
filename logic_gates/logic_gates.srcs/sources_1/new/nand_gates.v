`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.12.2026 20:35:10
// Design Name: 
// Module Name: nand_gates
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Logic_gates(
    input a,b,
    output y_nand,
    output y_not,
    output y_nor,
    output y_xor,
    output y_xnor
    );
assign y_nand = ~(a & b);
assign y_not = ~(a);
assign y_nor = ~(a|b);
assign y_xor = (a^b);
assign y_xnor = ~(a^b);
endmodule
