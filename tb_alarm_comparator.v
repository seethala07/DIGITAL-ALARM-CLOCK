`timescale 1ns/1ps


module tb_alarm_comparator;

reg [4:0] hours;
reg [5:0] minutes;

reg [4:0] alarm_hour;
reg [5:0] alarm_minute;

wire alarm_active;

// DUT instantiation
alarm_comparator uut (
.hours(hours),
.minutes(minutes),
.alarm_hour(alarm_hour),
.alarm_minute(alarm_minute),
.alarm_active(alarm_active)
);

initial begin

$dumpfile("sim/alarm_comparator.vcd");
$dumpvars(0, tb_alarm_comparator);

// Test 1: Different time
hours = 8;
minutes = 29;
alarm_hour = 8;
alarm_minute = 30;

#10;

if (alarm_active == 0)
$display("TEST 1 PASSED: No alarm");
else
$display("TEST 1 FAILED");

// Test 2: Exact time match
hours = 8;
minutes = 30;

#10;

if (alarm_active == 1)
$display("TEST 2 PASSED: Alarm activated");
else
$display("TEST 2 FAILED");

// Test 3: Different hour
hours = 10;
minutes = 30;

#10;

if (alarm_active == 0)
$display("TEST 3 PASSED: Different hour");
else
$display("TEST 3 FAILED");

// Test 4: Different minute
hours = 8;
minutes = 45;

#10;

if (alarm_active == 0)
$display("TEST 4 PASSED: Different minute");
else
$display("TEST 4 FAILED");

// Test 5: Midnight match
hours = 0;
minutes = 0;
alarm_hour = 0;
alarm_minute = 0;

#10;

if (alarm_active == 1)
$display("TEST 5 PASSED: Midnight match");
else
$display("TEST 5 FAILED");

$display("Simulation completed");

$finish;

end

endmodule
