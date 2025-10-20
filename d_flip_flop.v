// D Flip-Flop with asynchronous reset
`timescale 1ns/1ps

module d_flip_flop (
  input clk,
  input reset,
  input d,
  output reg q,
  output q_bar
);

  // Q_bar is simply the inverse of Q
  assign q_bar = ~q;

  // Main flip-flop logic
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;  // Reset output to 0
    else
      q <= d;  // Store input value
  end

endmodule