// Top-level: 10-LED Sequential Decade Counter (74LS90 -> 74LS42)
module sequential_counter_top (
    input  wire       clk,
    input  wire       r01, r02,
    input  wire       r91, r92,
    output wire [3:0] bcd_out,
    output wire [9:0] led_n // Active-low LED outputs
);

    ic_74ls90 u_counter (
        .clk (clk),
        .r01 (r01),
        .r02 (r02),
        .r91 (r91),
        .r92 (r92),
        .q   (bcd_out)
    );

    ic_74ls42 u_decoder (
        .bcd (bcd_out),
        .out (led_n)
    );

endmodule
