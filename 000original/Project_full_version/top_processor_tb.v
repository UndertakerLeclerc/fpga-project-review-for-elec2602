`timescale 1ns/1ps

module top_processor_tb;

    reg clk;
    reg reset;
    reg [2:0] sw;
    wire [6:0] hex0;

    // 实例化顶层模块
    top_processor uut (
        .clk(clk),
        .reset(reset),
        .sw(sw),
        .hex0(hex0)
    );

    // 生成时钟：周期 10ns
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // 主测试过程
    initial begin
        $display("Starting top_processor testbench...");
        sw = 3'd2; // 选择查看 reg2（r20）

        reset = 1;
        #10;       // 1 个周期 reset
        reset = 0;

        // 等待多个时钟周期以执行4条指令
        repeat (15) begin
            #10;
            $display("HEX(0) = %b", hex0);
        end

        $display("Test finished.");
        $stop;
    end
	
   initial begin
    $readmemh("C:/Users/Leclerc Li/Desktop/project - Copy/inst.txt",top_processor_tb.uut.ram_module.memory);
end	

endmodule

