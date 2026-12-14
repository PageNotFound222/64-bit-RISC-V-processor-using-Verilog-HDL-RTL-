`timescale 1ns/1ps
module tb_program_counter();
reg clk, reset;
reg [63:0] next_pc;
wire [63:0] pc_out;
program_counter uut(
    .clk(clk),
    .reset(reset),
    .next_pc(next_pc),
    .pc_out(pc_out)
);
// Clock generation
initial begin
    clk = 0;
end
always #5 clk = ~clk;
initial begin

    $dumpfile("program_counter.vcd");
    $dumpvars(0, tb_program_counter);

    // Test 1: Reset
    reset = 1;
    next_pc = 64'h0000000000001000;
    #10;

    if (pc_out == 64'b0)
        $display("PASS: Reset");
    else
        $display("FAIL: Reset");

    // Test 2: Load first address
    reset = 0;
    next_pc = 64'h0000000000001000;
    #10;

    if (pc_out == 64'h0000000000001000)
        $display("PASS: First address");
    else
        $display("FAIL: First address");
    // Test 3: Load second address
    next_pc = 64'h0000000000001004;
    #10;
    if (pc_out == 64'h0000000000001004)
        $display("PASS: Second address");
    else
        $display("FAIL: Second address");
    // Test 4: Hold between clock edges
    next_pc = 64'h0000000000002000;
    #2;
    if (pc_out == 64'h0000000000001004)
        $display("PASS: PC holds between clock edges");
    else
        $display("FAIL: PC hold");
    #8;
    if (pc_out == 64'h0000000000002000)
        $display("PASS: PC updates at clock edge");
    else
        $display("FAIL: Clock edge update");
    $display("PROGRAM COUNTER TESTING COMPLETE");
    $finish;
end

endmodule
