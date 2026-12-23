`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.09.2026 15:50:21
// Design Name: 
// Module Name: debam_tb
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


module debam_tb;

reg [7:0] A;
reg [7:0] B;
wire [15:0] PP;

debam dut(.A(A),.B(B),.PP(PP));

initial begin

        A = 8'd0;
        B = 8'd0;
        #10;

        A = 8'd1;
        B = 8'd1;
        #10;

        A = 8'd3;
        B = 8'd3;
        #10;

        A = 8'd13;
        B = 8'd11;
        #10;

        A = 8'd15;
        B = 8'd15;
        #10;

        A = 8'd25;
        B = 8'd10;
        #10;

        A = 8'd100;
        B = 8'd20;
        #10;

        A = 8'd255;
        B = 8'd1;
        #10;

        A = 8'd255;
        B = 8'd255;
        #10;

        $finish;
end

endmodule
