// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with 3 states:
// - RED state: Red light on for 50 cycles
// - GREEN state: Green light on for 30 cycles  
// - YELLOW state: Yellow light on for 10 cycles

module traffic_light_fsm (
    input wire clk,
    input wire reset,
    output reg red,
    output reg yellow, 
    output reg green
);

    // Define states
    typedef enum reg [1:0] {
        RED_STATE     = 2'b00,
        GREEN_STATE   = 2'b01, 
        YELLOW_STATE  = 2'b10
    } state_t;
    
    state_t current_state, next_state;
    
    // Timer for controlling state duration
    reg [7:0] timer;
    parameter RED_TIME = 8'd50;      // 50 cycles for red
    parameter GREEN_TIME = 8'd30;    // 30 cycles for green
    parameter YELLOW_TIME = 8'd10;   // 10 cycles for yellow
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            timer <= 8'd0;
        end else begin
            current_state <= next_state;
            if (current_state == next_state) begin
                // Only increment timer when staying in same state
                timer <= timer + 1;
            end else begin
                // Reset timer when changing states
                timer <= 8'd0;
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case(current_state)
            RED_STATE: begin
                if (timer >= RED_TIME - 1) 
                    next_state = GREEN_STATE;
                else
                    next_state = RED_STATE;
            end
            
            GREEN_STATE: begin
                if (timer >= GREEN_TIME - 1)
                    next_state = YELLOW_STATE;
                else
                    next_state = GREEN_STATE;
            end
            
            YELLOW_STATE: begin
                if (timer >= YELLOW_TIME - 1)
                    next_state = RED_STATE;
                else
                    next_state = YELLOW_STATE;
            end
            
            default: next_state = RED_STATE;
        endcase
    end
    
    // Output logic - set traffic light outputs based on current state
    always @(*) begin
        case(current_state)
            RED_STATE: begin
                red = 1'b1;
                yellow = 1'b0;
                green = 1'b0;
            end
            
            GREEN_STATE: begin
                red = 1'b0;
                yellow = 1'b0;
                green = 1'b1;
            end
            
            YELLOW_STATE: begin
                red = 1'b0;
                yellow = 1'b1;
                green = 1'b0;
            end
            
            default: begin
                red = 1'b1;   // Default to red for safety
                yellow = 1'b0;
                green = 1'b0;
            end
        endcase
    end
    
endmodule

// Testbench for traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire red, yellow, green;
    
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset), 
        .red(red),
        .yellow(yellow),
        .green(green)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end
    
    // Test sequence
    initial begin
        $display("Time, Red, Yellow, Green, State");
        reset = 1;
        #10;
        reset = 0;
        
        // Run simulation for 500 time units
        #500;
        $finish;
    end
    
    // Monitor outputs
    always @(posedge clk) begin
        if (!reset) begin
            // Decode state based on outputs for display
            if (red && !yellow && !green) 
                $display("%0t, %b, %b, %b, RED", $time, red, yellow, green);
            else if (!red && !yellow && green) 
                $display("%0t, %b, %b, %b, GREEN", $time, red, yellow, green);
            else if (!red && yellow && !green) 
                $display("%0t, %b, %b, %b, YELLOW", $time, red, yellow, green);
        end
    end
    
endmodule