`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/20/2025 06:09:48 PM
// Design Name: 
// Module Name: countUD16L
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


module countUD16L(
    input clk_i,
    input up_i,
    input dw_i,
    input ld_i,
    input [15:0] din_i,
    output [15:0] q_o,
    output utc_o,
    output dtc_o
    );
    
    wire utc0, utc1, utc2, utc3;
    wire dtc0, dtc1, dtc2, dtc3;
    
    countUD4L count0 (.clk_i(clk_i), .up_i(up_i), .dw_i(dw_i), .ld_i(ld_i), 
                        .din_i(din_i[3:0]), .q_o(q_o[3:0]), .utc_o(utc0), .dtc_o(dtc0));
    countUD4L count1 (.clk_i(clk_i), .up_i(utc0&up_i), .dw_i(dtc0&dw_i), .ld_i(ld_i), 
                        .din_i(din_i[7:4]), .q_o(q_o[7:4]), .utc_o(utc1), .dtc_o(dtc1));
    countUD4L count2 (.clk_i(clk_i), .up_i(utc1&utc0&up_i), .dw_i(dtc1&dtc0&dw_i), .ld_i(ld_i), 
                        .din_i(din_i[11:8]), .q_o(q_o[11:8]), .utc_o(utc2), .dtc_o(dtc2));
    countUD4L count3 (.clk_i(clk_i), .up_i(utc2&utc1&utc0&up_i), .dw_i(dtc2&dtc1&dtc0&dw_i), .ld_i(ld_i), 
                        .din_i(din_i[15:12]), .q_o(q_o[15:12]), .utc_o(utc3), .dtc_o(dtc3));
                        
    assign utc_o = utc0&utc1&utc2&utc3;
    assign dtc_o = dtc0&dtc1&dtc2&dtc3;        
endmodule
