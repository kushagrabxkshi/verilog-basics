module t_ff_tb;
    reg clk, rst, t;
    wire q;
    t_ff uut(.clk(clk),.rst(rst),.t(t),.q(q));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, t_ff_tb);
        clk = 0; forever #5 clk = ~clk;
    end

    initial begin
        rst=1; t=0; #10;
        rst=0;
        t=1; #10;
        t=1; #10;
        t=1; #10;
        t=0; #10;
        t=1; #10;
        $finish;
    end
endmodule