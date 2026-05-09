module jk_latch_tb;
    reg J, K, EN;
    wire Q, Qbar;
    jk_latch uut(.J(J), .K(K), .EN(EN), .Q(Q), .Qbar(Qbar));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, jk_latch_tb);
        EN=1; J=0; K=0; #10;  // Hold
        EN=1; J=1; K=0; #10;  // Set
        EN=1; J=0; K=1; #10;  // Reset
        EN=1; J=1; K=1; #10;  // Toggle
        EN=1; J=1; K=1; #10;  // Toggle again
        EN=0; J=1; K=0; #10;  // EN off, hold
        $finish;
    end
endmodule