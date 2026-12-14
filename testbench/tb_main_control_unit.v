
`timescale 1ns/1ps

module tb_main_control_unit();

reg [6:0] opcode;

wire [1:0] ALUop;
wire RegWrite, ALUSrc, MemRead, MemWrite;
wire MemToReg, Branch, Jump;

main_control_unit uut (
    .opcode(opcode),
    .ALUop(ALUop),
    .RegWrite(RegWrite),
    .ALUSrc(ALUSrc),
    .MemRead(MemRead),
    .MemWrite(MemWrite),
    .MemToReg(MemToReg),
    .Branch(Branch),
    .Jump(Jump)
);

task check_output;
    input [1:0] exp_ALUop;
    input exp_RegWrite;
    input exp_ALUSrc;
    input exp_MemRead;
    input exp_MemWrite;
    input exp_MemToReg;
    input exp_Branch;
    input exp_Jump;

    begin
        #10;

        if ({ALUop, RegWrite, ALUSrc, MemRead,
             MemWrite, MemToReg, Branch, Jump} ==
            {exp_ALUop, exp_RegWrite, exp_ALUSrc, exp_MemRead,
             exp_MemWrite, exp_MemToReg, exp_Branch, exp_Jump})
            $display("PASS: opcode = %b", opcode);
        else begin
            $display("FAIL: opcode = %b", opcode);
            $display("Expected: %b %b %b %b %b %b %b %b",
                exp_ALUop, exp_RegWrite, exp_ALUSrc,
                exp_MemRead, exp_MemWrite, exp_MemToReg,
                exp_Branch, exp_Jump);
            $display("Actual:   %b %b %b %b %b %b %b %b",
                ALUop, RegWrite, ALUSrc, MemRead,
                MemWrite, MemToReg, Branch, Jump);
        end
    end
endtask

initial begin

    $dumpfile("main_control_unit.vcd");
    $dumpvars(0, tb_main_control_unit);

    // R-type
    opcode = 7'b0110011;
    check_output(2'b10, 1, 0, 0, 0, 0, 0, 0);

    // I-type arithmetic
    opcode = 7'b0010011;
    check_output(2'b11, 1, 1, 0, 0, 0, 0, 0);

    // Load
    opcode = 7'b0000011;
    check_output(2'b00, 1, 1, 1, 0, 1, 0, 0);

    // Store
    opcode = 7'b0100011;
    check_output(2'b00, 0, 1, 0, 1, 0, 0, 0);

    // Branch
    opcode = 7'b1100011;
    check_output(2'b01, 0, 0, 0, 0, 0, 1, 0);

    // LUI
    opcode = 7'b0110111;
    check_output(2'b00, 1, 1, 0, 0, 0, 0, 0);

    // AUIPC
    opcode = 7'b0010111;
    check_output(2'b00, 1, 1, 0, 0, 0, 0, 0);

    // JAL
    opcode = 7'b1101111;
    check_output(2'b00, 1, 0, 0, 0, 0, 0, 1);

    // JALR
    opcode = 7'b1100111;
    check_output(2'b00, 1, 1, 0, 0, 0, 0, 1);

    // Invalid opcode
    opcode = 7'b1111111;
    check_output(2'b00, 0, 0, 0, 0, 0, 0, 0);

    $display("--------------------------------");
    $display("MAIN CONTROL UNIT TESTING DONE");
    $display("--------------------------------");

    $finish;

end

endmodule
