// Testbench for D-FlipFlop
module test_d_flipflop_tb;

    reg clk;
    reg reset;
    reg d;
    wire q;
    wire q_bar;

    // Instantiate the D-FlipFlop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit period
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        $display("Time: %0t - After reset - q: %b, q_bar: %b", $time, q, q_bar);
        
        // Release reset and test different inputs
        reset = 0;
        #10;
        $display("Time: %0t - d=0 - q: %b, q_bar: %b", $time, q, q_bar);
        
        d = 1;
        #10;
        $display("Time: %0t - d=1 - q: %b, q_bar: %b", $time, q, q_bar);
        
        d = 0;
        #10;
        $display("Time: %0t - d=0 - q: %b, q_bar: %b", $time, q, q_bar);
        
        d = 1;
        #10;
        $display("Time: %0t - d=1 - q: %b, q_bar: %b", $time, q, q_bar);
        
        // Test reset again
        reset = 1;
        #10;
        $display("Time: %0t - After reset - q: %b, q_bar: %b", $time, q, q_bar);
        
        // End simulation
        #20;
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t - clk: %b, reset: %b, d: %b, q: %b, q_bar: %b", 
                 $time, clk, reset, d, q, q_bar);
    end

endmodule