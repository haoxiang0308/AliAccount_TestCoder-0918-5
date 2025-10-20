// Testbench for D Flip-Flop
module testbench_dff;

    // Declare signals
    reg clk;
    reg reset;
    reg d;
    wire q;

    // Instantiate the D Flip-Flop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Clock generation - 10 time units period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clock every 5 time units
    end

    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Wait for a few clock cycles with reset active
        #15;
        
        // Release reset
        reset = 0;
        
        // Apply test vectors
        #10 d = 1;      // Set D to 1 on next clock cycle
        #20 d = 0;      // Set D to 0 after 2 cycles
        #20 d = 1;      // Set D to 1 after 2 more cycles
        #20 d = 0;      // Set D to 0 after 2 more cycles
        #20 d = 1;      // Set D to 1 after 2 more cycles
        
        // Additional cycles to observe behavior
        #30;
        
        // End simulation
        $display("Simulation completed");
        $finish;
    end

    // Monitor important signals
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b", $time, reset, d, q);
    end

    // Write VCD file for waveform viewing
    initial begin
        $dumpfile("testbench_dff_3k9p2m4n.vcd");
        $dumpvars(0, testbench_dff);
    end

endmodule