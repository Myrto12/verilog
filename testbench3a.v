module testbench3a;

reg A,B,C,D,S0,S1;
wire Y;

MUX_4x1 test( .A(A), .B(B), .C(C), .D(D), .S1(S1), .S0(S0), .Y(Y));
integer i,j;

initial begin
	$display("A B C D | S1 S0 | Y");
	$monitor("%b %b %b %b | %b  %b  | %b",A,B,C,D,S1,S0,Y);

	for(i=0;i<16;i=i+1)begin
	{A,B,C,D}=i;
	for(j=0;j<4;j=j+1)begin
	{S1,S0} =j;
	#10;
	end
	end

end

endmodule
	
	


