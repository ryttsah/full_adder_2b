/*
==========================================================================
									 Full-Adder 2b
==========================================================================
Description: This is an Full-Adder 2-Bit Module using structural-level modeling.

Design Engineer: 
	Harold A. Perez
	
	Date:
	5 May, 2026
==========================================================================

==========================================================================
*/

module full_adder_2b(S, A, B);

	input  [1:0] A;
	input  [1:0] B;
	output [2:0] S;
	wire		 	 W;
	
	half_adder ha(
		.carry (W), 
		.sum 	 (S[0]), 
		.A 	 (A[0]), 
		.B 	 (B[0])
	);
	
	
	full_adder fa(
		.cout	 (S[2]), 
		.sum	 (S[1]), 
		.A	 	 (A[1]), 
		.B		 (B[1]),
		.cin	 (W)
	);
	
	
endmodule