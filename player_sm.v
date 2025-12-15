`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/19/2025 10:45:45 PM
// Design Name: 
// Module Name: player_sm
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


module player_sm(
    input clk,
    input btnPress,
    input btnRelease,
    input empty,
    input grounded,
    input atHole,
    input atBorder,
    output inc_pwr,
    output inc_y,
    output dec_y,
    output underPlatform,
    output pause
    );
    
    wire [5:0] d, q;
    
    assign d[0] = q[0]&~btnPress | q[3]&grounded;
    assign d[1] = q[1]&~btnRelease | q[0]&btnPress;
    assign d[2] = q[2]&~empty | q[1]&btnRelease;
    assign d[3] = q[3]&~grounded | q[2]&empty;
    assign d[4] = q[0]&atHole | q[4]&~atBorder;
    assign d[5] = q[4]&atBorder | q[5];
    
    assign inc_pwr = q[1];
    assign inc_y = q[2];
    assign dec_y = q[3];
    assign underPlatform = q[4];
    assign pause = q[5];
    
    FDRE #(.INIT(1'b1)) ff_0 (.C(clk), .R(1'b0), .CE(1'b1), .D(d[0]), .Q(q[0]));
    FDRE #(.INIT(1'b0)) ff_1 (.C(clk), .R(1'b0), .CE(1'b1), .D(d[1]), .Q(q[1]));
    FDRE #(.INIT(1'b0)) ff_2 (.C(clk), .R(1'b0), .CE(1'b1), .D(d[2]), .Q(q[2]));
    FDRE #(.INIT(1'b0)) ff_3 (.C(clk), .R(1'b0), .CE(1'b1), .D(d[3]), .Q(q[3]));
    FDRE #(.INIT(1'b0)) ff_4 (.C(clk), .R(1'b0), .CE(1'b1), .D(d[4]), .Q(q[4])); 
    FDRE #(.INIT(1'b0)) ff_5 (.C(clk), .R(1'b0), .CE(1'b1), .D(d[5]), .Q(q[5]));   
    
endmodule
