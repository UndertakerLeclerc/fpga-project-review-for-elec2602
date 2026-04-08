module regfile (
    input             clk,
    input             reset,
    input             reg_write_en,

    // 普通数据通路读/写端口
    input      [2:0]  read_addr1,
    input      [2:0]  read_addr2,
    input      [2:0]  write_addr,
    input      [15:0] write_data,
    output     [15:0] read_data1,
    output     [15:0] read_data2,

    // 仅供外设观测的第三读端口
    input      [2:0]  read_addr_view,
    output     [15:0] read_data_view
);

    reg [15:0] registers [7:0];

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            registers[0] <= 16'd0;
            registers[1] <= 16'd0;
            registers[2] <= 16'd0;
            registers[3] <= 16'd0;
            registers[4] <= 16'd0;
            registers[5] <= 16'd0;
            registers[6] <= 16'd0;
            registers[7] <= 16'd0;
        end
        else if (reg_write_en) begin
            registers[write_addr] <= write_data;
        end
    end

    // 三个异步读端口
    assign read_data1     = registers[read_addr1];
    assign read_data2     = registers[read_addr2];
    assign read_data_view = registers[read_addr_view];

endmodule
