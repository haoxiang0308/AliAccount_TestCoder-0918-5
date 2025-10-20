// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
  
  // Inputs
  reg clk;
  reg reset;
  reg d;
  
  // Outputs
  wire q;
  wire q_bar;
  
  // Instantiate the D Flip-Flop module
  d_flip_flop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10ns period
  end
  
  // Test stimulus
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Wait for a few clock cycles
    #20;
    
    // Release reset
    reset = 0;
    
    // Apply test vectors
    #10;
    d = 1;     // Set D to 1
    #20;
    d = 0;     // Set D to 0
    #20;
    d = 1;     // Set D to 1
    #20;
    reset = 1; // Reset the flip-flop
    #10;
    reset = 0;
    #20;
    d = 0;     // Set D to 0
    #20;
    d = 1;     // Set D to 1
    #20;
    
    // End simulation
    $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t ns, CLK: %b, RESET: %b, D: %b, Q: %b, Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end
  
  // Write VCD file for waveform viewing
  initial begin
    $dumpfile("dff_testbench.vcd");
    $dumpvars(0, dff_testbench);
  end
  
endmodule