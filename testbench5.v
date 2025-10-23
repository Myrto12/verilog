module testbench5;
reg  A,B,C,D;
wire a,b,c,d,e,f,g;

encoder_4_to_16 test( .A(A), .B(B), .C(C), .D(D), .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g));
integer i;

initial begin
$display("A B C D | a b c d e f g");
$monitor("%b %b %b %b | %b %b %b %b %b %b %b",A,B,C,D,a,b,c,d,e,f,g);

for(i=0;i<16;i=i+1)begin
	{A,B,C,D}=i;
	#10;
end
end
endmodule
