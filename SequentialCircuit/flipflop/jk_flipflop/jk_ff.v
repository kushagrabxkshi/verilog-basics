module jk_ff(
    input clk, rst, j, k,
    output reg q
);
    always @(posedge clk)
        if (rst) q <= 0;
        else case({j,k})
            2'b01: q <= 0;
            2'b10: q <= 1;
            2'b11: q <= ~q; // toggle
            default: q <= q;
        endcase
endmodule