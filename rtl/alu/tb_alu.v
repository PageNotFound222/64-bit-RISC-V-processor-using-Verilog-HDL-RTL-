module tb_alu;
reg [63:0]a,b;
reg [3:0]alu_control;
wire [63:0]result;
wire zero
alu uut(
    .a(a),
    .b(b),
    .alu_control(alu_control),
    .result(result),
    .zero(zero)
);
initial 
    begin

     $dumpfile("alu.vcd");
     $dumpvars(0, tb_alu);


    A = 64'd10;
    B = 64'd20;
    alu_control = 4'b0000;
    #10;


    A = 64'd30;
    B = 64'd10;
    alu_control = 4'b0001;
    #10;


    A = 64'd10;
    B = 64'd5;
    alu_control = 4'b0010;
    #10;


    A = 64'd10;
    B = 64'd5;
    alu_control = 4'b0011;
    #10;


    A = 64'd10;
    B = 64'd5;
    alu_control = 4'b0100;
    #10;
    $finish;
end
endmodule