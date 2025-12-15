module hole_sm(
    input clk,
    input start,
    input holeGone,
    output genHole,
    output incHole
    );
    
    wire [1:0] d, q;
    
    assign d[0] = q[0]&~start;
    assign d[1] = q[0]&start | q[1]&~holeGone | q[1]&holeGone;
    
    assign genHole = q[0]&start | q[1]&holeGone;
    assign incHole = q[1]&~holeGone;
    
    FDRE #(.INIT(1'b1)) ff_0 (.C(clk), .R(1'b0), .CE(1'b1), .D(d[0]), .Q(q[0]));
    FDRE #(.INIT(1'b0)) ff_1 (.C(clk), .R(1'b0), .CE(1'b1), .D(d[1]), .Q(q[1]));
    
endmodule