module down_counter(
    input clk, rst,
    output reg [3:0] count
);
    always @(posedge clk)
        if (rst) count <= 4'b1111;
        else count <= count - 1;
endmodule