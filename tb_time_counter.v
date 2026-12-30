
`timescale 1ns/1ps

module tb_time_counter;

reg clk;
reg rst;
reg tick_1s;

wire [4:0] hours;
wire [5:0] minutes;
wire [5:0] seconds;

// DUT instantiation
time_counter uut (
    .clk(clk),
    .rst(rst),
    .tick_1s(tick_1s),
    .hours(hours),
    .minutes(minutes),
    .seconds(seconds)
);

// Clock generation
always #5 clk = ~clk;

// Test sequence
initial begin

    $dumpfile("sim/time_counter.vcd");
    $dumpvars(0, tb_time_counter);

    clk = 0;
    rst = 1;
    tick_1s = 0;

    #10;
    rst = 0;

    // Increment seconds
    repeat (5) begin
        @(negedge clk);
        tick_1s = 1;
        @(negedge clk);
        tick_1s = 0;
    end

    // Test minute rollover
        uut.seconds = 59;
        uut.minutes = 10;
        uut.hours = 8;
    @(negedge clk);
    tick_1s = 1;
    @(negedge clk);
    tick_1s = 0;


    #20;

    $finish;
end

initial begin
    $monitor("Time = %0d:%0d:%0d",
             hours, minutes, seconds);
end

endmodule
