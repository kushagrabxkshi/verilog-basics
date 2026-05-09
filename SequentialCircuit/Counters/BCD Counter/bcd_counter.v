module bcd_counter(
    input clk, rst,
    output reg [3:0] count
);
    always @(posedge clk)
        if (rst || count == 4'd9) count <= 0;
        else count <= count + 1;
endmodule