module processor(
    input clk,
    input rst
);

wire [7:0] pc;
wire [23:0] instruction;

wire [3:0] opcode;
wire [7:0] op1, op2;

wire regWrite, jump, branch, immSel, accLoadReg, accStoreReg, accLoadMem, accStoreMem;
wire [3:0] ALU_sel;

wire [7:0] reg_data1, reg_data2;
wire [7:0] alu_result;
wire [1:0] alu_flag;

reg [7:0] acc;         // Accumulator register
reg [7:0] write_data;  // What to write to reg_file
reg [1:0] rd;          // destination register address (2 bits for regs 0-3)

// Instantiate PC and Instruction Memory
pc_and_instr_mem pc_imem(
    .clk(clk),
    .rst(rst),
    .pc(pc),
    .instruction(instruction)
);

// Decoder
decoder dec(
    .instr(instruction),
    .opcode(opcode),
    .op1(op1),
    .op2(op2)
);

// Control Unit
control_unit cu(
    .opcode(opcode),
    .regWrite(regWrite),
    .jump(jump),
    .branch(branch),
    .immSel(immSel),
    .accLoadReg(accLoadReg),
    .accStoreReg(accStoreReg),
    .accLoadMem(accLoadMem),
    .accStoreMem(accStoreMem),
    .ALU_sel(ALU_sel)
);

// Register File
reg_file registers(
    .clk(clk),
    .rs1(op1[1:0]),     // take lower 2 bits of op1 as reg address
    .rs2(op2[1:0]),     // take lower 2 bits of op2 as reg address
    .rd(rd),
    .WriteData(write_data),
    .WriteEnable(regWrite),
    .ReadData1(reg_data1),
    .ReadData2(reg_data2)
);

// ALU Inputs:
// if immSel = 1, second ALU operand is op2 (immediate)
// else second ALU operand is from reg file read data 2
wire [7:0] alu_in_b = immSel ? op2 : reg_data2;

alu alu0(
    .ALU_sel(ALU_sel),
    .in_a(reg_data1),
    .in_b(alu_in_b),
    .result(alu_result),
    .flag(alu_flag)
);

// Simple accumulator load
always @(posedge clk or posedge rst) begin
    if (rst)
        acc <= 8'b0;
    else if (accLoadReg)
        acc <= reg_data1;
    else if (accLoadMem)
        acc <= reg_data1;  // for simplicity, just load reg_data1 (no memory implemented)
    else if (regWrite && !accLoadReg && !accLoadMem)
        acc <= alu_result;
end

// Decide WriteBack data and destination register
always @(*) begin
    if (accStoreReg) begin
        write_data = acc;
        rd = op2[1:0];  // store accumulator to register addressed by op2 low bits
    end
    else if (regWrite) begin
        write_data = alu_result;
        rd = op1[1:0];  // write ALU result to register addressed by op1 low bits
    end else begin
        write_data = 8'b0;
        rd = 2'b00;
    end
end

endmodule
