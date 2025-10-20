// Traffic Light Controller using Finite State Machine
// Designed for a simple traffic light system with pedestrian crossing

module traffic_light_fsm (
    input wire clk,
    input wire reset,
    input wire pedestrian_request,  // Pedestrian push button
    output reg [2:0] ns_light,      // North-South light: [2]=Red, [1]=Yellow, [0]=Green
    output reg [2:0] ew_light       // East-West light: [2]=Red, [1]=Yellow, [0]=Green
);

    // Define states for the traffic light FSM
    typedef enum logic [2:0] {
        NS_GREEN  = 3'b000,  // North-South Green, East-West Red
        NS_YELLOW = 3'b001,  // North-South Yellow, East-West Red
        EW_GREEN  = 3'b010,  // North-South Red, East-West Green
        EW_YELLOW = 3'b011,  // North-South Red, East-West Yellow
        PED_WAIT  = 3'b100   // Pedestrian crossing state (both red)
    } state_t;

    state_t current_state, next_state;

    // Timer for light duration
    reg [23:0] counter;  // 24-bit counter for timing
    parameter NS_GREEN_TIME = 24'd5000000;  // 5 seconds at 1MHz
    parameter NS_YELLOW_TIME = 24'd2000000; // 2 seconds at 1MHz
    parameter EW_GREEN_TIME = 24'd5000000;  // 5 seconds at 1MHz
    parameter EW_YELLOW_TIME = 24'd2000000; // 2 seconds at 1MHz
    parameter PED_TIME = 24'd7000000;       // 7 seconds for pedestrian crossing

    // State register
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            counter <= 24'd0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                counter <= 24'd0;
            end else begin
                counter <= counter + 24'd1;
            end
        end
    end

    // Next state logic
    always_comb begin
        case (current_state)
            NS_GREEN: begin
                if (pedestrian_request || counter >= NS_GREEN_TIME) begin
                    next_state = NS_YELLOW;
                end else begin
                    next_state = NS_GREEN;
                end
            end
            
            NS_YELLOW: begin
                if (counter >= NS_YELLOW_TIME) begin
                    next_state = EW_GREEN;
                end else begin
                    next_state = NS_YELLOW;
                end
            end
            
            EW_GREEN: begin
                if (pedestrian_request || counter >= EW_GREEN_TIME) begin
                    next_state = EW_YELLOW;
                end else begin
                    next_state = EW_GREEN;
                end
            end
            
            EW_YELLOW: begin
                if (counter >= EW_YELLOW_TIME) begin
                    next_state = NS_GREEN;
                end else begin
                    next_state = EW_YELLOW;
                end
            end
            
            default: next_state = NS_GREEN;  // Safe default
        endcase
    end

    // Output logic - set the light states based on current state
    always_comb begin
        case (current_state)
            NS_GREEN: begin
                ns_light = 3'b001;  // NS Green
                ew_light = 3'b100;  // EW Red
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // NS Yellow
                ew_light = 3'b100;  // EW Red
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // NS Red
                ew_light = 3'b001;  // EW Green
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // NS Red
                ew_light = 3'b010;  // EW Yellow
            end
            default: begin
                ns_light = 3'b100;  // NS Red (safe state)
                ew_light = 3'b100;  // EW Red (safe state)
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    reg pedestrian_request;
    wire [2:0] ns_light;
    wire [2:0] ew_light;

    // Instantiate the traffic light module
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .pedestrian_request(pedestrian_request),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period (100MHz for simulation)
    end

    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        pedestrian_request = 0;
        #20;
        reset = 0;
        
        // Normal operation - let it run through a few cycles
        #15000000;  // Run for about 15 million time units
        
        // Test pedestrian request during NS_GREEN
        #1000000;
        pedestrian_request = 1;
        #10000;
        pedestrian_request = 0;
        
        // Continue running
        #20000000;
        
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | NS Light: %b | EW Light: %b | State: %s", 
                 $time, ns_light, ew_light, 
                 uut.current_state.name());
    end

    // Write VCD file for waveform viewing
    initial begin
        $dumpfile("traffic_light_fsm.vcd");
        $dumpvars(0, tb_traffic_light_fsm);
    end
endmodule