// 74LS42 4-to-10 BCD-to-Decimal Decoder (Active-Low Outputs)
module ic_74ls42 (
    input  wire [3:0] bcd, // BCD input: bcd[3]=D (MSB), bcd[0]=A (LSB)
    output reg  [9:0] out  // Active-low decimal outputs (out[0] to out[9])
);

    always @(*) begin
        out = 10'b11111_11111; // Default: all outputs HIGH (LEDs OFF)
        case (bcd)
            4'd0: out[0] = 1'b0;
            4'd1: out[1] = 1'b0;
            4'd2: out[2] = 1'b0;
            4'd3: out[3] = 1'b0;
            4'd4: out[4] = 1'b0;
            4'd5: out[5] = 1'b0;
            4'd6: out[6] = 1'b0;
            4'd7: out[7] = 1'b0;
            4'd8: out[8] = 1'b0;
            4'd9: out[9] = 1'b0;
            default: out = 10'b11111_11111;
        endcase
    end

endmodule
