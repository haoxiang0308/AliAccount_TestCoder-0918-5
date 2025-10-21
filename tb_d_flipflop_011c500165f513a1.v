// Testbench for D Flip-Flop
module tb_d_flipflop;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;

    // Instantiate the D Flip-Flop module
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
        forever #5 clk = ~clk;  // Toggle clock every 5 time units
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Display header
        $display("Time\tReset\tD\tQ\tQ_bar");
        $monitor("%0t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // Wait for a few clock cycles with reset active
        #10;
        $display("\nTesting with reset active:");
        
        // Test with reset
        #20;
        
        // Deactivate reset and test data input
        reset = 0;
        $display("\nTesting with reset inactive:");
        
        // Test different input values
        d = 0;
        #20;
        
        d = 1;
        #20;
        
        d = 0;
        #20;
        
        d = 1;
        #20;
        
        // Test rapid changes
        $display("\nTesting rapid changes:");
        d = 0;
        #7;
        d = 1;
        #7;
        d = 0;
        #7;
        d = 1;
        #7;
        
        // Finish simulation
        #20;
        $display("\nTest completed.");
        $finish;
    end

endmodule