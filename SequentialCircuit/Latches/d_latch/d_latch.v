module d_latch(
    input D, EN,
    output reg Q, Qbar
);
    always @(D or EN) begin
        if (EN) begin
            Q    = D;
            Qbar = ~D;
        end
        // else: hold
    end
endmodule