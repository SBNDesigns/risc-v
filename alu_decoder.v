`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/29/2025 11:43:12 AM
// Design Name: 
// Module Name: alu_decoder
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


module alu_decoder(
input op_5, //fifth bit of opcode
input [2:0] funct3, 
input funct7_5b, //fifth bit of funct7
input [1:0] alu_opcode, //alu_operation selector
output reg [2:0] alu_control // alu controller
    );
    wire R_type;
    assign R_type = funct7_5b & op_5;
    
    always @(*) begin 
       case (alu_opcode)
     2'b00:  alu_control = 3'b000; // Addition (for lw/sw)
     2'b01:  alu_control = 3'b001; // Subtraction (for branch equal / branch not equal)
     2'b10:  begin
                case (funct3)        // R-type or I-type operations
                    3'b000: alu_control = (R_type) ? 3'b001 : 3'b000; // Sub or Add/Addi
                    3'b001:  alu_control = 3'b110;    // sll/slli                 
                    3'b010:  alu_control = 3'b101;    // slt/slti
                    3'b100:  alu_control = 3'b100;    // xor/xori      
                    3'b101:  alu_control = 3'b111;    // srl/srli                 
                    3'b110:  alu_control = 3'b011;    // or/ori
                    3'b111:  alu_control = 3'b010;    // and/andi

                    default: 
                        alu_control = 3'bxxx;     // Undefined operation
                endcase
            end
           default: 
               alu_control = 3'bxxx;  
        endcase
    end 
endmodule
