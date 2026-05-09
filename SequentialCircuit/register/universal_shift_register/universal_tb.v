module universal_tb;
    reg clk, rst, sin_r, sin_l;
    reg [1:0] mode;
    reg [3:0] pin;
    wire [3:0] q;

    universal uut(.clk(clk),.rst(rst),.mode(mode),.sin_r(sin_r),.sin_l(sin_l),.pin(pin),.q(q));

    initial begin $dumpfile("dump.vcd"); $dumpvars(0,universal_tb); end
    initial begin clk=0; forever #5 clk=~clk; end

    initial begin
        rst=1; mode=2'b00; pin=4'b0000; sin_r=0; sin_l=0; #10;
        rst=0;
        mode=2'b11; pin=4'b1011; #10;   // parallel load
        mode=2'b01; sin_r=1; #30;        // shift right
        mode=2'b10; sin_l=1; #30;        // shift left
        mode=2'b00; #10;                  // hold
        $finish;
    end
endmodule