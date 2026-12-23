`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.09.2026 15:40:51
// Design Name: 
// Module Name: debam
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


module debam(
input [7:0]A,
input [7:0]B,
output [15:0]PP
    );
    
wire [1:0] L,M,N;

wire [9:0] pp0,pp1,pp2;
wire [7:0] pp3,pp4;

wire [15:0] PP0,PP1,PP2,PP3,PP4;
wire [15:0] t1,t2,t3;

wire c1,c2,c3,c4;

assign L = A[1:0];
assign M = A[3:2];
assign N = A[5:4];

decoder_1 d1(L,B,pp0);
decoder_1 d2(M,B,pp1);
decoder_1 d3(N,B,pp2);

AND A1(A[6],B,pp3);
AND A2(A[7],B,pp4);

assign PP0={6'b0,pp0};
assign PP1={4'b0,pp1,2'b0};
assign PP2={2'b0,pp2,4'b0};
assign PP3={2'b0,pp3,6'b0};
assign PP4={1'b0,pp4,7'b0};

RCA r1(PP0,PP1,t1,c1);
RCA r2(t1,PP2,t2,c2);
RCA r3(t2,PP3,t3,c3);
RCA r4(t3,PP4,PP,c4);
endmodule
