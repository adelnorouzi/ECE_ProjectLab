module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             
    input [5:0] load_value, 
    output [5:0] state     
);

    wire [5:0] dec;         
    wire       at_zero;     
    wire [5:0] run_state;   
    wire [5:0] en_state;    
    wire [5:0] next_state;  

   
    assign dec[0] = ~state[0];
    assign dec[1] = state[1] ^ (~state[0]);
    assign dec[2] = state[2] ^ (~state[0] & ~state[1]);
    assign dec[3] = state[3] ^ (~state[0] & ~state[1] & ~state[2]);
    assign dec[4] = state[4] ^ (~state[0] & ~state[1] & ~state[2] & ~state[3]);
    assign dec[5] = state[5] ^ (~state[0] & ~state[1] & ~state[2] & ~state[3] & ~state[4]);

    
    assign at_zero   = (state == 6'd0);
    assign run_state = at_zero ? state : dec;

   
    assign en_state = en ? run_state : state;


    assign next_state = load ? load_value : en_state;

    //Six flip-flops hold the count
    Dff ff0 (.d(next_state[0]), .clk(clk), .rst(rst), .q(state[0]));
    Dff ff1 (.d(next_state[1]), .clk(clk), .rst(rst), .q(state[1]));
    Dff ff2 (.d(next_state[2]), .clk(clk), .rst(rst), .q(state[2]));
    Dff ff3 (.d(next_state[3]), .clk(clk), .rst(rst), .q(state[3]));
    Dff ff4 (.d(next_state[4]), .clk(clk), .rst(rst), .q(state[4]));
    Dff ff5 (.d(next_state[5]), .clk(clk), .rst(rst), .q(state[5]));

endmodule