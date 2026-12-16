
`timescale 1ns/1ps

module tb_instruction_memory();

reg [63:0] pc;
wire [31:0] instructions;

instruction_memory uut (
    .pc(pc),
    .instructions(instructions)
);

initial begin

    $dumpfile("instruction_memory.vcd");
    $dumpvars(0, tb_instruction_memory);

    // Test 1: First instruction
    pc = 64'h0000000000000000;
    #10;
    if (instructions === 32'h007302B3)
        $display("PASS: Instruction 0");
    else
        $display("FAIL: Instruction 0 - Got %h", instructions);

    // Test 2: Second instruction
    pc = 64'h0000000000000004;
    #10;
    if (instructions === 32'h40A48433)
        $display("PASS: Instruction 1");
    else
        $display("FAIL: Instruction 1 - Got %h", instructions);

    // Test 3: Third instruction
    pc = 64'h0000000000000008;
    #10;
    if (instructions === 32'h00D67633)
        $display("PASS: Instruction 2");
    else
        $display("FAIL: Instruction 2 - Got %h", instructions);

    // Test 4: Fourth instruction
    pc = 64'h000000000000000C;
    #10;
    if (instructions === 32'h00A78713)
        $display("PASS: Instruction 3");
    else
        $display("FAIL: Instruction 3 - Got %h", instructions);

    $display("--------------------------------");
    $display("INSTRUCTION MEMORY TESTING DONE");
    $display("--------------------------------");

    $finish;

end

endmodule
