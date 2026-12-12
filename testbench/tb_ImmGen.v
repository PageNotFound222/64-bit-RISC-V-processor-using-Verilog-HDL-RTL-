`timescale 1ns/1ps
module tb_ImmGen;
    reg [31:0] instructions;
    reg [2:0] selection_lines;
    wire [63:0] imm_out;
    // Device Under Test
    ImmGen dut (
        .instructions(instructions),
        .selection_lines(selection_lines),
        .imm_out(imm_out)
    );
    // Check output against expected value
    task check_result;
        input [63:0] expected;
        begin
            #1;
            if (imm_out !== expected)
                $fatal(1, "FAIL: Selection=%b Expected=%h Got=%h",
                       selection_lines, expected, imm_out);
            else
                $display("PASS: Selection=%b Immediate=%h",
                         selection_lines, imm_out);
        end
    endtask
    initial begin

        $dumpfile("imm_gen.vcd");
        $dumpvars(0, tb_ImmGen);

        instructions = 32'b0;
        selection_lines = 3'b000;

        // -------------------------
        // I-TYPE
        // -------------------------

        instructions = 32'b0;
        instructions[31:20] = 12'h005;
        selection_lines = 3'b000;
        check_result(64'h0000000000000005);

        // I-type negative immediate (-5)
        instructions = 32'b0;
        instructions[31:20] = 12'hFFB;
        selection_lines = 3'b000;
        check_result(64'hFFFFFFFFFFFFFFFB);


        // -------------------------
        // S-TYPE
        // -------------------------

        instructions = 32'b0;
        instructions[31:25] = 7'h00;
        instructions[11:7] = 5'h0A;
        selection_lines = 3'b001;
        check_result(64'd10);

        // S-type negative immediate (-8)
        instructions = 32'b0;
        instructions[31:25] = 7'h7F;
        instructions[11:7] = 5'h18;
        selection_lines = 3'b001;
        check_result(64'hFFFFFFFFFFFFFFF8);


        // -------------------------
        // B-TYPE
        // -------------------------

        // Branch offset +12
        instructions = 32'b0;
        instructions[11:8] = 4'd6;
        selection_lines = 3'b010;
        check_result(64'd12);

        // Branch offset -4
        instructions = 32'b0;
        instructions[31] = 1'b1;
        instructions[7] = 1'b1;
        instructions[30:25] = 6'b111111;
        instructions[11:8] = 4'b1110;
        selection_lines = 3'b010;
        check_result(64'hFFFFFFFFFFFFFFFC);


        // -------------------------
        // U-TYPE
        // -------------------------

        // Positive upper immediate
        instructions = 32'b0;
        instructions[31:12] = 20'h12345;
        selection_lines = 3'b011;
        check_result(64'h0000000012345000);

        // Negative upper immediate
        instructions = 32'b0;
        instructions[31:12] = 20'h80000;
        selection_lines = 3'b011;
        check_result(64'hFFFFFFFF80000000);


        // -------------------------
        // J-TYPE
        // -------------------------

        // Jump offset +100
        instructions = 32'b0;
        instructions[30:21] = 10'd50;
        selection_lines = 3'b100;
        check_result(64'd100);

        // Jump offset -4
        instructions = 32'b0;
        instructions[31] = 1'b1;
        instructions[19:12] = 8'hFF;
        instructions[20] = 1'b1;
        instructions[30:21] = 10'h3FE;
        selection_lines = 3'b100;
        check_result(64'hFFFFFFFFFFFFFFFC);


        $display("--------------------------------");
        $display("ALL IMMGEN TESTS PASSED");
        $display("--------------------------------");
        $finish;
    end
endmodule

