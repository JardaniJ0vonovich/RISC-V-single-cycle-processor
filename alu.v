module alu(a, b, controlin, alu_result, zero);
	input  [31:0] a, b;
	input  [3:0]  controlin;
	output reg [31:0] alu_result;
	output zero;

	always @(*)
	begin
		case (controlin)
			4'b0000 : alu_result = a & b;
			4'b0001 : alu_result = a | b;
			4'b0010 : alu_result = a + b;
			4'b0110 : alu_result = a - b;
			default : alu_result = 32'b0;
		endcase
	end

	assign zero = (alu_result == 32'b0);
endmodule
