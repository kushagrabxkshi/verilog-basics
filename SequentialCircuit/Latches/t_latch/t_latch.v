module t_latch(
    input T, EN,
    output reg Q, Qbar
);
    always @(T or EN) begin
        if (EN && T) begin
            Q    = ~Q;
            Qbar = ~Qbar;
        end
        // else: hold
    end
endmodule