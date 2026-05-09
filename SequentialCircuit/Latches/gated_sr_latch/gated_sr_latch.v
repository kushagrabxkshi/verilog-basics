module gated_sr_latch(
    input S, R, EN,
    output reg Q, Qbar
);
    always @(S or R or EN) begin
        if (EN) begin
            if (S && R) begin
                Q = 1'bx; Qbar = 1'bx;
            end else if (S) begin
                Q = 1; Qbar = 0;
            end else if (R) begin
                Q = 0; Qbar = 1;
            end
        end
        // else: hold — EN=0, ignore inputs
    end
endmodule