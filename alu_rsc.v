`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/29/2025 11:23:42 AM
// Design Name: 
// Module Name: alu_rsc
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


module alu_rsc(
input signed [31:0] srcA,
input signed [31:0] srcB,
input [2:0] alu_control,
output reg zero,
output reg [31:0] result 
    );
    always @(*)begin 
    zero=0;
    case (alu_control) 
    0: result = (srcA + srcB);
    1: begin result = (srcA - srcB); zero =(result==0 )?1:0; end 
    2: result = (srcA & srcB);
    3: result = (srcA | srcB);
    4: result = (srcA ^ srcB);
    5: result = (srcA < srcB)?1:0;
    6: result = (srcA << srcB);
    7: result = (srcA >> srcB);
    default : result = 32'b0;
    endcase 
    
    
    end 
endmodule
