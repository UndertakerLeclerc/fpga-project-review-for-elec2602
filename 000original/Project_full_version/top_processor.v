module top_processor (
    input        clk,
    input        reset,
    input  [2:0] sw,      // 选择要观察的寄存器 (R0‥R7)
    output [6:0] hex0     // 显示其低 4 位的 7-seg 码
);


    wire  [7:0]  pc;
    wire [15:0]  instruction;

    wire  [2:0]  rx, ry;
    wire [15:0]  imm;
    wire  [3:0]  alu_op;
    wire         alu_src, reg_write_en;
    wire [15:0]  alu_result;
    wire [15:0]  reg_out1, reg_out_view;   // 新增
	wire [5:0] offset;
    wire n;
    program_counter pc_module (
        .clk   (clk),
        .reset (reset),
		.offset(offset),
        .pc_out(pc)
    );

    ram ram_module (
        .clk     (clk),
        .addr    (pc),
        .data_out(instruction)
    );

    fsm_controller control_unit (
        .clk        (clk),
        .reset      (reset),
		.n          (n),
        .instruction(instruction),

        .rx         (rx),
        .ry         (ry),
        .imm        (imm),
        .alu_src    (alu_src),
        .alu_op     (alu_op),
        .reg_write_en(reg_write_en),
		.offset     (offset)
    );

    datapath datapath_unit (
        .clk            (clk),
        .reset          (reset),

        .reg_write_en   (reg_write_en),
        .read_addr1     (rx),
        .read_addr2     (ry),
        .write_addr     (rx),

        .read_addr_view (sw),          // R[sw] → reg_out_view

        .imm            (imm),
        .alu_src        (alu_src),
        .alu_op         (alu_op),

        .alu_result     (alu_result),
        .reg_out1       (reg_out1),
        .reg_out_view   (reg_out_view),
		.n(n)
    );

    hex_decoder hex0_display (
        .hex  (reg_out_view[3:0]),
        .seg_n(hex0)
    );

endmodule
