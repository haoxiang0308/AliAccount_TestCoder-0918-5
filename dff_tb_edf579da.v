// Testbench for D Flip-Flop
module dff_testbench;
  
  // DUT (Device Under Test) inputs and outputs
  reg clk;
  reg reset;
  reg d;
  wire q;
  wire q_bar;
  
  // Instantiate the D flip-flop module
  // Note: This assumes the D flip-flop module is named 'dff'
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10 time units period
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Wait for a few clock cycles with reset active
    #15;
    
    // Deassert reset
    reset = 0;
    
    // Apply test vectors
    #10 d = 1;
    #20 d = 0;
    #20 d = 1;
    #20 d = 0;
    #20 d = 1;
    
    // Test with reset
    #10 reset = 1;
    #10 reset = 0;
    #10 d = 1;
    #20 d = 0;
    
    // End simulation
    #30 $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end

endmodule