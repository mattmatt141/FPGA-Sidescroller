`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/17/2025 10:57:52 AM
// Design Name: 
// Module Name: selector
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


module selector(
    input [3:0] sel_i,
    input [15:0] n_i,
    output [3:0] h_o
    );
    
    wire [3:0] h3, h2, h1, h0;
    
    assign h3 = n_i[15:12]&{4{sel_i[3]}};
    assign h2 = n_i[11:8]&{4{sel_i[2]}};
    assign h1 = n_i[7:4]&{4{sel_i[1]}};
    assign h0 = n_i[3:0]&{4{sel_i[0]}};
    
    assign h_o = h3|h2|h1|h0;
endmodule
