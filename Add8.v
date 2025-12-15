`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/09/2025 11:59:17 AM
// Design Name: 
// Module Name: adder8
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


module Add8(
    input [7:0] A,
    input [7:0] B,
    input Cin,
    output [7:0] S,
    output ovfl,
    output Cout
    );
    
    wire [6:0] carry;
    
    adder8 FA0 (.a_i(A[0]), .b_i(B[0]), .Cin_i(Cin), .Cout_o(carry[0]), .s_o(S[0]));
    adder8 FA1 (.a_i(A[1]), .b_i(B[1]), .Cin_i(carry[0]), .Cout_o(carry[1]), .s_o(S[1]));
    adder8 FA2 (.a_i(A[2]), .b_i(B[2]), .Cin_i(carry[1]), .Cout_o(carry[2]), .s_o(S[2]));
    adder8 FA3 (.a_i(A[3]), .b_i(B[3]), .Cin_i(carry[2]), .Cout_o(carry[3]), .s_o(S[3]));
    adder8 FA4 (.a_i(A[4]), .b_i(B[4]), .Cin_i(carry[3]), .Cout_o(carry[4]), .s_o(S[4]));
    adder8 FA5 (.a_i(A[5]), .b_i(B[5]), .Cin_i(carry[4]), .Cout_o(carry[5]), .s_o(S[5]));
    adder8 FA6 (.a_i(A[6]), .b_i(B[6]), .Cin_i(carry[5]), .Cout_o(carry[6]), .s_o(S[6]));
    adder8 FA7 (.a_i(A[7]), .b_i(B[7]), .Cin_i(carry[6]), .Cout_o(Cout), .s_o(S[7]));
    
    assign ovfl = A[7]&B[7]&~S[7] | ~A[7]&~B[7]&S[7];
endmodule
