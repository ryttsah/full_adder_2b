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

	input  [3:0] A;
	input  [3:0] B;
	output [4:0] S;
	wire	 [2:0] W;
	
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
	
	full_adder_2nd fa2(
		.cout	 (S[2]), 
		.sum	 (S[1]), 
		.A	 	 (A[1]), 
		.B		 (B[1]),
		.cin	 (W)
	);
	
	full_adder_3rd fa3(
		.cout	 (S[2]), 
		.sum	 (S[1]), 
		.A	 	 (A[1]), 
		.B		 (B[1]),
		.cin	 (W)
	);
	
	
endmodule