module counter_tb;

reg clk, rst, en, up_down;
wire [3:0] count;

// Instantiate counter module
counter uut (
    .clk(clk),
    .rst(rst),
    .en(en),
    .up_down(up_down),
    .count(count)
);

// Clock generation
initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, counter_tb);
    clk = 0;
    forever #5 clk = ~clk;
end

// Test sequence
initial begin

    rst = 1;
    en = 0;
    up_down = 1;
    #10;

    rst = 0;
    en = 1;
    up_down = 1;
    #50;

    en = 0;
    #20;

    en = 1;
    up_down = 0;
    #50;

    rst = 1;
    #10;

    rst = 0;

    $finish;

end

endmodule