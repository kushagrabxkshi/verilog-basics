module siso(
    input clk, rst, sin,
    output sout
);
    reg [3:0] shift;
    always @(posedge clk)
        if (rst) shift <= 4'b0000;
        else     shift <= {shift[2:0], sin};

    assign sout = shift[3];
endmodule