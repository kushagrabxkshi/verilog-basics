`timescale 1ns/1ps

module decoder2to4_tb;

    reg  a, b, en;
    wire y0, y1, y2, y3;

    // Instantiate DUT
    decoder2to4 DUT (
        .a(a), .b(b),
        .en(en),
        .y0(y0), .y1(y1), .y2(y2), .y3(y3)
    );

    // VCD dump for GTKWave
    initial begin
        $dumpfile("decoder2to4.vcd");
        $dumpvars(0, decoder2to4_tb);
    end

    // Stimulus
    initial begin
        $display("Time | en  a  b | y0 y1 y2 y3");
        $display("-----|---------|-------------");
        $monitor("%4t |  %b  %b  %b |  %b  %b  %b  %b",
                  $time, en, a, b, y0, y1, y2, y3);

        // Test with enable = 0 (all outputs should be 0)
        en = 0; a = 0; b = 0; #10;
        en = 0; a = 1; b = 1; #10;

        // Test with enable = 1 (normal decoding)
        en = 1; a = 0; b = 0; #10;  // Y0 = 1
        en = 1; a = 0; b = 1; #10;  // Y1 = 1
        en = 1; a = 1; b = 0; #10;  // Y2 = 1
        en = 1; a = 1; b = 1; #10;  // Y3 = 1

        $finish;
    end

endmodule