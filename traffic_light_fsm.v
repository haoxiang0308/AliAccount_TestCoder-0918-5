// Traffic Light Controller using Finite State Machine
// Designed with Verilog

module traffic_light_fsm (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light,  // North-South lights: Red[2], Yellow[1], Green[0]
    output reg [2:0] ew_light   // East-West lights: Red[2], Yellow[1], Green[0]
);

    // Define states
    parameter IDLE = 3'b000;
    parameter NS_GREEN = 3'b001;    // North-South Green, East-West Red
    parameter NS_YELLOW = 3'b010;   // North-South Yellow, East-West Red
    parameter EW_GREEN = 3'b011;    // North-South Red, East-West Green
    parameter EW_YELLOW = 3'b100;   // North-South Red, East-West Yellow
    
    // Internal signals
    reg [2:0] current_state, next_state;
    
    // Counter for timing
    reg [23:0] counter;  // 24-bit counter for timing control
    
    // Timing parameters (assuming 50MHz clock, so 1s = 50,000,000 cycles)
    parameter T_5SEC = 24'd250000000;  // 5 seconds (approx)
    parameter T_3SEC = 24'd150000000;  // 3 seconds (approx)
    parameter T_30SEC = 24'd1500000000; // 30 seconds (approx)
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            counter <= 24'b0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                counter <= 24'b0;  // Reset counter when changing state
            end else begin
                counter <= counter + 1;  // Increment counter each cycle
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: 
                if (reset) next_state = IDLE;
                else next_state = NS_GREEN;
                
            NS_GREEN:
                if (counter >= T_30SEC) next_state = NS_YELLOW;
                else next_state = NS_GREEN;
                
            NS_YELLOW:
                if (counter >= T_5SEC) next_state = EW_GREEN;
                else next_state = NS_YELLOW;
                
            EW_GREEN:
                if (counter >= T_30SEC) next_state = EW_YELLOW;
                else next_state = EW_GREEN;
                
            EW_YELLOW:
                if (counter >= T_5SEC) next_state = NS_GREEN;
                else next_state = EW_YELLOW;
                
            default: next_state = IDLE;
        endcase
    end
    
    // Output logic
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

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // 50MHz clock (20ns period / 10ns half period)
    end
    
    // Test sequence
    initial begin
        $display("Time, NS_Light, EW_Light (R=4, Y=2, G=1)");
        reset = 1;
        #100;
        reset = 0;
        
        // Run simulation for a period of time
        #2000000000;  // Run for about 20 seconds of simulation
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor($time, " - NS: %d (R=%b Y=%b G=%b), EW: %d (R=%b Y=%b G=%b)", 
                 ns_light, ns_light[2], ns_light[1], ns_light[0],
                 ew_light, ew_light[2], ew_light[1], ew_light[0]);
    end
    
endmodule