// Traffic Light Controller using Finite State Machine
module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light,  // North-South lights: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_light   // East-West lights: [2]Red, [1]Yellow, [0]Green
);

    // Define states for the traffic light controller
    parameter IDLE = 3'b000,
              NS_GREEN = 3'b001,    // North-South Green, East-West Red
              NS_YELLOW = 3'b010,   // North-South Yellow, East-West Red
              EW_GREEN = 3'b011,    // North-South Red, East-West Green
              EW_YELLOW = 3'b100;   // North-South Red, East-West Yellow

    reg [2:0] current_state, next_state;
    
    // Timer for controlling state duration
    reg [23:0] timer;  // 24-bit timer for longer delays
    parameter NS_GREEN_TIME = 24'h989680;   // ~10 seconds at 100MHz clock
    parameter YELLOW_TIME = 24'h2DC6C0;     // ~5 seconds at 100MHz clock
    parameter EW_GREEN_TIME = 24'h989680;   // ~10 seconds at 100MHz clock

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            timer <= 24'b0;
        end
        else begin
            current_state <= next_state;
            if (current_state == next_state) begin
                timer <= timer + 1'b1;
            end
            else begin
                timer <= 24'b0;
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = NS_GREEN;
            NS_GREEN: 
                if (timer >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            NS_YELLOW:
                if (timer >= YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            EW_GREEN:
                if (timer >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            EW_YELLOW:
                if (timer >= YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            default: next_state = IDLE;
        endcase
    end

    // Output logic - light control
    always @(*) begin
        case (current_state)
            IDLE: begin
                ns_light = 3'b100;  // North-South: Red
                ew_light = 3'b100;  // East-West: Red
            end
            NS_GREEN: begin
                ns_light = 3'b001;  // North-South: Green
                ew_light = 3'b100;  // East-West: Red
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // North-South: Yellow
                ew_light = 3'b100;  // East-West: Red
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // North-South: Red
                ew_light = 3'b001;  // East-West: Green
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // North-South: Red
                ew_light = 3'b010;  // East-West: Yellow
            end
            default: begin
                ns_light = 3'b100;  // North-South: Red
                ew_light = 3'b100;  // East-West: Red
            end
        endcase
    end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit period
    end
    
    initial begin
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for several cycles
        #5000;
        $finish;
    end
    
    // Monitor the outputs
    initial begin
        $monitor("Time: %0t | NS Lights: %b (R=%b, Y=%b, G=%b) | EW Lights: %b (R=%b, Y=%b, G=%b)", 
                 $time, 
                 ns_light, ns_light[2], ns_light[1], ns_light[0],
                 ew_light, ew_light[2], ew_light[1], ew_light[0]);
    end

endmodule