`timescale 1ns / 1ps

module tb_sequential_counter;

    reg        clk;
    reg        r01, r02;
    reg        r91, r92;
    wire [3:0] bcd_out;
    wire [9:0] led_n;

    // Instantiate the Device Under Test (DUT)
    sequential_counter_top dut (
        .clk     (clk),
        .r01     (r01),
        .r02     (r02),
        .r91     (r91),
        .r92     (r92),
        .bcd_out (bcd_out),
        .led_n   (led_n)
    );

    // Generate clock: 10ns period (100 MHz for fast simulation)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Display output changes in console
    initial begin
        $monitor("Time=%0t ns | RST=%b SET9=%b | BCD=%b (%0d) | LED_n=%b",
                 $time, (r01 & r02), (r91 & r92), bcd_out, bcd_out, led_n);
    end

    // Stimulus
    initial begin
        $dumpfile("counter_wave.vcd");
        $dumpvars(0, tb_sequential_counter);

        // 1. Reset counter to 0
        r01 = 1; r02 = 1; r91 = 0; r92 = 0;
        #12;

        // 2. Release reset and count 0 -> 9 -> 0 -> 2
        r01 = 0; r02 = 0;
        #120;

        // 3. Test Set-to-9 (R91 & R92 active)
        r91 = 1; r92 = 1;
        #15;
        r91 = 0; r92 = 0;

        // 4. Count 2 more clock cycles (9 -> 0 -> 1)
        #25;

        $finish;
    end

endmodule
