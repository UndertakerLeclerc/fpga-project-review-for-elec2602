module fpga_top
(
    input  [1:0] KEY,         // 单步时钟
    input  [9:0] SW,
    output [6:0] HEX0
);

    wire cpu_clk   = KEY[0];    // KEY0 低电平按下产生时钟沿
    wire reset_n   = KEY[1];     // KEY1 松开 = 1，按下 = 0

    top_processor cpu (
        .clk   (cpu_clk),
        .reset (~reset_n),
        .sw    (SW[2:0]),
        .hex0  (HEX0)
    );

endmodule


// module fpga_top (
//     input        CLOCK_50,    // 板载主时钟
//     input        KEY0,        // 按键0：单步执行
//     input        KEY1,        // 按键1：复位
//     input  [9:0] SW,
//     output [6:0] HEX0
// );

//     wire reset_n = KEY1;

//     /* === 按键去抖 + 单脉冲 === */
//     reg  [3:0] key_sync;
//     wire key_down = ~KEY0; // KEY 低电平按下

//     always @(posedge CLOCK_50) begin
//         key_sync <= {key_sync[2:0], key_down};
//     end

//     wire debounced = &key_sync;  // 连续16拍都是1才认为稳定按下

//     reg last_state;
//     always @(posedge CLOCK_50)
//         last_state <= debounced;

//     wire clk_pulse = debounced & ~last_state;  // 上升沿：产生单周期脉冲

//     /* === 接入你的 CPU === */
//     top_processor cpu (
//         .clk   (clk_pulse),        // 单拍脉冲
//         .reset (~reset_n),         // 高电平复位
//         .sw    (SW[2:0]),
//         .hex0  (HEX0)
//     );

// endmodule
