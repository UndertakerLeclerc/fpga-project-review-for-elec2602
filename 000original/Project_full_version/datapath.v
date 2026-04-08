module datapath (
    input             clk,
    input             reset,

    input             reg_write_en,
    input      [2:0]  read_addr1,
    input      [2:0]  read_addr2,
    input      [2:0]  write_addr,

    input      [2:0]  read_addr_view,

    input      [15:0] imm,
    input             alu_src,
    input      [3:0]  alu_op,

    output     [15:0] alu_result,
    output     [15:0] reg_out1,        // = R[read_addr1]
    output     [15:0] reg_out_view,     // = R[read_addr_view]
	output     n
);

    wire [15:0] reg_data1;
    wire [15:0] reg_data2;
    wire [15:0] alu_input_b;

    regfile rf (
        .clk            (clk),
        .reset          (reset),
        .reg_write_en   (reg_write_en),

        .read_addr1     (read_addr1),
        .read_addr2     (read_addr2),
        .read_addr_view (read_addr_view),   // 新增

        .write_addr     (write_addr),
        .write_data     (alu_result),

        .read_data1     (reg_data1),
        .read_data2     (reg_data2),
        .read_data_view (reg_out_view)      // 新增
    );

    assign alu_input_b = alu_src ? imm : reg_data2;

    alu alu_inst (
        .alu_op (alu_op),
        .a      (reg_data1),
        .b      (alu_input_b),
        .result (alu_result),
		.n(n)
    );

    assign reg_out1 = reg_data1;

endmodule
