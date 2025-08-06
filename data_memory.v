`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/29/2025 07:53:01 PM
// Design Name: 
// Module Name: data_memory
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


module data_memory(
input clk , WE ,
     input [31:0] A ,
     input [31:0]  WD,
     output [31:0] RD
    );
    
    reg [31:0] RAM [63:0];
    
    assign RD = RAM [A[31:2]];
    
    always @(posedge clk )begin
         if (WE)
             RAM[A[31:2]] <= WD; 
         else RAM[A[31:2]]<= RAM[A[31:2]];
    end
   
endmodule
