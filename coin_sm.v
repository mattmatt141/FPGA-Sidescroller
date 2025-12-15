`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/28/2025 10:23:48 PM
// Design Name: 
// Module Name: coin_sm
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


module coin_sm(
    input clk,
    input start,
    input coinGone,
    input tagged,
    input doneFlash,
    output genCoin,
    output incCoin,
    output flashCoin,
    output [2:0] CS
    );
    
    wire [2:0] d, q;
    
    assign d[0] = q[0]&~start;
    assign d[1] = q[0]&start | q[1]&~coinGone&~tagged | q[1]&coinGone | q[2]&doneFlash;
    assign d[2] = q[1]&tagged | q[2]&~doneFlash;
    
    assign genCoin = q[0]&start | q[1]&coinGone | q[2]&doneFlash;
    assign incCoin = q[1]&~coinGone;
    assign flashCoin = q[2];
    
    FDRE #(.INIT(1'b1)) ff_0 (.C(clk), .R(1'b0), .CE(1'b1), .D(d[0]), .Q(q[0]));
    FDRE #(.INIT(1'b0)) ff_1 (.C(clk), .R(1'b0), .CE(1'b1), .D(d[1]), .Q(q[1]));
    FDRE #(.INIT(1'b0)) ff_2 (.C(clk), .R(1'b0), .CE(1'b1), .D(d[2]), .Q(q[2]));
    
    assign CS = q;
    
endmodule
