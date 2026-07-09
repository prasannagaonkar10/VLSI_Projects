`timescale 1ns/1ps

module tb_traffic_light;

reg clk;
reg reset;

wire red;
wire yellow;
wire green;

// Instantiate the Traffic Light Controller
traffic_light uut (
    .clk(clk),
    .reset(reset),
    .red(red),
    .yellow(yellow),
    .green(green)
);

// Clock Generation
always #5 clk = ~clk;

// Test Sequence
initial begin
    $dumpfile("traffic_light.vcd");
    $dumpvars(0, tb_traffic_light);

    clk = 0;
    reset = 1;

    #10;
    reset = 0;

    #100;

    $finish;
end

endmodule