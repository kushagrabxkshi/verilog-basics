`timescale 1ns/1ps

module half_subtractor_tb;

    reg  a, b;
    wire diff, borrow;

    // Instantiate DUT
    half_subtractor DUT (
        .a(a),
        .b(b),
        .diff(diff),
        .borrow(borrow)
    );

    // VCD dump for GTKWave
    initial begin
        $dumpfile("half_subtractor.vcd");
        $dumpvars(0, half_subtractor_tb);
    end

    // Stimulus — all 4 input combinations
    initial begin
        $display("Time | a  b | Diff  Borrow");
        $display("-----|------|-------------");
        $monitor("%4t | %b  %b |  %b      %b",
                  $time, a, b, diff, borrow);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $finish;
    end

endmodule