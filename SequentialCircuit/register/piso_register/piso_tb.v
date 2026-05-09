module piso_tb;
    reg clk, rst, load;
    reg [3:0] pin;
    wire sout;

    piso uut(.clk(clk),.rst(rst),.load(load),.pin(pin),.sout(sout));

    initial begin $dumpfile("dump.vcd"); $dumpvars(0,piso_tb); end
    initial begin clk=0; forever #5 clk=~clk; end

    initial begin
        rst=1; load=0; pin=4'b0000; #10;
        rst=0; load=1; pin=4'b1011; #10;
        load=0; #40;
        $finish;
    end
endmodule