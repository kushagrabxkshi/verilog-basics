module mod_n_counter_tb;
    reg clk, rst;
    wire [3:0] count;
    mod_n_counter #(.N(6)) uut(.clk(clk), .rst(rst), .count(count));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, mod_n_counter_tb);
        clk = 0; forever #5 clk = ~clk;
    end
    initial begin
        rst = 1; #10;
        rst = 0; #120;
        $finish;
    end
endmodule