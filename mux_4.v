`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/29/2025 08:29:32 PM
// Design Name: 
// Module Name: mux_4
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


module mux_4(
input   [31:0] Data_in0,  Data_in1,   Data_in2,  
    input   [1:0]  Select,    
    output  [31:0] Data_out   
);

   
    assign Data_out = (Select == 0)? Data_in0 : 
                      (Select == 1)? Data_in1:
                      (Select == 2)? Data_in2: 0 ;
endmodule
