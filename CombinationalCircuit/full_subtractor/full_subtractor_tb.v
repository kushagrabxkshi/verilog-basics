`timescale 1ns/1ps

module full_subtractor_tb;

    reg  a, b, bin;
    wire diff, bout;

    // Instantiate DUT
    full_subtractor DUT (
        .a(a),
        .b(b),
        .bin(bin),
        .diff(diff),
        .bout(bout)
    );

    // VCD dump for GTKWave
    initial begin
        $dumpfile("full_subtractor.vcd");
        $dumpvars(0, full_subtractor_tb);
    end

    // Stimulus — all 8 combinations of a, b, bin
    initial begin
        $display("Time | a  b  bin | Diff  Bout");
        $display("-----|-----------|----------");
        $monitor("%4t | %b  %b   %b  |  %b      %b",
                  $time, a, b, bin, diff, bout);

        a = 0; b = 0; bin = 0; #10;
        a = 0; b = 0; bin = 1; #10;
        a = 0; b = 1; bin = 0; #10;
        a = 0; b = 1; bin = 1; #10;
        a = 1; b = 0; bin = 0; #10;
        a = 1; b = 0; bin = 1; #10;
        a = 1; b = 1; bin = 0; #10;
        a = 1; b = 1; bin = 1; #10;

        $finish;
    end

endmodule