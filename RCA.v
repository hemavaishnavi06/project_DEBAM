`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.09.2026 15:21:28
// Design Name: 
// Module Name: RCA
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


module RCA(
input [15:0]A,
input [15:0]B,
output [15:0]S,
output carry);

wire c1,c2,c3,c4,c5,c6,c7,c8;
wire c9,c10,c11,c12,c13,c14,c15;

half_adder ha1(A[0],B[0],S[0],c1);

full_adder fa1(A[1],B[1],c1,S[1],c2);
full_adder fa2(A[2],B[2],c2,S[2],c3);
full_adder fa3(A[3],B[3],c3,S[3],c4);
full_adder fa4(A[4],B[4],c4,S[4],c5);
full_adder fa5(A[5],B[5],c5,S[5],c6);
full_adder fa6(A[6],B[6],c6,S[6],c7);
full_adder fa7(A[7],B[7],c7,S[7],c8);
full_adder fa8(A[8],B[8],c8,S[8],c9);
full_adder fa9(A[9],B[9],c9,S[9],c10);
full_adder fa10(A[10],B[10],c10,S[10],c11);
full_adder fa11(A[11],B[11],c11,S[11],c12);
full_adder fa12(A[12],B[12],c12,S[12],c13);
full_adder fa13(A[13],B[13],c13,S[13],c14);
full_adder fa14(A[14],B[14],c14,S[14],c15);
full_adder fa15(A[15],B[15],c15,S[15],carry);

endmodule
