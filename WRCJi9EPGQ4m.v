// Testbench for D Flip-Flop
`timescale 1ns/1ps

module d_flip_flop_tb;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Output
    wire q;
    
    // Instantiate the D Flip-Flop module
    d_flip_flop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        d = 0;
        
        // Reset the flip-flop
        #10;
        reset = 0;
        
        // Test different input values
        #15 d = 1;  // After posedge clock, q should become 1
        #10 d = 0;  // After posedge clock, q should become 0
        #10 d = 1;  // After posedge clock, q should become 1
        #10 d = 0;  // After posedge clock, q should become 0
        
        // Test reset
        #10 reset = 1;  // q should become 0
        #10 reset = 0;
        d = 1;
        #10;
        
        // Finish simulation
        #20 $finish;
    end
    
    // Monitor signals
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b", $time, reset, d, q);
    end

endmodule