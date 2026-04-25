`timescale 1ns / 1ps

module nexys_top_file (
    input  wire        CLK100MHZ,
    input  wire        BTNC,
    input  wire        SW0,
    input  wire        SW1,
    output wire [15:0] LED
);

    wire rst = BTNC;
    wire tick;

    clock_divider_speed clk_div (
        .clk  (CLK100MHZ),
        .rst  (rst),
        .sw0  (SW0),
        .sw1  (SW1),
        .tick (tick)
    );

    led_pattern_gen pattern (
        .clk  (CLK100MHZ),
        .rst  (rst),
        .tick (tick),
        .sw0  (SW0),
        .sw1  (SW1),
        .led  (LED)
    );

endmodule