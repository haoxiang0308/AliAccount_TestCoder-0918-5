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
  
  // Instantiate the D flip-flop module
  // Note: This assumes the DFF module is named 'dff' with inputs clk, reset, d and outputs q, q_bar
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
    forever #5 clk = ~clk;  // 10ns period
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    $display("Time: %0t, Reset=1, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Release reset
    reset = 0;
    #10;
    $display("Time: %0t, Reset=0, D=0, Q=%b, Q_bar=%b", $time, q, q_bar);
    
    // Test D=1
    d = 1;
    #10;
    $display("Time: %0t, Reset=0, D=1, Q=%b, Q_bar=%b", $time, q, q_bar);
    
    // Test D=0
    d = 0;
    #10;
    $display("Time: %0t, Reset=0, D=0, Q=%b, Q_bar=%b", $time, q, q_bar);
    
    // Test D=1 again
    d = 1;
    #10;
    $display("Time: %0t, Reset=0, D=1, Q=%b, Q_bar=%b", $time, q, q_bar);
    
    // Test with reset in the middle
    reset = 1;
    #10;
    $display("Time: %0t, Reset=1, D=1, Q=%b, Q_bar=%b", $time, q, q_bar);
    
    // Release reset again
    reset = 0;
    #10;
    $display("Time: %0t, Reset=0, D=1, Q=%b, Q_bar=%b", $time, q, q_bar);
    
    // Finish simulation
    #20;
    $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t | CLK=%b RESET=%b D=%b | Q=%b Q_bar=%b", $time, clk, reset, d, q, q_bar);
  end

endmodule