module d_register(
    input clk, rst, load,
    input [3:0] d,
    output reg [3:0] q
);
    always @(posedge clk)
        if (rst)       q <= 4'b0000;
        else if (load) q <= d;
endmodule