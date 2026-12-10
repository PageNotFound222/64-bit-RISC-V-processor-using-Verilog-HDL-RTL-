module register_tb;
reg clk, reset;
reg [4:0] rs1, rs2, rd;
reg [63:0] write_data;
reg reg_write;
wire [63:0] read_data1, read_data2;
register uut (
    .clk(clk),
    .reset(reset),
    .rs1(rs1),
    .rs2(rs2),
    .rd(rd),
    .write_data(write_data),
    .reg_write(reg_write),
    .read_data1(read_data1),
    .read_data2(read_data2)
);
always #5 clk = ~clk;
initial begin
    $dumpfile("register.vcd");
    $dumpvars(0, register_tb);
    clk = 0;
    reset = 1;
    rs1 = 0;
    rs2 = 0;
    rd = 0;
    write_data = 0;
    reg_write = 0;
    #10;
    reset = 0;
    rd = 1;
    write_data = 64'd10;
    reg_write = 1;
    #10;
    // Write 20 into X2
    rd = 2;
    write_data = 64'd20;
    #10;
    // Disable writing
    reg_write = 0;
    // Read X1 and X2 simultaneously
    rs1 = 1;
    rs2 = 2;
    #10;
    $display("X1 = %0d", read_data1);
    $display("X2 = %0d", read_data2);
    // Attempt to write 100 into X0
    rd = 0;
    write_data = 64'd100;
    reg_write = 1;
    #10;
    // Read X0
    reg_write = 0;
    rs1 = 0;
    rs2 = 1;
    #10;
    $display("X0 = %0d", read_data1);
    $display("X1 = %0d", read_data2);

    // Finish simulation
    $finish;
end
endmodule
