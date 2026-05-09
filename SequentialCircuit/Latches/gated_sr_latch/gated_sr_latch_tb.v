module gated_sr_latch_tb;
    reg S, R, EN;
    wire Q, Qbar;
    gated_sr_latch uut(.S(S), .R(R), .EN(EN), .Q(Q), .Qbar(Qbar));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, gated_sr_latch_tb);
        EN=0; S=1; R=0; #10;  // EN off, should NOT set
        EN=1; S=1; R=0; #10;  // EN on, Set
        EN=1; S=0; R=0; #10;  // Hold
        EN=1; S=0; R=1; #10;  // Reset
        EN=0; S=1; R=0; #10;  // EN off, should hold
        $finish;
    end
endmodule