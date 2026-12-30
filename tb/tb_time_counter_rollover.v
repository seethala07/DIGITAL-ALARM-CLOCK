
`timescale 1ns/1ps

module tb_time_counter_rollover;

reg clk;
reg rst;
reg tick_1s;

wire [4:0] hours;
wire [5:0] minutes;
wire [5:0] seconds;

integer i;

time_counter uut (
    .clk(clk),
    .rst(rst),
    .tick_1s(tick_1s),
    .hours(hours),
    .minutes(minutes),
    .seconds(seconds)
);

always #5 clk = ~clk;

task send_tick;
begin
    @(negedge clk);
    tick_1s = 1;

    @(negedge clk);
    tick_1s = 0;
end
endtask

initial begin
    clk = 0;
    rst = 1;
    tick_1s = 0;

    repeat (2) @(negedge clk);
    rst = 0;

    // Test seconds rollover
    for (i = 0; i < 59; i = i + 1)
        send_tick();

    if (hours == 0 && minutes == 0 && seconds == 59)
        $display("PASS: Seconds counting");
    else
        $error("FAIL: Seconds counting");

    send_tick();

    if (hours == 0 && minutes == 1 && seconds == 0)
        $display("PASS: Seconds to minutes rollover");
    else
        $error("FAIL: Seconds to minutes rollover");

    // Continue until 01:00:00
        for (i = 0; i < 59*60; i = i + 1)
        send_tick();

    if (hours == 1 && minutes == 0 && seconds == 0)
        $display("PASS: Minutes to hours rollover");
    else
        $error("FAIL: Minutes to hours rollover");

    // Continue until 23:59:59
    for (i = 0; i < 23*3600 + 59*60 + 59 - 3600; i = i + 1)
        send_tick();

    if (hours == 23 && minutes == 59 && seconds == 59)
        $display("PASS: 23:59:59 reached");
    else
        $error("FAIL: 23:59:59 reached");

    // Test 24-hour rollover
    send_tick();

    if (hours == 0 && minutes == 0 && seconds == 0)
        $display("PASS: 24-hour rollover");
    else
        $error("FAIL: 24-hour rollover");

    $display("Time Counter Verification Completed");

    $finish;
end

endmodule
