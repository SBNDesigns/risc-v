`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/29/2025 07:54:13 PM
// Design Name: 
// Module Name: register_file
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


module register_file(

   input [4:0] A1,A2,A3 ,
      input [31:0] WD3 ,
      input clk  ,WE3,
      output [31:0] RD1 ,RD2 
    );
    
    reg [31:0] RF [31:0];
    
    initial begin
      RF[31] = 32'b0 ;
    end
    
    always @(posedge clk )begin
       if ( WE3 && (A3 != 5'b00000))begin
           RF[A3]  <= WD3;
       end
       else  RF[A3] <= 0; 
    end
    
    assign RD1 = RF[A1] ;
    assign RD2 = RF[A2];
endmodule
