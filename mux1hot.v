`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/18/2025 10:53:22 PM
// Design Name: 
// Module Name: mux1hot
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


module mux1hot(
    input [7:0] s,
    input [11:0] in_0,
    input [11:0] in_1,
    input [11:0] in_2,
    input [11:0] in_3,
    input [11:0] in_4,
    input [11:0] in_5,
    input [11:0] in_6,
    input [11:0] in_7,
    input [11:0] mux_o
    );
    
    wire [11:0] sel_0, sel_1, sel_2, sel_3, sel_4, sel_5, sel_6, sel_7;
    
    assign sel_0 = in_0 & {12{s[0]}};
    assign sel_1 = in_1 & {12{s[1]}};
    assign sel_2 = in_2 & {12{s[2]}};
    assign sel_3 = in_3 & {12{s[3]}};
    assign sel_4 = in_4 & {12{s[4]}};
    assign sel_5 = in_5 & {12{s[5]}};
    assign sel_6 = in_6 & {12{s[6]}};
    assign sel_7 = in_7 & {12{s[7]}};
    
    assign mux_o = sel_0 | sel_1 | sel_2 | sel_3 | sel_4 | sel_5 | sel_6 | sel_7;
    
endmodule
