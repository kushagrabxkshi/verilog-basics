module jk_ff_tb;
    reg clk, rst, j, k;
    wire q;
    jk_ff uut(.clk(clk),.rst(rst),.j(j),.k(k),.q(q));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, jk_ff_tb);
        clk = 0; forever #5 clk = ~clk;
    end

    initial begin
        rst=1; j=0; k=0; #10;
        rst=0;
        j=1; k=0; #10;
        j=0; k=1; #10;
        j=1; k=1; #10; // toggle
        j=1; k=1; #10; // toggle again
        j=0; k=0; #10;
        $finish;
    end
endmodule