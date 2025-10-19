// Testbench for Traffic Light Controller
module traffic_light_tb;

reg clk;
reg reset;
wire [2:0] ns_light;  // North-South lights: [2] Red, [1] Yellow, [0] Green
wire [2:0] ew_light;  // East-West lights: [2] Red, [1] Yellow, [0] Green

// Instantiate the traffic light controller
traffic_light_controller uut (
    .clk(clk),
    .reset(reset),
    .ns_light(ns_light),
    .ew_light(ew_light)
);

// Clock generation - 25MHz clock (40ns period = 20ns half cycle)
initial begin
    clk = 0;
    forever #20 clk = ~clk;  // 20ns half cycle = 40ns period = 25MHz
end

// Test sequence
initial begin
    $display("Time\tNS_Light\tEW_Light\tState Description");
    $monitor("%0t\t%b\t\t%b\t", $time, ns_light, ew_light);
    
    reset = 1;
    #100;
    reset = 0;
    $display("Reset released - starting traffic light sequence");
    
    // Run simulation for approximately 25 seconds of simulated time
    #1000000000;  // 1 billion ns = 25MHz clock * 25M cycles for 1s * ~40s of simulation
    
    $display("Simulation finished");
    $finish;
end

endmodule