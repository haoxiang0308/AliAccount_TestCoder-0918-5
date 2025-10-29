// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller with 4 states:
// - RED state (for one direction)
// - GREEN state 
// - YELLOW state
// - RED2 state (for other direction - kept simple as red for both directions briefly)

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // System reset
    output reg [2:0] NS_light, // North-South traffic light (Red=3'b100, Yellow=3'b010, Green=3'b001)
    output reg [2:0] EW_light  // East-West traffic light (Red=3'b100, Yellow=3'b010, Green=3'b001)
);

    // Define states for the FSM
    parameter RED      = 3'b000;
    parameter GREEN    = 3'b001;
    parameter YELLOW   = 3'b010;
    parameter RED2     = 3'b011;  // Brief both-red state for safety
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Timer for controlling state duration
    reg [23:0] timer;  // 24-bit timer for longer durations
    parameter RED_TIME    = 24'd5000000;   // 5 seconds at 10MHz clock
    parameter GREEN_TIME  = 24'd3000000;   // 3 seconds
    parameter YELLOW_TIME = 24'd1000000;   // 1 second
    parameter RED2_TIME   = 24'd500000;    // 0.5 second both red
    
    // State register - updates state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED;
            timer <= 24'd0;
        end else begin
            if (timer < 24'hFFFFFF) begin
                timer <= timer + 1;
            end
            
            // State transition
            current_state <= next_state;
            
            // Reset timer when changing state
            if (next_state != current_state) begin
                timer <= 24'd0;
            end
        end
    end
    
    // Next state logic - determines what state comes next based on current state and timer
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
                    next_state = RED2;
                else
                    next_state = YELLOW;
            end
            RED2: begin
                if (timer >= RED2_TIME)
                    next_state = RED;
                else
                    next_state = RED2;
            end
            default: next_state = RED;
        endcase
    end
    
    // Output logic - sets the traffic light colors based on current state
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            NS_light <= 3'b100;  // Start with NS red
            EW_light <= 3'b100;  // Start with EW red
        end else begin
            case (current_state)
                RED: begin
                    NS_light <= 3'b100;  // NS Red
                    EW_light <= 3'b001;  // EW Green
                end
                GREEN: begin
                    NS_light <= 3'b001;  // NS Green
                    EW_light <= 3'b100;  // EW Red
                end
                YELLOW: begin
                    NS_light <= 3'b010;  // NS Yellow
                    EW_light <= 3'b100;  // EW Red
                end
                RED2: begin
                    NS_light <= 3'b100;  // NS Red
                    EW_light <= 3'b100;  // EW Red
                end
                default: begin
                    NS_light <= 3'b100;  // NS Red
                    EW_light <= 3'b100;  // EW Red
                end
            endcase
        end
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] NS_light;
    wire [2:0] EW_light;
    
    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .NS_light(NS_light),
        .EW_light(EW_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period = 100MHz, but timer values assume 10MHz
    end
    
    // Initialize and run test
    initial begin
        $display("Time, NS_light, EW_light, State Description");
        $monitor("%0t, NS:%b, EW:%b", $time, NS_light, EW_light);
        
        reset = 1;
        #20;
        reset = 0;
        
        // Run for a full cycle
        #100000000;  // Run for a long time to see multiple cycles
        
        $finish;
    end
    
endmodule