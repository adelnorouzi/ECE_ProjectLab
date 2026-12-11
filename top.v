module top
(
    input clk,           
    input btnC,          
    input [15:0] sw,     
    output [3:0] an,     
    output [6:0] seg,
    output [15:0] led  
);


wire [5:0] count;           
wire [5:0] stopwatch_cnt;   
wire [5:0] timer_cnt;       


wire clk_1Hz;       
wire btnC_1Hz;     

`ifndef SYNTHESIS
    assign clk_1Hz = clk;
`else
    clk_div #(.INPUT_FREQ(100_000_000), .OUTPUT_FREQ(1)) clk_div_1Hz
    (.iclk(clk) , .rst(btnC) , .oclk(clk_1Hz));
`endif


initial begin
`ifndef SYNTHESIS
    $display("Stopwatch/Timer Frequency set to 100MHz");
`else
    $display("Stopwatch/Timer Frequency set to 1Hz");
`endif
end

//Seven Segment Display Interface
seven_segment_inf seven_segment_inf_inst (.clk(clk), .rst(btnC), .count(count) , .anode(an), .segs(seg));



wire mode   = sw[0];        
wire run    = sw[1];        
wire load   = sw[2];        
wire [5:0] load_value = sw[15:10];      


wire stopwatch_en = run & ~mode;    // stopwatch runs when mode = 0 and run = 1
wire timer_en     = run &  mode;    // timer runs when mode = 1 and run = 1


assign count = mode ? timer_cnt : stopwatch_cnt;

//Stopwatch Module Instance
stopwatch stopwatch_inst (
    .clk   (clk_1Hz),
    .rst   (btnC),
    .en    (stopwatch_en),
    .state (stopwatch_cnt)
);


//Timer Module Instance
timer timer_inst (
    .clk        (clk_1Hz),
    .rst        (btnC),
    .en         (timer_en),
    .load       (load),
    .load_value (load_value),
    .state      (timer_cnt)
);

assign led = {timer_cnt, 1'b0, stopwatch_cnt, 3'b000};


endmodule
