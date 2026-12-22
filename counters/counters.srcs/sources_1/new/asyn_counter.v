`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.10.2026 10:11:06
// Design Name: 
// Module Name: asyn_counter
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


module asyn_counter(
input clk,
input rst,
output reg [3:0] count);
    
    always @(posedge clk or posedge rst)
    begin
    if (rst)
    count[0]<= 1'b0;
    else
    count[0]<= ~count[0];
   end
   always @(negedge count[0] or posedge rst) begin
    if (rst)
        count[1] <= 1'b0;
    else
        count[1] <= ~count[1];
end

always @(negedge count[1] or posedge rst) begin
    if (rst)
        count[2] <= 1'b0;
    else
        count[2] <= ~count[2];
end

always @(negedge count[2] or posedge rst) begin
    if (rst)
        count[3] <= 1'b0;
    else
        count[3] <= ~count[3];
end
endmodule
