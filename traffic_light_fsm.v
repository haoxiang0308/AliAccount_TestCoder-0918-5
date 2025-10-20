// Traffic Light Controller using Finite State Machine
// Controls a simple traffic light system with RED, YELLOW, GREEN lights
// for both North-South and East-West directions

module traffic_light_fsm (
    input clk,           // System clock
    input reset,         // System reset
    output reg [2:0] ns_light,   // North-South light: [2]RED, [1]YELLOW, [0]GREEN
    output reg [2:0] ew_light    // East-West light: [2]RED, [1]YELLOW, [0]GREEN
);

    // Define states for the traffic light FSM
    typedef enum reg [2:0] {
        NS_GREEN  = 3'b000,  // North-South Green, East-West Red
        NS_YELLOW = 3'b001,  // North-South Yellow, East-West Red
        EW_GREEN  = 3'b010,  // North-South Red, East-West Green
        EW_YELLOW = 3'b011   // North-South Red, East-West Yellow
    } state_t;

    state_t current_state, next_state;

    // Counter for timing control
    reg [23:0] counter;  // 24-bit counter for longer timing periods
    parameter NS_GREEN_TIME = 24'd5000000;   // Time for NS Green (adjust as needed)
    parameter NS_YELLOW_TIME = 24'd1000000;  // Time for NS Yellow
    parameter EW_GREEN_TIME = 24'd5000000;   // Time for EW Green
    parameter EW_YELLOW_TIME = 24'd1000000;  // Time for EW Yellow

    // State register - synchronous reset
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            counter <= 24'd0;
        end
        else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                counter <= 24'd0;  // Reset counter when changing states
            end
            else begin
                counter <= counter + 24'd1;  // Increment counter each clock
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                if (counter >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            end
            NS_YELLOW: begin
                if (counter >= NS_YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            end
            EW_GREEN: begin
                if (counter >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            end
            EW_YELLOW: begin
                if (counter >= EW_YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            end
            default: next_state = NS_GREEN;  // Safe default
        endcase
    end

    // Output logic - set light values based on current state
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                ns_light = 3'b001;  // NS Green ON
                ew_light = 3'b100;  // EW Red ON
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // NS Yellow ON
                ew_light = 3'b100;  // EW Red ON
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // NS Red ON
                ew_light = 3'b001;  // EW Green ON
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // NS Red ON
                ew_light = 3'b010;  // EW Yellow ON
            end
            default: begin
                ns_light = 3'b100;  // NS Red ON (safe state)
                ew_light = 3'b100;  // EW Red ON (safe state)
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk, reset;
    wire [2:0] ns_light, ew_light;

    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end

    // Stimulus
    initial begin
        reset = 1;
        #20;
        reset = 0;

        // Run simulation for several cycles to see state transitions
        #50000000;  // Run for a long time to see multiple cycles
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | NS Light: %b (R=%b, Y=%b, G=%b) | EW Light: %b (R=%b, Y=%b, G=%b)",
                 $time, 
                 ns_light, ns_light[2], ns_light[1], ns_light[0],
                 ew_light, ew_light[2], ew_light[1], ew_light[0]);
    end

endmodule