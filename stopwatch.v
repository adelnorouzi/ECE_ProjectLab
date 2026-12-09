module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     
);

    wire [5:0] inc;         
    wire       wrap;       
    wire [5:0] next_state; 

    
    assign inc = state + {5'b00000, en};

    
    assign wrap = (state == 6'd59) & en;

    assign next_state = wrap ? 6'd0 : inc;

    //Six flip-flops hold the count. Reset (btnC) is asynchronous.
    Dff ff0 (.d(next_state[0]), .clk(clk), .rst(rst), .q(state[0]));
    Dff ff1 (.d(next_state[1]), .clk(clk), .rst(rst), .q(state[1]));
    Dff ff2 (.d(next_state[2]), .clk(clk), .rst(rst), .q(state[2]));
    Dff ff3 (.d(next_state[3]), .clk(clk), .rst(rst), .q(state[3]));
    Dff ff4 (.d(next_state[4]), .clk(clk), .rst(rst), .q(state[4]));
    Dff ff5 (.d(next_state[5]), .clk(clk), .rst(rst), .q(state[5]));

endmodule