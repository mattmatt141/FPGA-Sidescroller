`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/09/2025 12:22:19 PM
// Design Name: 
// Module Name: AddSub8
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


module AddSub8(
    input [7:0] A,
    input [7:0] B,
    input sub,
    output [7:0] S,
    output ovfl
    );
    
    wire [7:0] b_sign;
    wire c_out;
    wire ovfl_out;
    
    mux8bit M (.A(B), .B(~B), .Sel(sub), .C(b_sign));
    Add8 Adder (.A(A), .B(b_sign), .Cin(sub), .S(S), .ovfl(ovfl), .Cout(c_out));
    
endmodule
