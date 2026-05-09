module t_latch_tb;
    reg T, EN;
    wire Q, Qbar;
    t_latch uut(.T(T), .EN(EN), .Q(Q), .Qbar(Qbar));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, t_latch_tb);
        EN=1; T=0; #10;  // Hold
        EN=1; T=1; #10;  // Toggle
        EN=1; T=1; #10;  // Toggle again
        EN=0; T=1; #10;  // EN off, should hold
        EN=1; T=1; #10;  // Toggle
        $finish;
    end
endmodule