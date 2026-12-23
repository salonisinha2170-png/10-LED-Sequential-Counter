// 74LS90 Decade Counter (BCD Mode: QA connected to CLK_B externally or internally)
module ic_74ls90 (
    input  wire clk,      // Clock input (negative-edge triggered)
    input  wire r01, r02, // Reset to 0 (active-high AND: reset when both are 1)
    input  wire r91, r92, // Set to 9 (active-high AND: set when both are 1)
    output reg  [3:0] q   // 4-bit BCD output: q[3]=QD (MSB), q[0]=QA (LSB)
);

    wire reset_0 = r01 & r02;
    wire set_9   = r91 & r92;

    always @(negedge clk or posedge reset_0 or posedge set_9) begin
        if (set_9) begin
            q <= 4'b1001; // Set to 9 (priority over reset in 74LS90)
        end else if (reset_0) begin
            q <= 4'b0000; // Reset to 0
        end else if (q == 4'b1001) begin
            q <= 4'b0000; // Wrap around from 9 to 0
        end else begin
            q <= q + 4'b0001;
        end
    end

endmodule
