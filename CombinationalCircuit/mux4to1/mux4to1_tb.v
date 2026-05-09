`timescale 1ns/1ps

module mux4to1_tb;

    reg i0, i1, i2, i3;
    reg s0, s1;
    wire y;

    // Instantiate DUT
    mux4to1 DUT (
        .i0(i0), .i1(i1), .i2(i2), .i3(i3),
        .s0(s0), .s1(s1),
        .y(y)
    );

    // VCD dump for GTKWave
    initial begin
        $dumpfile("mux4to1.vcd");
        $dumpvars(0, mux4to1_tb);
    end

    // Stimulus
    initial begin
        // Fix data inputs: I0=0, I1=1, I2=0, I3=1
        i0 = 0; i1 = 1; i2 = 0; i3 = 1;

        $display("Time | s1 s0 | i0 i1 i2 i3 | Y (selected input)");
        $display("-----|-------|-------------|-------------------");
        $monitor("%4t |  %b  %b | %b  %b  %b  %b  | %b",
                  $time, s1, s0, i0, i1, i2, i3, y);

        // Select each input one by one
        s1 = 0; s0 = 0; #10;  // Y = I0 = 0
        s1 = 0; s0 = 1; #10;  // Y = I1 = 1
        s1 = 1; s0 = 0; #10;  // Y = I2 = 0
        s1 = 1; s0 = 1; #10;  // Y = I3 = 1

        // Change data inputs and re-test
        i0 = 1; i1 = 0; i2 = 1; i3 = 0;
        s1 = 0; s0 = 0; #10;  // Y = I0 = 1
        s1 = 0; s0 = 1; #10;  // Y = I1 = 0
        s1 = 1; s0 = 0; #10;  // Y = I2 = 1
        s1 = 1; s0 = 1; #10;  // Y = I3 = 0

        $finish;
    end

endmodule