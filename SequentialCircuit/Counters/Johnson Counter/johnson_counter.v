module johnson_counter(
    input clk, rst,
    output reg [3:0] count
);
    always @(posedge clk)
        if (rst) count <= 4'b0000;
        else count <= {count[2:0], ~count[3]};
endmodule