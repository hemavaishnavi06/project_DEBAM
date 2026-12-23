`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.09.2026 15:31:48
// Design Name: 
// Module Name: AND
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


module AND(
   input A,
   input [7:0] B,
   output [7:0] pp
    );
    
and a1(pp[7],B[7],A);
and a2(pp[6],B[6],A);
and a3(pp[5],B[5],A);
and a4(pp[4],B[4],A);
and a5(pp[3],B[3],A);
and a6(pp[2],B[2],A);
and a7(pp[1],B[1],A);
and a8(pp[0],B[0],A);

endmodule
