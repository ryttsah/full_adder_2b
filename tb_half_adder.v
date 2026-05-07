/*
==========================================================================
									 Half-Adder Testbench
==========================================================================
Description: This is an Half-Adder Testbench

Design Engineer: 
	Harold A. Perez
	
	Date:
	5 May, 2026
==========================================================================

==========================================================================
*/

module tb_half_adder();

	reg A;
	reg B;
	wire sum;
	wire carry;
	
	half_adder dut(
		.carry (carry), 
		.sum	 (sum), 
		.A		 (A), 
		.B		 (B)	
	);
	
	initial begin
		
		{A,B} = 2'b00; #10;
		{A,B} = 2'b01; #10;
		{A,B} = 2'b10; #10;
		{A,B} = 2'b11; #10;
	
	end
	
endmodule