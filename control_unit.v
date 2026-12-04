module control_unit(instruction, branch, memread, memtoreg, aluop, memwrite, alusrc, regwrite);
	input [6:0] instruction;
	output  reg branch, memread, memtoreg, memwrite, alusrc, regwrite; 
	output reg [1:0] aluop;

	always @(*) begin
  		{alusrc,memtoreg,regwrite,memread,memwrite,branch,aluop} = 8'b0;

  		case (instruction)
    			7'b0110011: {alusrc,memtoreg,regwrite,memread,memwrite,branch,aluop} = 8'b00100010; // R
    			7'b0010011: {alusrc,memtoreg,regwrite,memread,memwrite,branch,aluop} = 8'b10100011; // I-ALU
    			7'b0000011: {alusrc,memtoreg,regwrite,memread,memwrite,branch,aluop} = 8'b11110000; // lw
    			7'b0100011: {alusrc,memtoreg,regwrite,memread,memwrite,branch,aluop} = 8'b10001000; // sw
    			7'b1100011: {alusrc,memtoreg,regwrite,memread,memwrite,branch,aluop} = 8'b00000101; // beq
  		endcase
	end
endmodule
