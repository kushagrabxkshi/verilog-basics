module siso_tb;
    reg clk, rst, sin;
    wire sout;

    siso uut(.clk(clk),.rst(rst),.sin(sin),.sout(sout));

    initial begin $dumpfile("dump.vcd"); $dumpvars(0,siso_tb); end
    initial begin clk=0; forever #5 clk=~clk; end

    initial begin
        rst=1; sin=0; #10;
        rst=0;
        sin=1; #10;
        sin=0; #10;
        sin=1; #10;
        sin=1; #10;
        sin=0; #10;
        $finish;
    end
endmodule