module sipo_tb;
    reg clk, rst, sin;
    wire [3:0] pout;

    sipo uut(.clk(clk),.rst(rst),.sin(sin),.pout(pout));

    initial begin $dumpfile("dump.vcd"); $dumpvars(0,sipo_tb); end
    initial begin clk=0; forever #5 clk=~clk; end

    initial begin
        rst=1; sin=0; #10;
        rst=0;
        sin=1; #10;
        sin=0; #10;
        sin=1; #10;
        sin=1; #10;
        $finish;
    end
endmodule