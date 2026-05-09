`timescale 1ns/1ps

module half_adder_tb;

    reg  a, b;
    wire sum, carry;

    // Instantiate DUT
    half_adder DUT (
        .a(a),
        .b(b),
        .sum(sum),
        .carry(carry)
    );

    // VCD dump for GTKWave
    initial begin
        $dumpfile("half_adder.vcd");
        $dumpvars(0, half_adder_tb);
    end

    // Stimulus
    initial begin
        $display("Time | a  b | Sum  Carry");
        $display("-----|------|----------");
        $monitor("%4t | %b  %b |  %b     %b",
                  $time, a, b, sum, carry);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $finish;
    end

endmodule