// Traffic Light Controller using Finite State Machine
module traffic_light_controller (
    input clk,
    input reset,
    output reg [2:0] ns_light,  // North-South lights: [2] Red, [1] Yellow, [0] Green
    output reg [2:0] ew_light   // East-West lights: [2] Red, [1] Yellow, [0] Green
);

// Define states
parameter IDLE = 3'b000,
          NS_GREEN = 3'b001,
          NS_YELLOW = 3'b010,
          EW_GREEN = 3'b011,
          EW_YELLOW = 3'b100;

reg [2:0] current_state, next_state;

// Clock divider to slow down the state transitions
reg [23:0] counter;
parameter COUNT_MAX = 24'd25000000; // Assuming 25MHz clock for 1 second intervals

always @(posedge clk or posedge reset) begin
    if (reset) begin
        counter <= 24'b0;
    end else begin
        if (counter < COUNT_MAX)
            counter <= counter + 1'b1;
        else
            counter <= 24'b0;
    end
end

// State register
always @(posedge clk or posedge reset) begin
    if (reset)
        current_state <= IDLE;
    else if (counter == COUNT_MAX)  // Transition only when counter reaches max
        current_state <= next_state;
end

// Next state logic
always @(*) begin
    case (current_state)
        IDLE:       next_state = NS_GREEN;
        NS_GREEN:   next_state = NS_YELLOW;
        NS_YELLOW:  next_state = EW_GREEN;
        EW_GREEN:   next_state = EW_YELLOW;
        EW_YELLOW:  next_state = NS_GREEN;  // Return to NS_GREEN
        default:    next_state = IDLE;
    endcase
end

// Output logic - set traffic lights based on current state
always @(*) begin
    case (current_state)
        IDLE: begin
            ns_light = 3'b100;  // NS: Red
            ew_light = 3'b100;  // EW: Red
        end
        NS_GREEN: begin
            ns_light = 3'b001;  // NS: Green
            ew_light = 3'b100;  // EW: Red
        end
        NS_YELLOW: begin
            ns_light = 3'b010;  // NS: Yellow
            ew_light = 3'b100;  // EW: Red
        end
        EW_GREEN: begin
            ns_light = 3'b100;  // NS: Red
            ew_light = 3'b001;  // EW: Green
        end
        EW_YELLOW: begin
            ns_light = 3'b100;  // NS: Red
            ew_light = 3'b010;  // EW: Yellow
        end
        default: begin
            ns_light = 3'b100;  // NS: Red
            ew_light = 3'b100;  // EW: Red
        end
    endcase
end

endmodule