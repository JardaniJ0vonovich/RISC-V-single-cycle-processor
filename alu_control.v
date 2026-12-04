module alu_control(aluop, fun7, fun3, control_out);
	input fun7;
	input [2:0] fun3;
	input [1:0] aluop;

	output reg [3:0] control_out;

	always @(*) begin
  		case (aluop)
    			2'b00: control_out = 4'b0010;    		// lw/sw: add

    			2'b01: control_out = 4'b0110;                 // beq: sub

    			2'b10: case ({fun7, fun3})                    // R-type
             			4'b0000: control_out = 4'b0010;
             			4'b1000: control_out = 4'b0110;
             			4'b0111: control_out = 4'b0000;
             			4'b0110: control_out = 4'b0001;
             			default: control_out = 4'b0010;
           		endcase

    			2'b11: case (fun3)                            // I-type
             			3'b000: control_out = 4'b0010;
             			3'b111: control_out = 4'b0000;
             			3'b110: control_out = 4'b0001;
             			default: control_out = 4'b0010;
           		endcase
  		endcase
	end
endmodule
