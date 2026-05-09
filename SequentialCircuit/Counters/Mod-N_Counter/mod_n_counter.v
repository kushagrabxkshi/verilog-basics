module mod_n_counter #(parameter N = 6)(
    input clk, rst,
    output reg [3:0] count
);
    always @(posedge clk)
        if (rst || count == N-1) count <= 0;
        else count <= count + 1;
endmodule