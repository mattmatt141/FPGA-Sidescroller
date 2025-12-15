`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/17/2025 11:07:39 AM
// Design Name: 
// Module Name: ringCounter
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


module ringCounter(
    input advance_i,
    input clk_i,
    input reset_i,
    output [3:0] data_o
    );

    wire [3:0] q_o;
    wire [3:0] d_i;

    assign d_i[3] = q_o[0];
    assign d_i[2] = q_o[3];
    assign d_i[1] = q_o[2];
    assign d_i[0] = q_o[1];

    wire [3:0] ff_o;

    FDRE #(.INIT(1'b0)) ff3 (.C(clk_i), .R(reset_i), .CE(advance_i), .D(ff_o[2]), .Q(ff_o[3]));
    FDRE #(.INIT(1'b0)) ff2 (.C(clk_i), .R(reset_i), .CE(advance_i), .D(ff_o[1]), .Q(ff_o[2]));
    FDRE #(.INIT(1'b0)) ff1 (.C(clk_i), .R(reset_i), .CE(advance_i), .D(ff_o[0]), .Q(ff_o[1]));
    FDRE #(.INIT(1'b1)) ff0 (.C(clk_i), .R(reset_i), .CE(advance_i), .D(ff_o[3]), .Q(ff_o[0]));
    
    assign data_o = ff_o;
    
endmodule
