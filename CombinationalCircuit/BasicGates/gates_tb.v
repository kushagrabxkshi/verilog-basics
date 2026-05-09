`timescale 1ns/1ps

module gates_tb;

    // Inputs as regs (driven by testbench)
    reg a, b;

    // Outputs as wires (driven by DUT)
    wire and_out, or_out, not_out;
    wire nand_out, nor_out, xor_out, xnor_out;

    // Instantiate the Device Under Test (DUT)
    gates DUT (
        .a(a),
        .b(b),
        .and_out(and_out),
        .or_out(or_out),
        .not_out(not_out),
        .nand_out(nand_out),
        .nor_out(nor_out),
        .xor_out(xor_out),
        .xnor_out(xnor_out)
    );

    // VCD dump for GTKWave
    initial begin
        $dumpfile("gates.vcd");
        $dumpvars(0, gates_tb);
    end

    // Stimulus: apply all 4 input combinations
    initial begin
        $display("Time | a b | AND OR NOT NAND NOR XOR XNOR");
        $display("-----|-----|------------------------------");
        $monitor("%4t | %b %b |  %b   %b   %b    %b    %b   %b    %b",
                  $time, a, b,
                  and_out, or_out, not_out,
                  nand_out, nor_out, xor_out, xnor_out);

        // Test all combinations of a, b
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $finish;
    end

endmodule