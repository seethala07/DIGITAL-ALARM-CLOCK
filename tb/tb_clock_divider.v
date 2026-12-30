
`timescale 1ns/1ps

module tb_clock_divider;

    reg clk;
    reg reset;
    wire tick_1s;

    // Instantiate clock divider
    clock_divider #(
        .CLK_FREQ(5)
    ) DUT (
        .clk(clk),
        .reset(reset),
        .tick_1s(tick_1s)
    );

    // Generate clock: 10 ns period
    always #5 clk = ~clk;

    // Apply reset and run simulation
    initial begin
        clk = 0;
        reset = 1;

        #10;
        reset = 0;

        #120;
        $finish;
    end

    // Display simulation results
    initial begin
        $monitor("Time=%0t | Count=%0d | Tick=%b",
                  $time, DUT.count, tick_1s);
    end

    // Generate waveform
    initial begin
        $dumpfile("sim/clock_divider.vcd");
        $dumpvars(0, tb_clock_divider);
    end

endmodule
