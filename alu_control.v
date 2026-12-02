module alu_control(aluop, fun7, fun3, control_out);
	input fun7;
	input [2:0] fun3;
	input [1:0] aluop;

	output reg [3:0] control_out;

	always @(*)
	begin
		casez({aluop, fun7, fun3})
			6'b00???? : control_out = 4'b0010;
        		6'b?1???? : control_out = 4'b0110;
        		6'b1?0000 : control_out = 4'b0010;
        		6'b1?1000 : control_out = 4'b0110;
        		6'b1?0111 : control_out = 4'b0000;
        		6'b1?0110 : control_out = 4'b0001;
		endcase
	end
endmodule
