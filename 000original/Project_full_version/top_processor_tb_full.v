`timescale 1ns/1ps
module top_processor_tb_full;

    reg  clk, reset;
    reg  [2:0] sw;
    wire [6:0] hex0;

    top_processor dut ( .clk(clk), .reset(reset), .sw(sw), .hex0(hex0) );

    /* 时钟 10-ns 周期 */
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    integer i;

    initial begin
        $display("==== Processor - all instructions test ====");

        /* 上电复位 */
        reset = 1; sw = 2; #12;
        reset = 0;

        /* 跑 20 拍，打印 PC 与 HEX */
        for (i = 0; i < 20; i = i + 1) begin
            @(posedge clk); #1;
            $display("t=%3dns  PC=%0d  SW=%0d HEX=%b",
                     $time,
                     dut.pc_module.pc_out,
                     sw,
                     hex0);
        end

        /* 打印所有寄存器 */
        $display("=== Final Register ===");
        for (sw = 0; sw < 7; sw = sw + 1) begin
            @(posedge clk); #1;
            $display("R%0d = 0x%h  HEX=%b",
                     sw,
                     dut.datapath_unit.rf.registers[sw],
                     hex0);
        end

        $stop;
    end
endmodule
