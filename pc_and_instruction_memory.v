module pc_and_instr_mem(
    input clk,
    input rst,
    output reg [7:0] pc,
    output [23:0] instruction
);

reg [7:0] mem [0:15];  // 16 bytes storage

reg [7:0] byte0, byte1, byte2;

always @(posedge clk or posedge rst) begin
    if (rst)
        pc <= 8'b0;
    else
        pc <= pc + 3;  // each instruction 3 bytes
end

always @(posedge clk) begin
    byte0 <= mem[pc];
    byte1 <= mem[pc+1];
    byte2 <= mem[pc+2];
end

assign instruction = {byte0, byte1, byte2};

initial begin
    // Simple program loaded for testing - you can change this
    mem[0] = 8'b00000000; // opcode 0 add_immediate
    mem[1] = 8'b00000001; // op1
    mem[2] = 8'b00000010; // op2

    mem[3] = 8'b00000100; // opcode 4 and_op
    mem[4] = 8'b00000011;
    mem[5] = 8'b00000100;

    // fill rest with zero
    integer i;
    for (i = 6; i < 16; i = i + 1)
        mem[i] = 8'b0;
end

endmodule
