module alu(a, b, controlin, alu_result, zero);
	input [31:0] a, b;
	input [3:0] controlin;
	output reg zero;
	output reg [31:0] alu_result;

	always @(controlin or a or b)
	begin
		case(controlin)
			4'b0000 : begin
					zer0 <= 0;		
					alu_result <= a & b;
				end

			4'b0001 : begin
                                        zer0 <= 0;
                                        alu_result <= a | b;
                                end

			4'b0010 : begin
                                        zer0 <= 0;
                                        alu_result <= a + b;
                                end

			4'b0011 : begin
                                        if(a==b)
						zer0 <= 1;
					else
					begin
						zer0 <= 0;
						alu_result <= a - b;
					end
                                end
		endcase
	end

endmodule
