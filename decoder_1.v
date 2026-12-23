`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.09.2026 15:35:24
// Design Name: 
// Module Name: decoder_1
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


module decoder_1(
 input [1:0] A,
 input [7:0] B,
 output [9:0] PP
    );
  
wire [9:0] B_ext;
wire [9:0] B2,B3;

assign B_ext={2'b00,B};
assign B2=B_ext<<1;
assign B3=B_ext+B2;

assign PP= (A==2'b00)?10'b0:(A==2'b01)?B_ext:(A==2'b10)?B2:B3;
endmodule
