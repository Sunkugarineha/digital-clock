// Testbench for 24-Hour Digital Clock

`timescale 1ns/1ps

module digital_clock_tb;

    reg clk;
    reg reset;

    wire [4:0] hours;
    wire [5:0] minutes;
    wire [5:0] seconds;

    // Instantiate Digital Clock
    digital_clock uut (
        .clk(clk),
        .reset(reset),
        .hours(hours),
        .minutes(minutes),
        .seconds(seconds)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Waveform generation
    initial begin
        $dumpfile("digital_clock.vcd");
        $dumpvars(0, digital_clock_tb);
    end

    // Test sequence
    initial begin

        clk = 0;
        reset = 1;

        // Reset clock
        #10;
        reset = 0;

        // Run clock
        #1000;

        // Finish simulation
        $finish;

    end

    // Display time
    initial begin
        $monitor(
            "Time = %0t | Reset = %b | Clock = %02d:%02d:%02d",
            $time,
            reset,
            hours,
            minutes,
            seconds
        );
    end

endmodule