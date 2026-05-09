module pipo_tb;
    reg clk, rst, load;
    reg [3:0] pin;
    wire [3:0] pout;

    pipo uut(.clk(clk),.rst(rst),.load(load),.pin(pin),.pout(pout));

    initial begin $dumpfile("dump.vcd"); $dumpvars(0,pipo_tb); end
    initial begin clk=0; forever #5 clk=~clk; end

    initial begin
        rst=1; load=0; pin=4'b0000; #10;
        rst=0; load=1; pin=4'b1010; #10;
        pin=4'b0101; #10;
        load=0; pin=4'b1111; #10;
        rst=1; #10;
        $finish;
    end
endmodule