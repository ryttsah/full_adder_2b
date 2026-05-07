/*
==========================================================================
									 Half-Adder Gate
==========================================================================
Description: This is an Half-Adder Module using behavioral-level modeling.

Design Engineer: 
	Harold A. Perez
	
	Date:
	5 May, 2026
==========================================================================

==========================================================================
*/

module half_adder(carry, sum, A, B);

	input A;
	input B;
	output reg sum;
	output reg carry;
	
	always @(A,B)begin
	
		case({A,B})
			2'b00: {carry, sum} = 2'b00;
			2'b01: {carry,sum} = 2'b01;
			2'b10: {carry,sum} = 2'b01;	
			2'b11: {carry,sum} = 2'b10;
			default: {carry,sum} = 2'b00;
		endcase
		end
	
endmodule