// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with Red, Yellow, and Green lights
// The timing can be adjusted by changing the COUNT_MAX parameter

module traffic_light_fsm(
    input wire clk,           // System clock
    input wire reset,         // System reset
    output reg [2:0] lights   // Output: [2] Red, [1] Yellow, [0] Green
);

    // State encoding
    parameter RED    = 3'b001;
    parameter YELLOW = 3'b010;
    parameter GREEN  = 3'b100;
    
    // Timing parameters (in clock cycles)
    // For a 50MHz clock (20ns period), these values give:
    // RED_TIME: 30 seconds (RED stays on for 30s)
    // GREEN_TIME: 20 seconds (GREEN stays on for 20s) 
    // YELLOW_TIME: 5 seconds (YELLOW stays on for 5s)
    parameter RED_TIME = 25000000;      // Adjust for desired red light duration
    parameter GREEN_TIME = 16666667;    // Adjust for desired green light duration
    parameter YELLOW_TIME = 8333333;    // Adjust for desired yellow light duration
    
    // Internal registers
    reg [2:0] current_state, next_state;
    reg [$clog2(max(RED_TIME, max(GREEN_TIME, YELLOW_TIME))):0] counter;
    
    // Helper function to find maximum
    function integer max;
        input integer a, b, c;
        begin
            max = a;
            if (b > max) max = b;
            if (c > max) max = c;
        end
    endfunction

    // State transition logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED;
            counter <= 0;
        end else begin
            if (counter < get_max_count(current_state)) begin
                counter <= counter + 1;
            end else begin
                counter <= 0;
                current_state <= next_state;
            end
        end
    end
    
    // Determine next state based on current state
    always @(*) begin
        case(current_state)
            RED:    next_state = GREEN;
            GREEN:  next_state = YELLOW;
            YELLOW: next_state = RED;
            default: next_state = RED;
        endcase
    end
    
    // Determine max count for each state
    function [$clog2(max(RED_TIME, max(GREEN_TIME, YELLOW_TIME))):0] get_max_count;
        input [2:0] state;
        begin
            case(state)
                RED:    get_max_count = RED_TIME;
                GREEN:  get_max_count = GREEN_TIME;
                YELLOW: get_max_count = YELLOW_TIME;
                default: get_max_count = RED_TIME;
            endcase
        end
    endfunction
    
    // Output logic - set which light is on based on current state
    always @(*) begin
        case(current_state)
            RED:    lights = 3'b100;  // Red light on (bit 2)
            YELLOW: lights = 3'b010;  // Yellow light on (bit 1)
            GREEN:  lights = 3'b001;  // Green light on (bit 0)
            default: lights = 3'b100; // Default to red
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] lights;
    
    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // 10ns period = 50MHz clock
    end
    
    // Test sequence
    initial begin
        $display("Time, Red, Yellow, Green");
        $monitor("%0t ns, %b, %b, %b", $time, lights[2], lights[1], lights[0]);
        
        reset = 1;
        #50;
        reset = 0;
        
        // Run for a few cycles to see state transitions
        #100000000;  // Run for ~100ms
        
        $finish;
    end

endmodule