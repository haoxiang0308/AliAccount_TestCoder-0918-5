// 交通灯控制器状态机
// 状态：红灯(RED)、绿灯(GREEN)、黄灯(YELLOW)
// 输入：clk (时钟), rst (复位), sensor (车辆检测传感器)
// 输出：red_light, green_light, yellow_light

module traffic_light_controller (
    input wire clk,
    input wire rst,
    input wire sensor,          // 1表示有车辆等待，0表示无车辆
    output reg red_light,
    output reg green_light,
    output reg yellow_light
);

    // 状态定义
    localparam [1:0] S_RED = 2'b00;
    localparam [1:0] S_GREEN = 2'b01;
    localparam [1:0] S_YELLOW = 2'b10;

    reg [1:0] current_state;
    reg [1:0] next_state;

    // 计数器用于控制每个状态的持续时间
    reg [7:0] counter;
    wire counter_done;

    // 不同状态下的计数值（可根据需要调整）
    localparam RED_TIME = 8'd60;      // 红灯持续60个时钟周期
    localparam GREEN_TIME = 8'd40;    // 绿灯持续40个时钟周期
    localparam YELLOW_TIME = 8'd5;    // 黄灯持续5个时钟周期

    // 根据当前状态选择计数时间
    reg [7:0] time_limit;
    always @(*) begin
        case (current_state)
            S_RED: time_limit = RED_TIME;
            S_GREEN: time_limit = GREEN_TIME;
            S_YELLOW: time_limit = YELLOW_TIME;
            default: time_limit = RED_TIME;
        endcase
    end

    assign counter_done = (counter >= time_limit);

    // 状态寄存器更新
    always @(posedge clk or posedge rst) begin
        if (rst)
            current_state <= S_RED;
        else
            current_state <= next_state;
    end

    // 下一状态逻辑
    always @(*) begin
        case (current_state)
            S_RED: begin
                if (counter_done)
                    next_state = S_GREEN;
                else
                    next_state = S_RED;
            end

            S_GREEN: begin
                if (counter_done)
                    next_state = S_YELLOW;
                else
                    next_state = S_GREEN;
            end

            S_YELLOW: begin
                if (counter_done)
                    next_state = S_RED;
                else
                    next_state = S_YELLOW;
            end

            default: next_state = S_RED;
        endcase
    end

    // 计数器逻辑
    always @(posedge clk or posedge rst) begin
        if (rst)
            counter <= 8'd0;
        else if (counter_done || current_state != next_state)
            counter <= 8'd0;
        else
            counter <= counter + 1'b1;
    end

    // 输出逻辑（根据当前状态点亮对应的灯）
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            red_light <= 1'b1;
            green_light <= 1'b0;
            yellow_light <= 1'b0;
        end else begin
            case (current_state)
                S_RED: begin
                    red_light <= 1'b1;
                    green_light <= 1'b0;
                    yellow_light <= 1'b0;
                end
                S_GREEN: begin
                    red_light <= 1'b0;
                    green_light <= 1'b1;
                    yellow_light <= 1'b0;
                end
                S_YELLOW: begin
                    red_light <= 1'b0;
                    green_light <= 1'b0;
                    yellow_light <= 1'b1;
                end
                default: begin
                    red_light <= 1'b1;
                    green_light <= 1'b0;
                    yellow_light <= 1'b0;
                end
            endcase
        end
    end

endmodule
