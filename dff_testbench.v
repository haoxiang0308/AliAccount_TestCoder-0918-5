// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
  // Inputs
  reg D;
  reg CLK;
  reg RST;
  
  // Outputs
  wire Q;
  wire Q_N;
  
  // Instantiate the D Flip-Flop module
  // Assuming the module is named 'dff' with ports (D, CLK, RST, Q, Q_N)
  dff uut (
    .D(D),
    .CLK(CLK),
    .RST(RST),
    .Q(Q),
    .Q_N(Q_N)
  );
  
  // Clock generation - 10ns period
  initial begin
    CLK = 0;
    forever #5 CLK = ~CLK;  // Toggle clock every 5 time units
  end
  
  // Test stimulus
  initial begin
    // Initialize signals
    D = 0;
    RST = 1;
    
    // Reset the flip-flop
    #10;
    RST = 0;
    
    // Test different input combinations
    #10;
    D = 1;
    #20;
    D = 0;
    #20;
    D = 1;
    #20;
    D = 0;
    #20;
    
    // Test reset
    RST = 1;
    #10;
    RST = 0;
    
    // Continue with more tests
    D = 1;
    #20;
    D = 0;
    #20;
    
    // End simulation
    #20;
    $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t ns | D: %b | CLK: %b | RST: %b | Q: %b | Q_N: %b", 
             $time, D, CLK, RST, Q, Q_N);
  end

endmodule