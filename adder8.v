`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/09/2025 11:55:49 AM
// Design Name: 
// Module Name: FA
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


module adder8(
    input a_i,
    input b_i,
    input Cin_i,
    output Cout_o,
    output s_o
    );
    
    wire ha1_cout_w, ha1_s, ha2_cout_w;
    
    HA HA_1 (.a_i(a_i),.b_i(b_i),.c_o(ha1_cout_w),.s_o(ha1_s));
    HA HA_2 (.a_i(ha1_s),.b_i(Cin_i),.c_o(ha2_cout_w),.s_o(s_o));
    assign Cout_o = ha1_cout_w | ha2_cout_w;
endmodule
