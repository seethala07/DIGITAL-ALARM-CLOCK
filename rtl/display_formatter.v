
`timescale 1ns/1ps

module display_formatter (
    input wire [4:0] hours,
    input wire [5:0] minutes,

    output reg [3:0] digit1,
    output reg [3:0] digit2,
    output reg [3:0] digit3,
    output reg [3:0] digit4
);

always @(*) begin
    digit1 = hours / 10;
    digit2 = hours % 10;

    digit3 = minutes / 10;
    digit4 = minutes % 10;
end

endmodule
