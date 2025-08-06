`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/29/2025 07:49:49 PM
// Design Name: 
// Module Name: risc_wrapper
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


module risc_wrapper(
input clk , rst 
    );
    
 wire pc_src, mem_write , alu_src, reg_write, WE3;
 wire [1:0] result_src , imm_src;
 wire [2:0] alu_control;
 wire [31:0] pc_next, pc , instr,WD3,RD1 ,RD2,
      imm_ext,SrcB,alu_result, read_data,pc_plus4;
 wire [6:0] op ;
 wire [2:0] funct3;
 wire funct7b5 , zero;
 wire [3:0] A1, A2, A3;
 
 assign op = instr [6:0];
 assign funct3 = instr [14:12];
 assign funct7b5 = instr[30];
 assign A1 = instr [19:15];
 assign A2 = instr [24:20];
 assign A3 = instr [11:7];
 pc_counter (clk , rst , pc_next , pc);   
 
 instr_mem ( pc , instr);
 controller ( op , funct3, funct7b5, zero ,result_src , mem_write , 
              pc_src, alu_src, reg_write , imm_src, alu_control );
 register_file (A1, A2,A3,WD3, clk , WE3,RD1 ,RD2);
 extend (instr[31:7] ,imm_src, imm_ext);
 mux_2 (RD2 , imm_ext,alu_src, SrcB);
 alu_rsc (RD1, SrcB,alu_control, zero, alu_result);
 data_memory (clk ,mem_write , alu_result , RD2,read_data );
 mux_4 (alu_result, read_data , pc_plus4,result_src,WD3 );
 pc_plus4 (pc, pc_plus4);
 pc_target (pc, imm_ext, pc_target);
 mux_2 (pc_plus4,pc_target, pc_next);
  
    
    
    
    
endmodule
