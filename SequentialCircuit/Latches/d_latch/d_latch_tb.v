module d_latch_tb;
    reg D, EN;
    wire Q, Qbar;
    d_latch uut(.D(D), .EN(EN), .Q(Q), .Qbar(Qbar));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, d_latch_tb);
        EN=1; D=0; #10;
        EN=1; D=1; #10;
        EN=0; D=0; #10;  // EN off — Q should hold 1
        EN=1; D=0; #10;
        $finish;
    end
endmodule