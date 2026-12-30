
module alarm_set (
    input wire clk,
    input wire rst,
    input wire inc_hour,
    input wire inc_minute,

    output reg [4:0] alarm_hour,
    output reg [5:0] alarm_minute
);

always @(posedge clk) begin

    if (rst) begin
        alarm_hour   <= 0;
        alarm_minute <= 0;
    end

    else begin

        if (inc_hour) begin
            if (alarm_hour == 23)
                alarm_hour <= 0;
            else
                alarm_hour <= alarm_hour + 1;
        end

        if (inc_minute) begin
            if (alarm_minute == 59)
                alarm_minute <= 0;
            else
                alarm_minute <= alarm_minute + 1;
        end

    end
end

endmodule
