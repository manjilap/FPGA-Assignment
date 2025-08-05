module decoder(
    input [23:0] instr,
    output [3:0] opcode,
    output [7:0] op1,
    output [7:0] op2
);

assign opcode = instr[23:20];
assign op1 = instr[15:8];
assign op2 = instr[7:0];

endmodule
