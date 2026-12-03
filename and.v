module and_logic(branch, zero, and_out);
	input branch, zero;
	output and_out;

	assign out = branch & zero;
endmodule
