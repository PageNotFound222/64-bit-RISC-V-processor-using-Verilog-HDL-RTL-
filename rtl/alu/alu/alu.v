module alu (
    input  [63:0] A,
    input  [63:0] B,
    input  [3:0]  alu_control,
    output reg [63:0] result,
    output zero
);
always @(*) begin
    case (alu_control)
        4'b0000: result = A + B;    
        4'b0001: result = A - B;     
        4'b0010: result = A & B;      
        4'b0011: result = A | B;      
        4'b0100: result = A ^ B;      
        4'b0101: result = A << B[5:0];
        4'b0110: result = A >> B[5:0];  
        4'b0111: result = $signed(A) >>> B[5:0];
        4'b1000: result = ($signed(A) < $signed(B)) ? 64'd1 : 64'd0;
        default: result = 64'd0;
    endcase
end
assign zero = (result == 64'd0);
endmodule

