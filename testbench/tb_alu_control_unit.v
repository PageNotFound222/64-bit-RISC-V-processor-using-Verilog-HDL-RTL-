module tb_alu_control_unit();
reg [1:0] aluop;
reg [2:0] func3;
reg [6:0] func7;
wire[3:0] alu_cont;
alu_control_unit uut(
    .aluop(aluop),
    .func3(func3),
    .func7(func7),
    .alu_cont(alu_cont);
);
always @(*)
    begin
    
    end
