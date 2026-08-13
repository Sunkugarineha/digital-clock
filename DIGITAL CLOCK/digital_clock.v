// 24-Hour Digital Clock
// Verilog HDL

module digital_clock (
    input  wire       clk,
    input  wire       reset,
    output reg [4:0]  hours,
    output reg [5:0]  minutes,
    output reg [5:0]  seconds
);

    always @(posedge clk) begin
        if (reset) begin
            hours   <= 5'd0;
            minutes <= 6'd0;
            seconds <= 6'd0;
        end
        else begin
            // Seconds
            if (seconds == 6'd59) begin
                seconds <= 6'd0;

                // Minutes
                if (minutes == 6'd59) begin
                    minutes <= 6'd0;

                    // Hours
                    if (hours == 5'd23)
                        hours <= 5'd0;
                    else
                        hours <= hours + 1'b1;
                end
                else begin
                    minutes <= minutes + 1'b1;
                end
            end
            else begin
                seconds <= seconds + 1'b1;
            end
        end
    end

endmodule