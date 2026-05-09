`timescale 1ns/1ps

module encoder4to2_tb;

    reg  i0, i1, i2, i3;
    wire y0, y1;

    // Instantiate DUT
    encoder4to2 DUT (
        .i0(i0), .i1(i1), .i2(i2), .i3(i3),
        .y0(y0), .y1(y1)
    );

    // VCD dump for GTKWave
    initial begin
        $dumpfile("encoder4to2.vcd");
        $dumpvars(0, encoder4to2_tb);
    end

    // Stimulus — activate one input at a time
    initial begin
        $display("Time | i0 i1 i2 i3 | Y1 Y0 (Binary)");
        $display("-----|-------------|---------------");
        $monitor("%4t |  %b  %b  %b  %b |  %b  %b",
                  $time, i0, i1, i2, i3, y1, y0);

        i0 = 1; i1 = 0; i2 = 0; i3 = 0; #10;  // Output = 00
        i0 = 0; i1 = 1; i2 = 0; i3 = 0; #10;  // Output = 01
        i0 = 0; i1 = 0; i2 = 1; i3 = 0; #10;  // Output = 10
        i0 = 0; i1 = 0; i2 = 0; i3 = 1; #10;  // Output = 11

        $finish;
    end

endmodule