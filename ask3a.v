module MUX_4x1(A,B,C,D,S1,S0,Y);
input A,B,C,D,S0,S1;
output reg Y;

always @(*) begin
case({S1,S0}) 
2'b00 : Y=D;
2'b01 : Y=C;
2'b10 : Y=B;
2'b11 : Y=A;
endcase
end
endmodule
