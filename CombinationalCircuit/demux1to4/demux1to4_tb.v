`timescale 1ns/1ps

module demux1to4_tb;

    reg  d, s0, s1;
    wire y0, y1, y2, y3;

    // Instantiate DUT
    demux1to4 DUT (
        .d(d),
        .s0(s0), .s1(s1),
        .y0(y0), .y1(y1), .y2(y2), .y3(y3)
    );

    // VCD dump for GTKWave
    initial begin
        $dumpfile("demux1to4.vcd");
        $dumpvars(0, demux1to4_tb);
    end

    // Stimulus
    initial begin
        $display("Time | d  s1 s0 | y0 y1 y2 y3");
        $display("-----|---------|-------------");
        $monitor("%4t | %b   %b  %b | %b  %b  %b  %b",
                  $time, d, s1, s0, y0, y1, y2, y3);

        // Test with d = 0 (all outputs should be 0 regardless)
        d = 0; s1 = 0; s0 = 0; #10;
        d = 0; s1 = 0; s0 = 1; #10;
        d = 0; s1 = 1; s0 = 0; #10;
        d = 0; s1 = 1; s0 = 1; #10;

        // Test with d = 1 (selected output follows d)
        d = 1; s1 = 0; s0 = 0; #10;  // Y0 = 1
        d = 1; s1 = 0; s0 = 1; #10;  // Y1 = 1
        d = 1; s1 = 1; s0 = 0; #10;  // Y2 = 1
        d = 1; s1 = 1; s0 = 1; #10;  // Y3 = 1

        $finish;
    end

endmodule