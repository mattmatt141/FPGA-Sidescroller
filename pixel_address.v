`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/15/2025 10:32:05 AM
// Design Name: 
// Module Name: pixel_address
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


module pixel_address(
    input clk,
    output [15:0] H,
    output [15:0] V
    );
    
    wire [15:0] countH_o, countV_o;
    wire resetH, resetV;
    
    countUD16L countH (.clk_i(clk), .up_i(1'b1), .dw_i(1'b0), .ld_i(resetH),
                       .din_i(16'b0), .q_o(countH_o));
    
    assign H = countH_o;
    assign resetH = (countH_o == 16'd799);
        
    countUD16L countV (.clk_i(clk), .up_i(resetH), .dw_i(1'b0), .ld_i(resetV), 
                       .din_i(16'b0), .q_o(countV_o));

    assign V = countV_o;
    assign resetV = (countV_o == 16'd524) & (countH_o == 16'd799);    
                      
endmodule
