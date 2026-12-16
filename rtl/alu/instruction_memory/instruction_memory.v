module instruction_memory(
input [63:0]pc
output reg [31:0]instruction
);
reg [31:0] mem [0:255];
initial begin
    $readmemh("instructions.mem", mem);
end
always @(*)
    begin
    instruction = mem[pc[9:2]];
    end
endmodule
