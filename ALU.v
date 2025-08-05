module alu(
    input [3:0] ALU_sel,
    input [7:0] in_a,
    input [7:0] in_b,
    output reg [7:0] result,
    output reg [1:0] flag
);

always @(*) begin
    flag = 2'b00;
    case(ALU_sel)
        4'b0000: result = in_a + in_b;
        4'b0100: result = in_a & in_b;
        4'b0101: result = in_a | in_b;
        4'b0110: result = in_a ^ in_b;
        4'b0111: begin
            result = (in_a == in_b) ? 8'b1 : 8'b0;
            flag[0] = (in_a == in_b) ? 1'b1 : 1'b0;
        end
        4'b1000: begin
            result = (in_a < in_b) ? 8'b1 : 8'b0;
            flag[0] = (in_a < in_b) ? 1'b1 : 1'b0;
        end
        default: result = 8'b0;
    endcase
end

endmodule
