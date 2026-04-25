`timescale 1ns / 1ps

module clock_divider_speed(
    input  wire       clk,
    input  wire       rst,
    input  wire       sw0,
    input  wire       sw1,
    output reg        tick
);

    reg [26:0] counter;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            counter <= 0;
            tick <= 0;
        end else begin
            counter <= counter + 1;
            tick <= 0;
            
            if (sw1 == 0 && sw0 == 0) begin
                if (counter == 2500000) begin
                    counter <= 0;
                    tick <= 1;
                end
            end else if (sw1 == 0 && sw0 == 1) begin
                if (counter == 50000000) begin
                    counter <= 0;
                    tick <= 1;
                end
            end else if (sw1 == 1 && sw0 == 0) begin
                if (counter == 25000000) begin
                    counter <= 0;
                    tick <= 1;
                end
            end else begin
                if (counter == 5000000) begin
                    counter <= 0;
                    tick <= 1;
                end
            end
        end
    end

endmodule