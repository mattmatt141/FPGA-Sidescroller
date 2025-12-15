`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/15/2025 10:27:47 AM
// Design Name: 
// Module Name: top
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


module top(
    input clkin,
    input btnC,
    input btnU,
    input btnL,
    input btnR,
    input [15:0] sw,
    output [6:0] seg,
    output dp,
    output [3:0] an,
    output [15:0] led,
    output [3:0] vgaRed,
    output [3:0] vgaGreen,
    output [3:0] vgaBlue,
    output Hsync,
    output Vsync
    );
    
    wire clk;
    wire [15:0] H_o, V_o;
    wire Hsync_o, Vsync_o;
    wire [3:0] r_o, g_o, b_o;
    
    pixel_address pixAdd (.clk(clk), .H(H_o), .V(V_o));
    
    syncs hvSync (.H(H_o), .V(V_o), .Hsync(Hsync_o), .Vsync(Vsync_o));
    
    FDRE #(.INIT(1'b1)) ff_H (.C(clk), .R(1'b0), .CE(1'b1), .D(Hsync_o), .Q(Hsync));
    FDRE #(.INIT(1'b1)) ff_V (.C(clk), .R(1'b0), .CE(1'b1), .D(Vsync_o), .Q(Vsync));
    
    wire [3:0] red_o, green_o, blue_o;
    
    wire upSync_o;
    FDRE #(.INIT(1'b0)) upSync (.C(clk), .R(1'b0), .CE(digsel), .D(btnU), .Q(upSync_o));
    
    wire [15:0] points;
    
    rgb colors (.btnC(btnC), .btnU(upSync_o), .btnL(btnL),
                .sw(sw), .H(H_o), .V(V_o), .clk(clk),
                .red(red_o), .green(green_o), .blue(blue_o), .testCS(led[2:0]), .points(points));
    
    FDRE #(.INIT(1'b0)) red_0 (.C(clk), .R(1'b0), .CE(1'b1), .D(red_o[0]), .Q(vgaRed[0]));
    FDRE #(.INIT(1'b0)) red_1 (.C(clk), .R(1'b0), .CE(1'b1), .D(red_o[1]), .Q(vgaRed[1]));
    FDRE #(.INIT(1'b0)) red_2 (.C(clk), .R(1'b0), .CE(1'b1), .D(red_o[2]), .Q(vgaRed[2]));
    FDRE #(.INIT(1'b0)) red_3 (.C(clk), .R(1'b0), .CE(1'b1), .D(red_o[3]), .Q(vgaRed[3]));
    
    FDRE #(.INIT(1'b0)) green_0 (.C(clk), .R(1'b0), .CE(1'b1), .D(green_o[0]), .Q(vgaGreen[0]));
    FDRE #(.INIT(1'b0)) green_1 (.C(clk), .R(1'b0), .CE(1'b1), .D(green_o[1]), .Q(vgaGreen[1]));
    FDRE #(.INIT(1'b0)) green_2 (.C(clk), .R(1'b0), .CE(1'b1), .D(green_o[2]), .Q(vgaGreen[2]));
    FDRE #(.INIT(1'b0)) green_3 (.C(clk), .R(1'b0), .CE(1'b1), .D(green_o[3]), .Q(vgaGreen[3]));
    
    FDRE #(.INIT(1'b0)) blue_0 (.C(clk), .R(1'b0), .CE(1'b1), .D(blue_o[0]), .Q(vgaBlue[0]));
    FDRE #(.INIT(1'b0)) blue_1 (.C(clk), .R(1'b0), .CE(1'b1), .D(blue_o[1]), .Q(vgaBlue[1]));
    FDRE #(.INIT(1'b0)) blue_2 (.C(clk), .R(1'b0), .CE(1'b1), .D(blue_o[2]), .Q(vgaBlue[2]));
    FDRE #(.INIT(1'b0)) blue_3 (.C(clk), .R(1'b0), .CE(1'b1), .D(blue_o[3]), .Q(vgaBlue[3]));
    
    wire [3:0] ring_o, sel_o;
    ringCounter ringCount (.advance_i(digsel), .clk_i(clk), .data_o(ring_o));
    
    selector select (.sel_i(ring_o), .n_i(points), .h_o(sel_o));

    hex7seg numDisp (.n(sel_o), .seg(seg));
    
    assign an[3] = 1'b1;
    assign an[2] = 1'b1;
    assign an[1] = ~ring_o[1];
    assign an[0] = ~ring_o[0];
    
    assign dp = 1'b1;
    
    labVGA_clks not_so_slow (.clkin(clkin),
                             .greset(btnR),
                             .clk(clk),
                             .digsel(digsel));
endmodule
