
`timescale 1ns/1ps

module tb_display_system;

reg [4:0] hours;
reg [5:0] minutes;

wire [6:0] seg1, seg2, seg3, seg4;

display_driver uut (
    .hours(hours),
    .minutes(minutes),
    .seg1(seg1),
    .seg2(seg2),
    .seg3(seg3),
    .seg4(seg4)
);

task check_time;
input [4:0] test_hour;
input [5:0] test_minute;
input [27:0] expected;
begin
    hours = test_hour;
    minutes = test_minute;
    #10;

    if ({seg1, seg2, seg3, seg4} === expected)
        $display("PASS: %02d:%02d", test_hour, test_minute);
    else begin
        $display("FAIL: %02d:%02d", test_hour, test_minute);
        $display("Expected: %028b", expected);
        $display("Actual:   %028b",
                 {seg1, seg2, seg3, seg4});
    end
end
endtask

initial begin

    // 08:35
    check_time(8, 35,
        {7'b1111110, 7'b1111111,
         7'b1111001, 7'b1011011});

    // 12:09
    check_time(12, 9,
        {7'b0110000, 7'b1101101,
         7'b1111110, 7'b1111011});

    // 23:59
    check_time(23, 59,
        {7'b1101101, 7'b1111001,
         7'b1011011, 7'b1111011});

    // 00:00
    check_time(0, 0,
        {7'b1111110, 7'b1111110,
         7'b1111110, 7'b1111110});

    // 00:00 after another input update
    check_time(0, 0,
        {7'b1111110, 7'b1111110,
         7'b1111110, 7'b1111110});

    $display("Display System Verification Completed");
    $finish;

end

endmodule
