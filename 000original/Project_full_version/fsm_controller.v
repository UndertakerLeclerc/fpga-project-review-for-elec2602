module fsm_controller (
    input clk,
    input reset,
    input [15:0] instruction,
    input n,
    output reg [2:0] rx,
    output reg [2:0] ry,
    output reg [15:0] imm,
    output reg alu_src,
    output reg [3:0] alu_op,
    output reg reg_write_en,
	output reg [5:0] offset
);




	always @(*) begin
		 // 默认值
		 rx = instruction[11:9];
		 ry = instruction[8:6];
		 imm = {10'd0, instruction[5:0]};  // zero-extend 6位立即数到16位
		 alu_src = 1'b0; // 0: 使用 Ry，1: 使用 Imm
		 alu_op = 4'b0000;
		 reg_write_en = 1'b0;
       
		 case (instruction[15:12])  // opcode
			  4'b0000: begin  // load Rx, Imm
					alu_src = 1'b1;
					alu_op = 4'b0000;
					reg_write_en = 1'b1;
					offset = 6'd0;	
			  end

			  4'b0001: begin  // mov Rx, Ry
					alu_src = 1'b0;
					alu_op = 4'b0010;      // 也是用ADD做 mov（Ry + 0）
					reg_write_en = 1'b1;
					offset = 6'd0;	
			  end

			  4'b0010: begin  // add Rx, Ry
					alu_src = 1'b0;
					alu_op = 4'b0010;
					reg_write_en = 1'b1;
					offset = 6'd0;	
			  end

			  4'b0011: begin  // sub Rx, Ry
					alu_src = 1'b0;
					alu_op = 4'b0011;
					reg_write_en = 1'b1;
					offset = 6'd0;	
			  end

			  4'b0100: begin  // xor Rx, Ry
					alu_src = 1'b0;
					alu_op = 4'b0100;
					reg_write_en = 1'b1;
					offset = 6'd0;	
			  end

			  4'b0101: begin  // and Rx, Ry
					alu_src = 1'b0;
					alu_op = 4'b0101;
					reg_write_en = 1'b1;
					offset = 6'd0;	
			  end

			  4'b0110: begin  // or Rx, Ry
					alu_src = 1'b0;
					alu_op = 4'b0110;
					reg_write_en = 1'b1;
					offset = 6'd0;	
			  end

			  4'b0111: begin  // slt Rx, Ry
					alu_src = 1'b0;
					alu_op = 4'b0111;
					reg_write_en = 1'b1;
					offset = 6'd0;	
			  end

			  4'b1000: begin  // sll Rx, Ry
					alu_src = 1'b0;
					alu_op = 4'b1000;
					reg_write_en = 1'b1;
					offset = 6'd0;	
			  end

			  4'b1001: begin  // srl Rx, Ry
					alu_src = 1'b0;
					alu_op = 4'b1001;
					reg_write_en = 1'b1;
					offset = 6'd0;	

				end	
			  4'b1010: begin  // bal 
					alu_src = 1'b0;
					alu_op = 4'b0000;
					reg_write_en = 1'b0;
                    offset = instruction[5:0];				
			  end

			  4'b1011: begin  // addi Rx, imm
					alu_src = 1'b1;
					alu_op = 4'b0010;
					reg_write_en = 1'b1;
					offset = 6'd0;	
			  end

			  4'b1100: begin  // cmp Rx, imm
					alu_src = 1'b1;
					alu_op = 4'b0011;
					reg_write_en = 1'b0;
					offset = 6'd0;	
			  end

			  4'b1101: begin  // blt 
					alu_src = 1'b0;
					alu_op = 4'b1010;
					reg_write_en = 1'b0;
					if(n == 1'b1) offset = instruction[5:0];	
					else offset = 6'd0;	
			  end
			  
			  default: begin
					alu_op = 4'b0000;
					reg_write_en = 1'b0;
			  end
		 endcase
	end

	// `ifdef DEBUG
	// 	always @(posedge clk) begin
	// 		if (reg_write_en)
	// 			$display("WR  PC=%0d  R%0d <= %h  alu_op=%b",
	// 					$root.top_processor_tb_full.dut.u_pc.pc_out,
	// 					rx, imm, alu_op);
	// 	end
	// `endif
endmodule
