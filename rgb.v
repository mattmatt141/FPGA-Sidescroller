`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/17/2025 11:22:55 PM
// Design Name: 
// Module Name: rgb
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


module rgb(
    input btnC,
    input btnU,
    input btnL,
    input [15:0] sw,
    input [15:0] H,
    input [15:0] V,
    input clk,
    output [3:0] red,
    output [3:0] green,
    output [3:0] blue,
    output [2:0] testCS,
    output [15:0] points
    );
    
    wire frame;
    assign frame = (~|H) & (~|V);
    
    wire leftBorder, rightBorder, topBorder, botBorder;
    wire platform;
    
    assign leftBorder = (H >= 16'd0) & (H <= 16'd7) &
                        (V >= 16'd0) & (V <= 16'd479);
    assign rightBorder = (H >= 16'd632) & (H <= 16'd639) &
                         (V >= 16'd0) & (V <= 16'd479);
    
    assign topBorder = (V >= 16'd0) & (V <= 16'd7) &
                       (H >= 16'd0) & (H <= 16'd639);
    assign botBorder = (V >= 16'd472) & (V <= 16'd479) &
                       (H >= 16'd0) & (H <= 16'd639);
    
    
    assign platform = (V >= 16'd350) & (V <= 16'd369) &
                      (H >= 16'd8) & (H <= 16'd631);
                      
    assign ground = (V >= 16'd370) & (V <= 16'd471) &
                    (H >= 16'd8) & (H <= 16'd631);
        
    wire holeGone, genHole, incHole;
    wire [15:0] holePos_o;
    
    wire [7:0] rand_o;
    wire [4:0] exWidth;
                
    lfsr rand (.clk_i(clk), .q_o(rand_o));  
    
    FDRE #(.INIT(1'b0)) width_0 (.C(clk), .R(1'b0), .CE(genHole), .D(rand_o[0]), .Q(exWidth[0])); 
    FDRE #(.INIT(1'b0)) width_1 (.C(clk), .R(1'b0), .CE(genHole), .D(rand_o[1]), .Q(exWidth[1])); 
    FDRE #(.INIT(1'b0)) width_2 (.C(clk), .R(1'b0), .CE(genHole), .D(rand_o[2]), .Q(exWidth[2])); 
    FDRE #(.INIT(1'b0)) width_3 (.C(clk), .R(1'b0), .CE(genHole), .D(rand_o[3]), .Q(exWidth[3])); 
    FDRE #(.INIT(1'b0)) width_4 (.C(clk), .R(1'b0), .CE(genHole), .D(rand_o[4]), .Q(exWidth[4]));            
                    
    wire onScreen;
    assign onScreen = holePos_o < 16'd632;                 
          
    wire [15:0] holeLeft;
    assign holeLeft = (~{16{onScreen}} & 16'd7) | ({16{onScreen}} & (16'd632 - holePos_o));          
                    
    assign hole = (V >= 16'd350) & (V <= 16'd369) &
                  (H >= holeLeft) & (H <= (16'd672 - holePos_o + exWidth)); 
                  
    hole_sm holeState (.clk(clk), .start(btnC), .holeGone(holePos_o == (16'd665 + exWidth)), 
                       .genHole(genHole), .incHole(incHole));                          
       
    wire pause;
                    
    countUD16L holePos (.clk_i(clk), .up_i(frame&incHole&~pause), .dw_i(1'b0),
                         .ld_i(genHole), .din_i(16'd0), .q_o(holePos_o));
                    
    wire inc_pwr, inc_y, dec_y;
    wire [7:0] pos;
    wire [15:0] powerBar_o;
    
    wire [15:0] holeRight;
    assign holeRight = holeLeft + 16'd41 + exWidth;
    
    wire under;
    wire [15:0] underPlatform_o;
    
    countUD16L underPlatform (.clk_i(clk), .up_i(frame&under), .dw_i(1'b0),
                         .ld_i(), .din_i(), .q_o(underPlatform_o));
    
    player_sm playerState (.clk(clk), .btnPress(btnU), .btnRelease(~btnU),
                           .empty(powerBar_o == 16'd0), .grounded(pos == 8'd0),
                           .atHole((holeLeft <= 16'd159) & (holeRight >= 16'd174)),
                           .atBorder(underPlatform_o == 16'd61), 
                           .inc_pwr(inc_pwr), .inc_y(inc_y), .dec_y(dec_y), .pause(pause), .underPlatform(under));
    
    wire [7:0] updPos;
    AddSub8 posInc (.A(pos), .B(8'b00000010), .sub(~inc_y&dec_y), .S(updPos));
    
    FDRE #(.INIT(1'b0)) pos_0 (.C(clk), .R(1'b0), .CE((inc_y^dec_y)&frame), .D(updPos[0]), .Q(pos[0]));
    FDRE #(.INIT(1'b0)) pos_1 (.C(clk), .R(1'b0), .CE((inc_y^dec_y)&frame), .D(updPos[1]), .Q(pos[1]));
    FDRE #(.INIT(1'b0)) pos_2 (.C(clk), .R(1'b0), .CE((inc_y^dec_y)&frame), .D(updPos[2]), .Q(pos[2]));
    FDRE #(.INIT(1'b0)) pos_3 (.C(clk), .R(1'b0), .CE((inc_y^dec_y)&frame), .D(updPos[3]), .Q(pos[3]));
    FDRE #(.INIT(1'b0)) pos_4 (.C(clk), .R(1'b0), .CE((inc_y^dec_y)&frame), .D(updPos[4]), .Q(pos[4]));
    FDRE #(.INIT(1'b0)) pos_5 (.C(clk), .R(1'b0), .CE((inc_y^dec_y)&frame), .D(updPos[5]), .Q(pos[5]));
    FDRE #(.INIT(1'b0)) pos_6 (.C(clk), .R(1'b0), .CE((inc_y^dec_y)&frame), .D(updPos[6]), .Q(pos[6]));
    FDRE #(.INIT(1'b0)) pos_7 (.C(clk), .R(1'b0), .CE((inc_y^dec_y)&frame), .D(updPos[7]), .Q(pos[7]));
    
    wire [7:0] updNpos, npos;
    AddSub8 undInc (.A(npos), .B(8'b00000010), .sub(1'b0), .S(updNpos));
    
    FDRE #(.INIT(1'b0)) npos_0 (.C(clk), .R(1'b0), .CE(under&frame), .D(updNpos[0]), .Q(npos[0]));
    FDRE #(.INIT(1'b0)) npos_1 (.C(clk), .R(1'b0), .CE(under&frame), .D(updNpos[1]), .Q(npos[1]));
    FDRE #(.INIT(1'b0)) npos_2 (.C(clk), .R(1'b0), .CE(under&frame), .D(updNpos[2]), .Q(npos[2]));
    FDRE #(.INIT(1'b0)) npos_3 (.C(clk), .R(1'b0), .CE(under&frame), .D(updNpos[3]), .Q(npos[3]));
    FDRE #(.INIT(1'b0)) npos_4 (.C(clk), .R(1'b0), .CE(under&frame), .D(updNpos[4]), .Q(npos[4]));
    FDRE #(.INIT(1'b0)) npos_5 (.C(clk), .R(1'b0), .CE(under&frame), .D(updNpos[5]), .Q(npos[5]));
    FDRE #(.INIT(1'b0)) npos_6 (.C(clk), .R(1'b0), .CE(under&frame), .D(updNpos[6]), .Q(npos[6]));
    FDRE #(.INIT(1'b0)) npos_7 (.C(clk), .R(1'b0), .CE(under&frame), .D(updNpos[7]), .Q(npos[7]));
    
    wire maxed;
    assign maxed = (powerBar_o == 16'd64);
    
    countUD16L powerBar (.clk_i(clk), .up_i(frame&inc_pwr&~maxed), .dw_i(frame&inc_y),
                         .ld_i(), .din_i(), .q_o(powerBar_o)); 
                         
    wire drawPlayer;
    assign drawPlayer = ((H >= 16'd159) & (H <= 16'd174) & 
                         (V <= 16'd349 - pos + npos) & (V >= 16'd334 - pos + npos));
    
    wire drawBar;
    assign drawBar = ((H >= 16'd32) & (H <= 16'd47) & 
                      (V <= 16'd96) & (V > 16'd96 - powerBar_o));
    
    wire [15:0] flash;
    wire loadFlash;
    
    assign loadFlash = (flash == 16'd15);
    countUD16L flashCount (.clk_i(clk), .up_i(frame), .dw_i(1'b0),
                         .ld_i(loadFlash), .din_i(16'd0), .q_o(flash));
                         
    wire flashOn;
    assign flashOn = (flash < 16'd8);                  
    
    wire [9:0] updCoin, coinPos;
    wire genCoin, incCoin, flashCoin;
    wire [5:0] randHeight;
    
    FDRE #(.INIT(1'b0)) height_0 (.C(clk), .R(1'b0), .CE(genCoin), .D(rand_o[0]), .Q(randHeight[0])); 
    FDRE #(.INIT(1'b0)) height_1 (.C(clk), .R(1'b0), .CE(genCoin), .D(rand_o[1]), .Q(randHeight[1])); 
    FDRE #(.INIT(1'b0)) height_2 (.C(clk), .R(1'b0), .CE(genCoin), .D(rand_o[2]), .Q(randHeight[2])); 
    FDRE #(.INIT(1'b0)) height_3 (.C(clk), .R(1'b0), .CE(genCoin), .D(rand_o[3]), .Q(randHeight[3])); 
    FDRE #(.INIT(1'b0)) height_4 (.C(clk), .R(1'b0), .CE(genCoin), .D(rand_o[4]), .Q(randHeight[4]));
    FDRE #(.INIT(1'b0)) height_5 (.C(clk), .R(1'b0), .CE(genCoin), .D(rand_o[5]), .Q(randHeight[5]));
    
    wire [15:0] pTop, pBot;
    wire [15:0] cLeft, cRight, cTop, cBot;
    
    assign pTop = 16'd334 - pos;
    assign pBot = 16'd349 - pos;
    assign cLeft = 16'd632 - coinPos;
    assign cRight = 16'd639 - coinPos;
    assign cTop = 16'd192 + randHeight;
    assign cBot = 16'd199 + randHeight;
    
    wire overlap;
    assign overlap = (16'd159 <= cRight) & (16'd174 >= cLeft) &
                     (pTop <= cBot) & (pBot >= cTop);
    
    wire [15:0] tagCoinTime;
    wire twoSecs;
    assign twoSecs = (tagCoinTime == 120);
    
    countUD16L timeCounter (.clk_i(clk), .up_i(frame&flashCoin), .dw_i(1'b0),
                         .ld_i(overlap | twoSecs), .din_i(16'd0), .q_o(tagCoinTime));
    
    coin_sm coinState (.clk(clk), .start(btnC), .coinGone(coinPos == 16'd632), 
                       .tagged(overlap), .doneFlash(twoSecs),
                       .genCoin(genCoin), .incCoin(incCoin), .flashCoin(flashCoin), .CS(testCS));
    
    /*
    AddSub8 coinInc (.A(coinPos), .B(8'b00000100), .sub(1'b0), .S(updCoin));
    
    FDRE #(.INIT(1'b0)) coin_0 (.C(clk), .R(genCoin), .CE(frame&incCoin), .D(updCoin[0]), .Q(coinPos[0]));
    FDRE #(.INIT(1'b0)) coin_1 (.C(clk), .R(genCoin), .CE(frame&incCoin), .D(updCoin[1]), .Q(coinPos[1]));
    FDRE #(.INIT(1'b0)) coin_2 (.C(clk), .R(genCoin), .CE(frame&incCoin), .D(updCoin[2]), .Q(coinPos[2]));
    FDRE #(.INIT(1'b0)) coin_3 (.C(clk), .R(genCoin), .CE(frame&incCoin), .D(updCoin[3]), .Q(coinPos[3]));
    FDRE #(.INIT(1'b0)) coin_4 (.C(clk), .R(genCoin), .CE(frame&incCoin), .D(updCoin[4]), .Q(coinPos[4]));
    FDRE #(.INIT(1'b0)) coin_5 (.C(clk), .R(genCoin), .CE(frame&incCoin), .D(updCoin[5]), .Q(coinPos[5]));
    FDRE #(.INIT(1'b0)) coin_6 (.C(clk), .R(genCoin), .CE(frame&incCoin), .D(updCoin[6]), .Q(coinPos[6]));
    FDRE #(.INIT(1'b0)) coin_7 (.C(clk), .R(genCoin), .CE(frame&incCoin), .D(updCoin[7]), .Q(coinPos[7]));
    FDRE #(.INIT(1'b0)) coin_8 (.C(clk), .R(genCoin), .CE(frame&incCoin), .D(updCoin[8]), .Q(coinPos[8]));
    FDRE #(.INIT(1'b0)) coin_9 (.C(clk), .R(genCoin), .CE(frame&incCoin), .D(updCoin[9]), .Q(coinPos[9]));
    */
    
    wire [16:0] coinX_o;
    
    countUD16L coinX (.clk_i(clk), .up_i(frame&incCoin), .dw_i(1'b0),
                      .ld_i(genCoin), .din_i(16'd0), .q_o(coinX_o));
                      
    assign coinPos = {coinX_o[13:0], 2'b00};            

    wire coin;
    assign coin = (V >= (16'd192 + randHeight)) & (V <= (16'd199 + randHeight)) &
                  (H >= 16'd632 - coinPos) & (H <= (16'd639 - coinPos)); 
    
    wire [7:0] clrSel;
    assign clrSel[0] = leftBorder | rightBorder | topBorder | botBorder;
    assign clrSel[1] = drawBar;
    assign clrSel[2] = drawPlayer&~under | drawPlayer&flashOn&under | drawPlayer&pause&flashOn;
    assign clrSel[3] = platform&~hole&~drawPlayer;
    assign clrSel[4] = ground&~drawPlayer;
    assign clrSel[5] = (~leftBorder & ~rightBorder & ~topBorder & ~botBorder &
                       ~platform & ~ground & ~drawBar & ~drawPlayer & ~coin) | 
                       hole&~(leftBorder | rightBorder);
    assign clrSel[6] = drawPlayer&~flashOn&under | drawPlayer&~flashOn&pause;      
    assign clrSel[7] = coin&~flashCoin&~leftBorder&~rightBorder | coin&flashOn&flashCoin&~leftBorder&~rightBorder;          
    
    wire [11:0] colorSel_o;
    mux1hot colorSelect (.s(clrSel),
                         .in_0(12'hF00), .in_1(12'h0F0), .in_2(12'h00F),
                         .in_3(12'hFFF), .in_4(12'hBBB), .in_5(12'h000),
                         .in_6(12'hF0F), .in_7(12'hFB0),
                         .mux_o(colorSel_o));
            
    assign red = colorSel_o[11:8];
    assign green = colorSel_o[7:4];
    assign blue = colorSel_o[3:0];

    wire [15:0] ptsPlus, numPoints;
    
    /*
    AddSub8 pointsCount (.A(numPoints), .B(8'b00000001), .sub(1'b0), .S(ptsPlus));
    
    FDRE #(.INIT(1'b0)) pts_0 (.C(clk), .R(1'b0), .CE(twoSecs), .D(ptsPlus[0]), .Q(numPoints[0]));
    FDRE #(.INIT(1'b0)) pts_1 (.C(clk), .R(1'b0), .CE(twoSecs), .D(ptsPlus[1]), .Q(numPoints[1]));
    FDRE #(.INIT(1'b0)) pts_2 (.C(clk), .R(1'b0), .CE(twoSecs), .D(ptsPlus[2]), .Q(numPoints[2]));
    FDRE #(.INIT(1'b0)) pts_3 (.C(clk), .R(1'b0), .CE(twoSecs), .D(ptsPlus[3]), .Q(numPoints[3]));
    FDRE #(.INIT(1'b0)) pts_4 (.C(clk), .R(1'b0), .CE(twoSecs), .D(ptsPlus[4]), .Q(numPoints[4]));
    FDRE #(.INIT(1'b0)) pts_5 (.C(clk), .R(1'b0), .CE(twoSecs), .D(ptsPlus[5]), .Q(numPoints[5]));
    FDRE #(.INIT(1'b0)) pts_6 (.C(clk), .R(1'b0), .CE(twoSecs), .D(ptsPlus[6]), .Q(numPoints[6]));
    FDRE #(.INIT(1'b0)) pts_7 (.C(clk), .R(1'b0), .CE(twoSecs), .D(ptsPlus[7]), .Q(numPoints[7]));
    */
    
    countUD16L pointsCount (.clk_i(clk), .up_i(twoSecs), .dw_i(1'b0),
                            .ld_i(1'b0), .din_i(16'd0), .q_o(numPoints));
    
    assign points = numPoints;
    
endmodule
