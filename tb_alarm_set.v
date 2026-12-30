
`timescale 1ns/1ps

module tb_alarm_set;

reg clk;
reg rst;
reg inc_hour;
reg inc_minute;

wire [4:0] alarm_hour;
wire [5:0] alarm_minute;

// DUT instantiation
alarm_set uut (
    .clk(clk),
    .rst(rst),
    .inc_hour(inc_hour),
    .inc_minute(inc_minute),
    .alarm_hour(alarm_hour),
    .alarm_minute(alarm_minute)
);

// Clock generation
always #5 clk = ~clk;

// Task to increment hour
task press_hour;
begin
    @(negedge clk);
    inc_hour = 1;
    @(negedge clk);
    inc_hour = 0;
end
endtask

// Task to increment minute
task press_minute;
begin
    @(negedge clk);
    inc_minute = 1;
    @(negedge clk);
    inc_minute = 0;
end
endtask

// Test sequence
initial begin

    $dumpfile("sim/alarm_set.vcd");
    $dumpvars(0, tb_alarm_set);

    clk = 0;
    rst = 1;
    inc_hour = 0;
    inc_minute = 0;

    // Reset test
    repeat (2) @(negedge clk);
    rst = 0;

    $display("Reset: %0d:%0d",
             alarm_hour, alarm_minute);

    // Test 1: Hour increment
    press_hour();

    if (alarm_hour == 1)
        $display("TEST 1 PASSED: Hour increment");
    else
        $display("TEST 1 FAILED");

    // Test 2: Minute increment
    press_minute();

    if (alarm_minute == 1)
        $display("TEST 2 PASSED: Minute increment");
    else
        $display("TEST 2 FAILED");

    // Test 3: Simultaneous increment
    @(negedge clk);
    inc_hour = 1;
    inc_minute = 1;

    @(negedge clk);
    inc_hour = 0;
    inc_minute = 0;

    if (alarm_hour == 2 && alarm_minute == 2)
        $display("TEST 3 PASSED: Simultaneous increment");
    else
        $display("TEST 3 FAILED");

    // Test 4: Hour rollover
    uut.alarm_hour = 23;
    press_hour();

    if (alarm_hour == 0)
        $display("TEST 4 PASSED: Hour rollover");
    else
        $display("TEST 4 FAILED");

    // Test 5: Minute rollover
    uut.alarm_minute = 59;
    press_minute();

    if (alarm_minute == 0)
        $display("TEST 5 PASSED: Minute rollover");
    else
        $display("TEST 5 FAILED");

    $display("Final Alarm: %0d:%0d",
             alarm_hour, alarm_minute);

    $finish;
end

endmodule
