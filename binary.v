module binary(
    input w,
    input clk,
    input reset,
    output [2:0] State, z
);

    // state 2 is x 1 is y and 0 is z

    wire [2:0] Next;

    dff zero(
        .Default(1'b0),
        .D(Next[0]),
        .clk(clk),
        .Q(State[0]),
        .reset(reset)
    );

    dff one(
        .Default(1'b0),
        .D(Next[1]),
        .clk(clk),
        .Q(State[1]),
        .reset(reset)
    );
    
    dff two(
        .Default(1'b0),
        .D(Next[2]),
        .clk(clk),
        .Q(State[2]),
        .reset(reset)
    );
    
    wire x, y, z;
    assign x = State[2];
    assign y = State[1];
    assign u = State[0];
    
    assign z = (y & ~u) | x;
    assign Next[0] = (~y | u | w) & (~y | ~u | ~w) & (y | ~u | w) & (~x | ~w);
    assign Next[1] = (~y & u & ~w) | (~x & ~y & w) | (y & ~u);
    assign Next[2] = (y & u & w) | (x & w);

endmodule
