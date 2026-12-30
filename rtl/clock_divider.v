
module clock_divider #(
    parameter CLK_FREQ = 50000000
)
(
    input wire clk,
    input wire reset,
    output reg tick_1s
);

    reg [31:0] count;

    always @(posedge clk)
    begin
        if (reset)
        begin
            count   <= 0;
            tick_1s <= 0;
        end
        else
        begin
            if (count == CLK_FREQ - 1)
            begin
                count   <= 0;
                tick_1s <= 1;
            end
            else
            begin
                count   <= count + 1;
                tick_1s <= 0;
            end
        end
    end

endmodule
