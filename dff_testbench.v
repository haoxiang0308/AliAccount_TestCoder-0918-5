// Тестовая плата для D-триггера
`timescale 1ns / 1ps

module dff_testbench;
    reg clk;
    reg rst;
    reg d;
    wire q;
    wire q_bar;

    // Instantiate the D flip-flop module
    dff uut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns period
    end

    // Test sequence
    initial begin
        // Initialize signals
        rst = 1;
        d = 0;
        #10;
        
        // Release reset
        rst = 0;
        #10;
        
        // Test different input combinations
        d = 1;
        #20;
        
        d = 0;
        #20;
        
        d = 1;
        #20;
        
        d = 0;
        #20;
        
        // Test with reset
        rst = 1;
        #10;
        rst = 0;
        
        // Final test
        d = 1;
        #20;
        
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t, CLK: %b, RST: %b, D: %b, Q: %b, Q_BAR: %b", 
                 $time, clk, rst, d, q, q_bar);
    end
endmodule

// Простой D-триггер для тестирования
module dff (
    input clk,
    input rst,
    input d,
    output reg q,
    output wire q_bar
);

    assign q_bar = ~q;

    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 0;
        else
            q <= d;
    end

endmodule