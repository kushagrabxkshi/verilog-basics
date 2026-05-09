`timescale 1ns/1ps

module full_adder_tb;

    reg  a, b, cin;
    wire sum, cout;

    // Instantiate DUT
    full_adder DUT (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    // VCD dump for GTKWave
    initial begin
        $dumpfile("full_adder.vcd");
        $dumpvars(0, full_adder_tb);
    end

    // Stimulus — all 8 combinations of a, b, cin
    initial begin
        $display("Time | a  b  cin | Sum  Cout");
        $display("-----|-----------|----------");
        $monitor("%4t | %b  %b   %b  |  %b     %b",
                  $time, a, b, cin, sum, cout);

        a = 0; b = 0; cin = 0; #10;
        a = 0; b = 0; cin = 1; #10;
        a = 0; b = 1; cin = 0; #10;
        a = 0; b = 1; cin = 1; #10;
        a = 1; b = 0; cin = 0; #10;
        a = 1; b = 0; cin = 1; #10;
        a = 1; b = 1; cin = 0; #10;
        a = 1; b = 1; cin = 1; #10;

        $finish;
    end

endmodule