// D-FlipFlop module
module dff(
  input clk,
  input reset,
  input d,
  output reg q,
  output wire q_bar
);

  // Invert q to get q_bar
  assign q_bar = ~q;

  // D-FlipFlop logic
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;
    else
      q <= d;
  end

endmodule