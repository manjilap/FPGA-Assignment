module reg_file(
    input clk,
    input [1:0] rs1,
    input [1:0] rs2,
    input [1:0] rd,
    input [7:0] WriteData,
    input WriteEnable,
    output [7:0] ReadData1,
    output [7:0] ReadData2
);

reg [7:0] regs[3:0];

assign ReadData1 = regs[rs1];
assign ReadData2 = regs[rs2];

always @(posedge clk) begin
    if (WriteEnable)
        regs[rd] <= WriteData;
end

endmodule
