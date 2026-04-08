module ram (
    input clk,
    input [7:0] addr,
    output [15:0] data_out
);

    reg [15:0] memory [0:255];  // 最大256条指令

    // // 初始化程序内容
    // initial begin
    //     // load r0, 5
    //     memory[0] = 16'b0000_000_000_000101;

    //     // load r1, 3
    //     memory[1] = 16'b0000_001_000_000011;

    //     // add r2, r0
    //     memory[2] = 16'b0010_010_000_000000;

    //     // add r2, r1
    //     memory[3] = 16'b0010_010_001_000000;

    //     // 其余默认 0（可不填）
    // end

    initial begin
        // opcode | Rx   | Ry   | Imm
        // memory[0]  = 16'b0000_000_000_000111; // load  r0, 7
        // memory[1]  = 16'b0000_001_000_000100; // load  r1, 4
        // memory[2]  = 16'b0001_010_000_000000; // mov   r2, r0
        // memory[3]  = 16'b0010_010_001_000000; // add   r2, r1
        // memory[4]  = 16'b0011_011_001_000000; // sub   r3, r1
        // memory[5]  = 16'b0100_100_000_000000; // xor   r4, r0
        // memory[6]  = 16'b0101_100_001_000000; // and   r4, r1
        // memory[7]  = 16'b0110_101_001_000000; // or    r5, r1
        // memory[8]  = 16'b0111_110_001_000000; // slt   r6, r1
        // memory[9]  = 16'b1000_110_000_000000; // sll   r6 (左移1)
        // memory[10] = 16'b1001_110_000_000000; // srl   r6 (右移1)
		  
        // memory[0]  = 16'b0000_000_000_000111; // load  r0, 7
        // memory[1]  = 16'b0000_001_000_000100; // load  r1, 4
        // memory[2]  = 16'b0001_010_000_000000; // mov   r2, r0
        // memory[3]  = 16'b0011_010_001_000000; // sub   r2, r1
        // memory[4]  = 16'b0001_011_010_000000; // mov   r3, r2
        // memory[5]  = 16'b0011_011_000_000000; // sub   r3, r0

        // memory[0] = 16'b0000_001_000_000010; // load  r1, 2
        // memory[1] = 16'b0001_010_001_000000; // load  r2, r1
        // memory[2] = 16'b0010_010_001_000000; // load  r1, 2
    end


    // 同步读取
  //  always @(posedge clk) begin
      assign  data_out = memory[addr];
   // end

endmodule
