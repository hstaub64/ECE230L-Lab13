module binary(
    input w, clk, reset,
    output z,
    output wire [2:0] State
);
    wire [2:0] Next;
    
    dff bitZero(
        .Default(1'b0),
        .D(Next[0]),
        .clk(clk),
        .reset(reset),
        .Q(State[0])
    );
    
    dff bitOne(
        .Default(1'b0),
        .D(Next[1]),
        .clk(clk),
        .reset(reset),
        .Q(State[1])
    );
    
    dff bitTwo(
        .Default(1'b0),
        .D(Next[2]),
        .clk(clk),
        .reset(reset),
        .Q(State[2])
    );
    
    // A = 000
    // B = 001
    // C = 010
    // D = 011
    // E = 100
    
    assign z = (~State[2] & State[1] & ~State[0]) | (State[2] & ~State[1] & ~State[0]);
    assign Next[0] =  w & (~State[2] & ~State[1] | ~State[2] & ~State[0]) | ~w & (~State[1] & ~State[0] | ~State[2] & State[1] & State[0]); 
    assign Next[1] = ~State[2] & (State[1] & ~State[0] | ~State[1] & State[0] | w & ~State[1]);
    assign Next[2] = w & (State[1] & State[0] & ~State[2] | ~State[1] & ~State[0] & State[2]);
    
endmodule