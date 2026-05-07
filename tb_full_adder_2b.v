/*
==========================================================================
									 Full-Adder 2b Testbench
==========================================================================
Description: This is an Full-Adder 2-Bit Testbench

Design Engineer: 
	Harold A. Perez
	
	Date:
	5 May, 2026
==========================================================================

==========================================================================
*/

module tb_full_adder_2b();

	reg  [1:0] A;
	reg  [1:0] B;
	wire [2:0] S;
	
	full_adder_2b dut(
		.S	 (S), 
		.A  (A), 
		.B  (B)
	);
	
	initial begin
		
		A = 2'b00; B = 2'b00; #1;
		repeat (3) begin
			B = 2'b00;
			A = A+2'b01;
			#1
				repeat (3) begin
					B = B + 2'b01; 
					#1;
				end
		
	   end
	end	
	
endmodule