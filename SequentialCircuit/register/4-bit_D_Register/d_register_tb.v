module d_register_tb;
    reg clk, rst, load;
    reg [3:0] d;
    wire [3:0] q;

    d_register uut(.clk(clk),.rst(rst),.load(load),.d(d),.q(q));

    initial begin $dumpfile("dump.vcd"); $dumpvars(0,d_register_tb); end

    initial begin clk=0; forever #5 clk=~clk; end

    initial begin
        rst=1; load=0; d=4'b0000; #10;
        rst=0; load=1; d=4'b1010; #10;
        d=4'b1111; #10;
        load=0; d=4'b0001; #10;
        rst=1; #10;
        $finish;
    end
endmodule