module BUFX8(Y,A);
output Y;
input A;
assign Y = A;
endmodule
module BUFX16(Y,A);
output Y;
input A;
assign Y = A;
endmodule
module OAI221X2(Y,A0,A1,B0,B1,C0);
output Y;
input A0;
input A1;
input B0;
input B1;
input C0;
assign Y = (~A0 & ~A1) | (~B0 & ~B1) | (~C0);
endmodule
module OAI21X2(Y,A0,A1,B0);
output Y;
input A0;
input A1;
input B0;
assign Y = (~A0 & ~A1) | (~B0);
endmodule
module BUFX4(Y,A);
output Y;
input A;
assign Y = A;
endmodule
