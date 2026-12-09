module ImmGen();
input [0:31]instructions;
input [3:0]selection_lines;
output reg [63:0]imm_out;
always @(*)
    begin
            case(selection_lines)
            3'b000: imm_out = {{52{instructions[31]}}, instructions[31:20]};
            3'b001; imm_out = {{52{instructions[31]}}, instructions[31:25], instructions[11:7]};
            3'b010; imm_out = {{51{instructions[31]}},
                instructions[31],
               instructions[7],
               instructions[30:25],
               instructions[11:8],
               1'b0};
            3'b011: imm_out = {{32{instructions[31]}},
               instructions[31:12],
               12'b0};
            3'b100: imm_out = {{43{instructions[31]}},
               instructions[31],
               instructions[19:12],
               instructions[20],
               instructions[30:21],
               1'b0};
            3'b101: imm_out = 1'b0;
            3'b110: imm_out = 1'b0;
            3'b111: imm_out = 1'b0;
            defualt:
                    imm_out = 64'bx;
            endcase
    end
endmodule
