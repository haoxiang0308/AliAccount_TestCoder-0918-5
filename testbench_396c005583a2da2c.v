// Testbench for D-FlipFlop
module dff_testbench;

  // Inputs
  reg clk;
  reg reset;
  reg d;
  
  // Outputs
  wire q;
  wire q_bar;

  // Instantiate the D-FlipFlop module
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
    forever #5 clk = ~clk; // 10 time units period
  end

  // Test stimulus
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Wait for a few clock cycles
    #10;
    
    // Release reset
    reset = 0;
    #10;
    
    // Test different input combinations
    d = 1;
    #20;
    
    d = 0;
    #20;
    
    d = 1;
    #20;
    
    d = 0;
    #20;
    
    // Test with reset
    reset = 1;
    #15;
    
    reset = 0;
    d = 1;
    #20;
    
    // Finish simulation
    $finish;
  end

  // Monitor outputs
  initial begin
    $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end

endmodule