`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/29/2025 08:27:05 PM
// Design Name: 
// Module Name: instr_mem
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


module instr_mem(
input  [31:0] Address,
    output   [31:0] Data_out 
);
reg [31:0] mem [63:0];
  initial begin
          $readmemh ("inst_mem.txt",mem);        
  end
  assign Data_out = mem [Address[31:2]] ;
endmodule
