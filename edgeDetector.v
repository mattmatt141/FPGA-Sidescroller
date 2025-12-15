`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/20/2025 05:49:06 PM
// Design Name: 
// Module Name: edgeDetector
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


module edgeDetector(
    input btn_i,
    input clk_i,
    output e_o
    );
    
    wire q0, q1;
    
    FDRE #(.INIT(1'b0)) ff0 (.C(clk_i), .R(1'b0), .CE(1'b1), .D(btn_i), .Q(q0));
    FDRE #(.INIT(1'b0)) ff1 (.C(clk_i), .R(1'b0), .CE(1'b1), .D(q0), .Q(q1));
    
    assign e_o = q0 & ~q1;
endmodule
