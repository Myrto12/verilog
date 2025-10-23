module shifter_structural(X0,X1,X2,X3,S0,S1,Y0,Y1,Y2,Y3);
input X0,X1,X2,X3,S0,S1;
output Y0,Y1,Y2,Y3;

MUX_4x1 digit0(X3,1'b0,X1,X0,S1,S0,Y0);
MUX_4x1 digit1(X2,X0,X2,X1,S1,S0,Y1);
MUX_4x1 digit2(X1,X1,X3,X2,S1,S0,Y2);
MUX_4x1 digit3(X0,X2,1'b0,X3,S1,S0,Y3);

endmodule
