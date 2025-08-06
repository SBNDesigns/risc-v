`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/29/2025 06:22:05 PM
// Design Name: 
// Module Name: main_decoder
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


module main_decoder(
input [6:0] opcode,
output [1:0] result_src,
output mem_write , 
output branch , alu_src, reg_write , jump,
output [1:0] imm_src, alu_op
    );
    reg [10:0] controls ;
    assign {reg_write , imm_src , alu_src, mem_write , result_src,
            branch,alu_op , jump} = controls;
    always @(*) begin 
      case(opcode) 
        7'b0000_011 : controls = 11'b10010010000; //load word
        7'b0100_011 : controls = 11'b00111xx0000; //store word
        7'b0110_011 : controls = 11'b1xx00000100; //R_type
        7'b1100_011 : controls = 11'b01000xx1010; //beq
        7'b0010_011 : controls = 11'b10010000100; //I_type alu
        7'b1101_111 : controls = 11'b111x0100xx1; //jump
         default :  controls = 11'b00000000000;
      endcase 
    
    end 
endmodule
