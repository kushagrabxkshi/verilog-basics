module ripple_counter(
    input clk, rst,
    output reg [3:0] count
);
    always @(negedge clk or posedge rst)
        if (rst) count <= 0;
        else count <= count + 1;
endmodule