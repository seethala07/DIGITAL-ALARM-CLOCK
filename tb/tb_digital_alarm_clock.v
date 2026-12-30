

`timescale 1ns/1ps

module tb_digital_alarm_clock;

reg clk, reset;
reg inc_hour, inc_minute;

wire [6:0] seg1, seg2, seg3, seg4;
wire alarm_active;

wire [4:0] current_hour;
wire [5:0] current_minute, current_second;

wire [4:0] alarm_hour;
wire [5:0] alarm_minute;

integer pass_count;
integer fail_count;

digital_alarm_clock #(
    .CLK_FREQ(5)
) uut (
    .clk(clk),
    .reset(reset),
    .inc_hour(inc_hour),
    .inc_minute(inc_minute),
    .seg1(seg1),
    .seg2(seg2),
    .seg3(seg3),
    .seg4(seg4),
    .alarm_active(alarm_active),
    .current_hour(current_hour),
    .current_minute(current_minute),
    .current_second(current_second),
    .alarm_hour(alarm_hour),
    .alarm_minute(alarm_minute)
);

always #5 clk = ~clk;

task check_time;
input [4:0] expected_hour;
input [5:0] expected_minute;
input [5:0] expected_second;
begin
    if (current_hour === expected_hour &&
        current_minute === expected_minute &&
        current_second === expected_second) begin
        $display("PASS: Current time = %0d:%0d:%0d",
                 current_hour, current_minute, current_second);
        pass_count = pass_count + 1;
    end
    else begin
        $display("FAIL: Incorrect current time");
        $display("Actual: %0d:%0d:%0d",
                 current_hour, current_minute, current_second);
        fail_count = fail_count + 1;
    end
end
endtask

initial begin

    $dumpfile("sim/digital_alarm_clock.vcd");
    $dumpvars(0, tb_digital_alarm_clock);

    clk = 0;
    reset = 1;
    inc_hour = 0;
    inc_minute = 0;

    pass_count = 0;
    fail_count = 0;

    // Reset
    #20;
    reset = 0;
    #1;

    check_time(0, 0, 0);

// Check alarm activation at 00:00
if (alarm_active === 1'b1) begin
    $display("PASS: Alarm activates at matching time");
    pass_count = pass_count + 1;
end
else begin
    $display("FAIL: Alarm did not activate");
    fail_count = fail_count + 1;
end
// Wait for one complete second tick
	wait (current_second == 1);
	#1;
	check_time(0, 0, 1);
// Wait until the next minute
wait (current_minute == 1);
#1;

if (alarm_active === 1'b0) begin
    $display("PASS: Alarm deactivates after matching minute");
    pass_count = pass_count + 1;
end
else begin
    $display("FAIL: Alarm did not deactivate");
    fail_count = fail_count + 1;
end
    // Increment alarm hour
    @(negedge clk);
    inc_hour = 1;
    @(negedge clk);
    inc_hour = 0;
    #1;

    if (alarm_hour == 1) begin
        $display("PASS: Alarm hour increment");
        pass_count = pass_count + 1;
    end
    else begin
        $display("FAIL: Alarm hour increment");
        fail_count = fail_count + 1;
    end

    // Increment alarm minute
    @(negedge clk);
    inc_minute = 1;
    @(negedge clk);
    inc_minute = 0;
    #1;

    if (alarm_minute == 1) begin
        $display("PASS: Alarm minute increment");
        pass_count = pass_count + 1;
    end
    else begin
        $display("FAIL: Alarm minute increment");
        fail_count = fail_count + 1;
    end

    // Display status
    $display("Display: %07b %07b : %07b %07b",
             seg1, seg2, seg3, seg4);

    $display("Alarm Active: %b", alarm_active);

    #20;

    $display("--------------------------------");
    $display("TOTAL PASSED: %0d", pass_count);
    $display("TOTAL FAILED: %0d", fail_count);
    $display("--------------------------------");

    if (fail_count == 0)
        $display("TOP LEVEL TEST PASSED");
    else
        $display("TOP LEVEL TEST FAILED");

    $finish;

end

endmodule
