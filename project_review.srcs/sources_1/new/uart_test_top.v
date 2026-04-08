`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/04/08 17:13:02
// Design Name: 
// Module Name: uart_test_top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module uart_test_top (
    input  wire clk_p,
    input  wire clk_n,
    input  wire reset_n,
    output wire uart_txd,
    output wire led
);

    wire clk_200m;
    wire reset;
    assign reset = ~reset_n;   // 板子按键低有效，内部改成高有效复位

    IBUFDS #(
        .DIFF_TERM("FALSE"),
        .IBUF_LOW_PWR("TRUE")
    ) u_ibufds (
        .I (clk_p),
        .IB(clk_n),
        .O (clk_200m)
    );

    reg [31:0] wait_counter;
    reg        tx_start;
    reg [7:0]  tx_data;
    wire       tx_busy;
    wire       tx_done;

    uart_tx #(
        .CLKS_PER_BIT(1736)
    ) u_uart_tx (
        .clk      (clk_200m),
        .reset    (reset),
        .tx_start (tx_start),
        .tx_data  (tx_data),
        .tx       (uart_txd),
        .tx_busy  (tx_busy),
        .tx_done  (tx_done)
    );

    localparam WAIT_MAX = 32'd20000000; 
    // 200MHz 下约 0.1 秒发一次，终端里容易看清

    reg led_reg;
    assign led = led_reg;

    always @(posedge clk_200m or posedge reset) begin
        if (reset) begin
            wait_counter <= 32'd0;
            tx_start     <= 1'b0;
            tx_data      <= 8'h55; // 'U'
            led_reg      <= 1'b0;
        end else begin
            tx_start <= 1'b0;

            if (!tx_busy) begin
                if (wait_counter < WAIT_MAX - 1) begin
                    wait_counter <= wait_counter + 1'b1;
                end else begin
                    wait_counter <= 32'd0;
                    tx_start     <= 1'b1;
                    tx_data      <= 8'h55;   // send 'U'
                    led_reg      <= ~led_reg;
                end
            end
        end
    end

endmodule
