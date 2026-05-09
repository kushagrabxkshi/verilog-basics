module d_ff_tb;
    reg clk, rst, d;
    wire q;
    d_ff uut(.clk(clk),.rst(rst),.d(d),.q(q));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, d_ff_tb);
        clk = 0; forever #5 clk = ~clk;
    end

    initial begin
        rst=1; d=0; #10;
        rst=0; d=1; #10;
        d=0; #10;
        d=1; #10;
        d=0; #10;
        $finish;
    end
endmodule