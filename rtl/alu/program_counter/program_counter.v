module program_counter(clk,reset,next_pc,pc_out);
input clk,reset;
input [63:0]next_pc;
output reg [63:0]pc_out;
always @(posedge clk)
    begin
            if(reset)
                pc_out<=64'b0;
            else
                pc_out<=next_pc;
    end
endmodule
