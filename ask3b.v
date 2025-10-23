module shifter_behavorial(X0,X1,X2,X3,S0,S1,Y0,Y1,Y2,Y3);
input X0,X1,X2,X3,S0,S1;
output reg Y0,Y1,Y2,Y3;

always@ (*) begin
case({S1,S0})
2'b00 : begin 
	Y0=X0;
	Y1=X1; 
	Y2=X2; 
	Y3=X3; 
	end
2'b01 : begin 
	Y0=X1;
	Y1=X2;
	Y2=X3;
	Y3=2'b0;
	end
2'b10 : begin
	Y0=2'b0;
	Y1=X0;
	Y2=X1;
	Y3=X2;
	end
2'b11 : begin
	Y0=X3;
	Y1=X2;
	Y2=X1;
	Y3=X0;
	end	
endcase
end
endmodule

