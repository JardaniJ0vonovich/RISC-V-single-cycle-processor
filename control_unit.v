module control_unit(instruction, branch, memread, memtoreg, aluop, memwrite, alusrc, regwrite);
	input [6:0] instruction;
	output  reg branch, memread, memtoreg, memwrite, alusrc, regwrite; 
	output reg [1:0] aluop;

	always@(*)
	begin
		case(instruction)
			7'b0110011 : {alusrc, memtoreg,regwrite, memread, memwrite, branch, aluop} <= 8'b00110001;
			7'b0000011 : {alusrc, memtoreg,regwrite, memread, memwrite, branch, aluop} <= 8'b11110000;
			7'b0100011 : {alusrc, memtoreg,regwrite, memread, memwrite, branch, aluop} <= 8'b10001000;
			7'b1100011 : {alusrc, memtoreg,regwrite, memread, memwrite, branch, aluop} <= 8'b00000101;
		endcase
	end
endmodule
