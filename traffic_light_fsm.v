// Traffic Light Controller using Finite State Machine
// Designed to cycle through Red -> Green -> Yellow -> Red

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // System reset
    output reg [2:0] lights   // Output: [2] Red, [1] Yellow, [0] Green
);

    // Define states
    parameter RED    = 3'b001;
    parameter GREEN  = 3'b010;
    parameter YELLOW = 3'b100;
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Timer for controlling duration of each light
    reg [19:0] timer;  // 20-bit timer for longer delays
    parameter RED_TIME    = 20'd500000;    // Time for red light (adjustable)
    parameter GREEN_TIME  = 20'd300000;    // Time for green light (adjustable)
    parameter YELLOW_TIME = 20'd100000;    // Time for yellow light (adjustable)
    
    // State register - updates state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= RED;
        else
            current_state <= next_state;
    end
    
    // Timer - increments when not at max value, resets when state changes
    always @(posedge clk or posedge reset) begin
        if (reset)
            timer <= 20'd0;
        else if (current_state != next_state || timer == RED_TIME)  // Reset timer on state change
            timer <= 20'd0;
        else if (timer < RED_TIME)  // Cap timer at max value
            timer <= timer + 1'b1;
    end
    
    // Next state logic - determines next state based on current state and timer
    always @(*) begin
        case (current_state)
            RED: begin
                if (timer >= RED_TIME)
                    next_state = GREEN;
                else
                    next_state = RED;
            end
            
            GREEN: begin
                if (timer >= GREEN_TIME)
                    next_state = YELLOW;
                else
                    next_state = GREEN;
            end
            
            YELLOW: begin
                if (timer >= YELLOW_TIME)
                    next_state = RED;
                else
                    next_state = YELLOW;
            end
            
            default: next_state = RED;  // Safe state
        endcase
    end
    
    // Output logic - determines which light is on based on current state
    always @(*) begin
        case (current_state)
            RED:    lights = 3'b100;  // Red light on (bit 2)
            GREEN:  lights = 3'b010;  // Green light on (bit 0)
            YELLOW: lights = 3'b001;  // Yellow light on (bit 1)
            default: lights = 3'b100;  // Default to red
        endcase
    end
    
endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk, reset;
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
        forever #5 clk = ~clk;  // 10 time units period
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #20;
        reset = 0;
        
        // Run for some cycles to see state transitions
        #1000000;  // Run for a while to see transitions
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | State: %b | Lights (R/Y/G): %b", $time, uut.current_state, lights);
    end
    
endmodule