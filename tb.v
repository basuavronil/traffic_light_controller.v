`timescale 1ms/1us

module tb_traffic_light_controller;

    reg clk;
    reg reset;
    wire [1:0] NS;
    wire [1:0] EW;

    traffic_light_controller dut (
        .clk(clk),
        .reset(reset),
        .NS(NS),
        .EW(EW)
    );

    initial begin
        clk = 0;
        forever #167 clk = ~clk;
    end

    initial begin
        reset = 1;
        #50;
        reset = 0;
    end

    initial begin
        #5000; 
        $finish;
    end

    initial begin
        $display("time\treset\tNS\tEW");
        $monitor("%0t\t%b\t%02b\t%02b", $time, reset, NS, EW);
    end

endmodule
