// ALU模块，包含ADD和XOR两种运算
module alu (
    input [15:0] a,
    input [15:0] b,
    input [3:0] alu_op,
    output reg [15:0] result,
	output n
);
assign n = result[15];
    always @(*) begin
        case (alu_op)
            4'b0000: result = b; // no-op / reserved
            4'b0001: result = 16'd0; // no-op / reserved
            4'b0010: result = a + b;      // add
            4'b0011: result = a - b;      // sub
            4'b0100: result = a ^ b;      // xor
            4'b0101: result = a & b;      // and
            4'b0110: result = a | b;      // or
            4'b0111: result = (a < b) ? 16'd1 : 16'd0; // slt (Set Less Than)
            4'b1000: result = a * 2;     // sll (Shift Left Logical by 1) 对应的AVR指令是LSL
            4'b1001: result = a / 2;     // srl (Shift Right Logical by 1) 对应的AVR指令是LSR
            4'b1010: result = result;
			
            default: result = 16'd0;       // 默认输出0，安全起见
        endcase
    end

    
endmodule