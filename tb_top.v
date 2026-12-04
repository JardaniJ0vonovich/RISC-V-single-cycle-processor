module tb_top;	
	reg clk, reset;

	top DUT(.clk(clk), .reset(reset));

	initial
	begin
		 $dumpfile("waveform.vcd");
        	$dumpvars(0, tb_top);

		clk = 0;
		reset = 1;
		#10;
		reset = 0;
		#500;
		$finish;
	end

	always 
	begin
		#5;
		clk = ~clk;
	end
endmodule
