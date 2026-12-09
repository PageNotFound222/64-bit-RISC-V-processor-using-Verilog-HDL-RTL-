module register(clk,reset,rs1,rs2,rd,write_data,reg_write,read_data1,read_data2);
input clk,reset;
integer i;
input [4:0]rs1,rs2,rd;
input [63:0]write_data;
input reg_write;
output [63:0]read_data1;
output [63:0]read_data2;
reg [63:0] registers [0:31];
always @(posedge clk)
    begin
        if(reset == 1)
            for(i = 0;i<32;i=i+1)
                begin
                registers[i]<=64'b0;
                end
        else if (reg_write == 1 && rd !=0 )         // write logic
            registers[rd]<=write_data;
    end
always @(*) begin
    if (rs1 == 0)
        read_data1 = 64'b0;
    else
        read_data1 = registers[rs1];
    if (rs2 == 0)
        read_data2 = 64'b0;
    else
        read_data2 = registers[rs2];
end
endmodule
