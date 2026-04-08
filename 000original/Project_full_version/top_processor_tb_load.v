module top_processor_tb_load;

    reg  clk, reset;
    reg  [2:0] sw;
    wire [6:0] hex0;

    top_processor dut ( .clk(clk), .reset(reset), .sw(sw), .hex0(hex0) );

    // 时钟 10 ns 周期
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    /* -------------- 主流程 -------------- */
    initial begin
        $display("=== test load instruction ===");
        reset = 1; sw = 0; #12;   // 复位  > 半周期
        reset = 0;

        // 再跑 5 个时钟让 r0/r1 都被写完
        repeat (5) @(posedge clk);

        // 查看 r0
        sw = 0; #1;   // sw=0, datapath.reg_out1 正好就是 r0
        $display("r0(7)  HEX=%b", hex0);

        // 查看 r1
        sw = 1;  @(posedge clk); #1;   // 再对齐一个时钟
        $display("r1(4)  HEX=%b", hex0);

        $stop;
    end
endmodule
