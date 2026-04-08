module program_counter (
    input clk,
    input reset,
	input [5:0] offset,
    output reg [7:0] pc_out   // 最多支持256条指令，够用了
);

    always @(posedge clk or posedge reset) begin
        if (reset)
            pc_out <= 8'd0;
        else
            pc_out <= pc_out + offset + 1;
    end

endmodule
