`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/29/2025 08:45:23 PM
// Design Name: 
// Module Name: pc_counter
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


module pc_counter(
  input clk, rst, 
  input [31:0] pc_next,
  output reg [31:0] pc
    );
    
    always @(posedge clk , posedge rst) 
    begin 
       if(rst) pc <= 32'b0;
       else pc <= pc_next;
    
    end 
endmodule
