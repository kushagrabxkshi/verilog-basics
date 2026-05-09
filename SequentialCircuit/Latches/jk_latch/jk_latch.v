module jk_latch(
    input J, K, EN,
    output reg Q, Qbar
);
    always @(J or K or EN) begin
        if (EN) begin
            case ({J, K})
                2'b00: ;              // Hold
                2'b01: begin Q=0; Qbar=1; end  // Reset
                2'b10: begin Q=1; Qbar=0; end  // Set
                2'b11: begin Q=~Q; Qbar=~Qbar; end  // Toggle
            endcase
        end
    end
endmodule