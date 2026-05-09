module ring_counter_tb;
    reg clk, rst;
    wire [3:0] count;
    ring_counter uut(.clk(clk), .rst(rst), .count(count));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, ring_counter_tb);
        clk = 0; forever #5 clk = ~clk;
    end
    initial begin
        rst = 1; #10;
        rst = 0; #100;
        $finish;
    end
endmodule