module t_ff(
    input clk, rst, t,
    output reg q
);
    always @(posedge clk)
        if (rst) q <= 0;
        else if (t) q <= ~q;
endmodule