module control_unit (
    input [3:0] opcode,
    output reg regWrite,
    output reg jump,
    output reg branch,
    output reg immSel,
    output reg accLoadReg,
    output reg accStoreReg,
    output reg accLoadMem,
    output reg accStoreMem,
    output reg [3:0] ALU_sel
);


// For basic instructions, only some controls are used
always @(*) begin
    regWrite = 0;
    jump = 0;
    branch = 0;
    immSel = 0;
    accLoadReg = 0;
    accStoreReg = 0;
    accLoadMem = 0;
    accStoreMem = 0;
    ALU_sel = 4'b0000;

    if (opcode == 4'b0000) begin       // add immediate
        regWrite = 1;
        immSel = 1;
        ALU_sel = 4'b0000;
    end
    else if (opcode == 4'b0001) begin  // add direct
        regWrite = 1;
        ALU_sel = 4'b0000;
    end
    else if (opcode == 4'b0100) begin  // and
        regWrite = 1;
        ALU_sel = 4'b0100;
    end
    else if (opcode == 4'b0101) begin  // or
        regWrite = 1;
        ALU_sel = 4'b0101;
    end
    else if (opcode == 4'b0110) begin  // xor
        regWrite = 1;
        ALU_sel = 4'b0110;
    end
    else if (opcode == 4'b0111) begin  // equal
        ALU_sel = 4'b0111;
    end
    else if (opcode == 4'b1000) begin  // less_than
        ALU_sel = 4'b1000;
    end
    else if (opcode == 4'b1001) begin  // branch
        branch = 1;
    end
    else if (opcode == 4'b1010) begin  // jump
        jump = 1;
    end
    else if (opcode == 4'b1011) begin  // load_acc_direct
        accLoadMem = 1;
    end
    else if (opcode == 4'b1100) begin  // store_acc_direct
        accStoreMem = 1;
    end
    else if (opcode == 4'b0010) begin  // add_acc
        regWrite = 1;
        accLoadReg = 1;
        ALU_sel = 4'b0000;
    end
    else begin
        // default: all 0
    end
end

endmodule
