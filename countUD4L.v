`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/17/2025 09:56:40 AM
// Design Name: 
// Module Name: countUD4L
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


module countUD4L(
    input clk_i,
    input up_i,
    input dw_i,
    input ld_i,
    input [3:0] din_i,
    output [3:0] q_o,
    output utc_o,
    output dtc_o
    );
    
    wire [7:0] q_w;
    wire [7:0] s_w;
    wire [7:0] d_w;
    
    assign utc_o = &q_o;
    assign dtc_o = ~(|q_o);
    
    AddSub8 AddSub4 (.A(q_w), .B({7'b0, 1'b1}), .sub(dw_i), .S(s_w), .ovfl());
    mux8bit ld_sel (.A(s_w), .B({4'b0, din_i}), .Sel(ld_i), .C(d_w));
    
    FDRE #(.INIT(1'b0) ) a_ff (.C(clk_i), .R(1'b0), .CE((up_i^dw_i)|ld_i), .D(d_w[3]), .Q(q_w[3]));
    FDRE #(.INIT(1'b0) ) b_ff (.C(clk_i), .R(1'b0), .CE((up_i^dw_i)|ld_i), .D(d_w[2]), .Q(q_w[2]));
    FDRE #(.INIT(1'b0) ) c_ff (.C(clk_i), .R(1'b0), .CE((up_i^dw_i)|ld_i), .D(d_w[1]), .Q(q_w[1]));
    FDRE #(.INIT(1'b0) ) d_ff (.C(clk_i), .R(1'b0), .CE((up_i^dw_i)|ld_i), .D(d_w[0]), .Q(q_w[0]));
    
    assign q_o = q_w[3:0];
endmodule
