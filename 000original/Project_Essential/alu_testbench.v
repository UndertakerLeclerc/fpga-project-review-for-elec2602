module alu_testbench;
    reg [15:0] a;
    reg [15:0] b;
    reg [3:0] alu_op;
    wire [15:0] result;

    alu uut (
        .a(a),
        .b(b),
        .alu_op(alu_op),
        .result(result)
    );

    // 主测试过程
    initial begin
        $display("Starting ALU Testbench...");

        //ADD
        a = 16'd5;
        b = 16'd3;
        alu_op = 4'b0010;
        #10;
        $display("ADD Test: %d + %d = %d", a, b, result);

        //SUB
        a = 16'd8;
        b = 16'd3;
        alu_op = 4'b0011;
        #10;
        $display("SUB Test: %d - %d = %d", a, b, result);

        //XOR
        a = 16'b1010;
        b = 16'b1100;
        alu_op = 4'b0100;
        #10;
        $display("XOR Test: %b ^ %b = %b", a, b, result);

        //AND
        a = 16'b1011;
        b = 16'b1100;
        alu_op = 4'b0101;
        #10;
        $display("AND Test: %b & %b = %b", a, b, result);

        //OR
        a = 16'b1011;
        b = 16'b0100;
        alu_op = 4'b0110;
        #10;
        $display("OR Test: %b | %b = %b", a, b, result);

        //SLT
        a = 16'd2;
        b = 16'd5;
        alu_op = 4'b0111;
        #10;
        $display("SLT Test: %d < %d => %d", a, b, result);

        a = 16'd7;
        b = 16'd3;
        alu_op = 4'b0111;
        #10;
        $display("SLT Test: %d < %d => %d", a, b, result);

        //SLL (Shift Left Logical)
        a = 16'b0000_0000_0000_0011; // 3
        b = 16'd0; // b无关
        alu_op = 4'b1000;
        #10;
        $display("SLL Test: %b << 1 = %b", a, result);

        //SRL (Shift Right Logical)
        a = 16'b0000_0000_0000_1100; // 12
        b = 16'd0; // b无关
        alu_op = 4'b1001;
        #10;
        $display("SRL Test: %b >> 1 = %b", a, result);

        $display("ALU Testbench Completed.");
        $stop;
    end

endmodule
