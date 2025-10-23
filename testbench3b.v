module testbench3b;
reg X0,X1,X2,X3,S0,S1;
wire Y0,Y1,Y2,Y3;

shifter_structural test( .X0(X0), .X1(X1), .X2(X2), .X3(X3), .S1(S1), .S0(S0), .Y0(Y0), .Y1(Y1), .Y2(Y2), .Y3(Y3));
integer i;

initial begin 
$display("X3 X2 X1 X0 |  S1  S0  | Y3 Y2 Y1 Y0");
$monitor("%b  %b  %b  %b  |  %b   %b   |  %b  %b  %b  %b",X3,X2,X1,X0,S1,S0,Y3,Y2,Y1,Y0);
{X3,X2,X1,X0} = 4'b1010;
	for(i=0;i<4;i=i+1)begin
	{S1,S0}=i;
	#10;
	end
end
endmodule
