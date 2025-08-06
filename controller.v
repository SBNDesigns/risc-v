`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/29/2025 06:59:08 PM
// Design Name: 
// Module Name: controller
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


module controller(
    input [6:0] op_code,
    input [2:0] funct3,
    input funct7_5b,
    input zero,
    output [1:0] result_src,
    output mem_write , 
    output pc_src, alu_src,
    output reg_write , 
    output [1:0] imm_src,
    output [2:0] alu_control
    );
    
    wire [1:0] alu_op; 
    wire branch,jump;
    main_decoder md (op_code , result_src, mem_write, branch , 
                   alu_src, reg_write , jump, imm_src, alu_op);
    alu_decoder ad ( op_code[5] , funct3, funct7_b5, alu_op , alu_control);
    
    assign pc_src = (branch & (zero | jump));
endmodule
