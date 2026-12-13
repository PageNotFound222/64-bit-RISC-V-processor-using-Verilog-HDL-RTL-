module alu_control_unit (
    input [1:0] aluop,
    input [2:0] func3,
    input [6:0] func7,
    output reg [3:0] alu_cont
);
    always @(*) begin

        // Default output
        alu_cont = 4'bxxxx;
        case (aluop)
            // Load and Store: ADD
            2'b00: begin
                alu_cont = 4'b0000;
            end
            // Branch: SUB
            2'b01: begin
                alu_cont = 4'b0001;
            end
            // R-type instruction decoding
            2'b10: begin

                case (func3)

                    // ADD / SUB
                    3'b000: begin
                        if (func7 == 7'b0000000)
                            alu_cont = 4'b0000;
                        else if (func7 == 7'b0100000)
                            alu_cont = 4'b0001;
                    end

                    // SLL
                    3'b001: begin
                        if (func7 == 7'b0000000)
                            alu_cont = 4'b0101;
                    end

                    // SLT
                    3'b010: begin
                        if (func7 == 7'b0000000)
                            alu_cont = 4'b1000;
                    end

                    // XOR
                    3'b100: begin
                        if (func7 == 7'b0000000)
                            alu_cont = 4'b0100;
                    end

                    // SRL / SRA
                    3'b101: begin
                        if (func7 == 7'b0000000)
                            alu_cont = 4'b0110;
                        else if (func7 == 7'b0100000)
                            alu_cont = 4'b0111;
                    end

                    // OR
                    3'b110: begin
                        if (func7 == 7'b0000000)
                            alu_cont = 4'b0011;
                    end

                    // AND
                    3'b111: begin
                        if (func7 == 7'b0000000)
                            alu_cont = 4'b0010;
                    end

                    default: alu_cont = 4'bxxxx;

                endcase
            end
            // I-type arithmetic decoding
            2'b11: begin

                case (func3)

                    // ADDI
                    3'b000: alu_cont = 4'b0000;

                    // SLLI
                    3'b001: begin
                        if (func7[6:1] == 6'b000000)
                            alu_cont = 4'b0101;
                    end

                    // SLTI
                    3'b010: alu_cont = 4'b1000;

                    // XORI
                    3'b100: alu_cont = 4'b0100;

                    // SRLI / SRAI
                    3'b101: begin
                        if (func7[6:1] == 6'b000000)
                            alu_cont = 4'b0110;
                        else if (func7[6:1] == 6'b010000)
                            alu_cont = 4'b0111;
                    end
                    // ORI
                    3'b110: alu_cont = 4'b0011;

                    // ANDI
                    3'b111: alu_cont = 4'b0010;

                    default: alu_cont = 4'bxxxx;

                endcase
            end

            default: alu_cont = 4'bxxxx;

        endcase

    end

endmodule
