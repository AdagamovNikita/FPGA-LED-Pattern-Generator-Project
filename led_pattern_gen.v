`timescale 1ns / 1ps

module led_pattern_gen (
    input  wire        clk,
    input  wire        rst,
    input  wire        tick,
    input  wire        sw0,
    input  wire        sw1,
    output reg  [15:0] led
);

    reg [3:0] pos;
    reg blink;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pos <= 0;
            blink <= 0;
            led <= 16'h0000;
        end else if (tick) begin
            if (sw1 == 0 && sw0 == 0) begin
                blink <= ~blink;
                led <= blink ? 16'hFFFF : 16'h0000;
            end else begin
                if (pos == 15)
                    pos <= 0;
                else
                    pos <= pos + 1;
                    
                led <= (1 << pos);
            end
        end
    end

endmodule