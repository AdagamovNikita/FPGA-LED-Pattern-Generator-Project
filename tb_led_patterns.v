`timescale 1ns / 1ps

module tb_led_patterns;

    reg CLK100MHZ;
    reg BTNC;
    reg SW0;
    reg SW1;
    wire [15:0] LED;

    nexys_top_file dut (
        .CLK100MHZ(CLK100MHZ),
        .BTNC(BTNC),
        .SW0(SW0),
        .SW1(SW1),
        .LED(LED)
    );

    initial begin
        CLK100MHZ = 0;
        forever #5 CLK100MHZ = ~CLK100MHZ;
    end

    initial begin
        BTNC = 1;
        SW0 = 0;
        SW1 = 0;
        
        #100;
        BTNC = 0;
        
        #100000000;
        SW0 = 1;
        #200000000;
        SW0 = 0;
        SW1 = 1;
        #200000000;
        SW0 = 1;
        SW1 = 1;
        #200000000;
        SW0 = 0;
        SW1 = 0;
        #100000000;
        
        $stop;
    end

endmodule