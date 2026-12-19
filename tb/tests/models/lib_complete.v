module AND2X1(Y,A,B);
output Y;
input A;
input B;
assign Y = (A & B);
endmodule
module AND2X2(Y,A,B);
output Y;
input A;
input B;
assign Y = (A & B);
endmodule
module AND3X2(Y,A,B,C);
output Y;
input A;
input B;
input C;
assign Y = (A & B & C);
endmodule
module AOI211X1(Y,A0,A1,B0,C0);
output Y;
input A0;
input A1;
input B0;
input C0;
assign Y = (~A0 & ~B0 & ~C0) | (~A1 & ~B0 & ~C0);
endmodule
module AOI21X1(Y,A0,A1,B0);
output Y;
input A0;
input A1;
input B0;
assign Y = (~A0 & ~B0) | (~A1 & ~B0);
endmodule
module AOI221X1(Y,A0,A1,B0,B1,C0);
output Y;
input A0;
input A1;
input B0;
input B1;
input C0;
assign Y = (~A0 & ~B0 & ~C0) | (~A0 & ~B1 & ~C0) | (~A1 & ~B0 & ~C0) | (~A1 & ~B1 & ~C0);
endmodule
module AOI222X1(Y,A0,A1,B0,B1,C0,C1);
output Y;
input A0;
input A1;
input B0;
input B1;
input C0;
input C1;
assign Y = (~A0 & ~B0 & ~C0) | (~A0 & ~B0 & ~C1) | (~A0 & ~B1 & ~C0) | (~A0 & ~B1 & ~C1) | (~A1 & ~B0 & ~C0) | (~A1 & ~B0 & ~C1) | (~A1 & ~B1 & ~C0) | (~A1 & ~B1 & ~C1);
endmodule
module AOI22X1(Y,A0,A1,B0,B1);
output Y;
input A0;
input A1;
input B0;
input B1;
assign Y = (~A0 & ~B0) | (~A0 & ~B1) | (~A1 & ~B0) | (~A1 & ~B1);
endmodule
module BUFX2(Y,A);
output Y;
input A;
assign Y = A;
endmodule
module CLKAND2X2(Y,A,B);
output Y;
input A;
input B;
assign Y = (A & B);
endmodule
module CLKBUFX4(Y,A);
output Y;
input A;
assign Y = A;
endmodule
module CLKBUFX8(Y,A);
output Y;
input A;
assign Y = A;
endmodule
module CLKINVX1(Y,A);
output Y;
input A;
assign Y = ~A;
endmodule
module CLKINVX2(Y,A);
output Y;
input A;
assign Y = ~A;
endmodule
module CLKMX2X2(Y,A,B,S0);
output Y;
input A;
input B;
input S0;
assign Y = (A & ~S0) | (B & S0);
endmodule
module DFFRX1(Q,QN,CK,D,RN);
output Q;
output QN;
input CK;
input D;
input RN;
reg IQ;
wire IQN = ~IQ;
always @(posedge CK or negedge RN) begin if (~RN) IQ <= 1'b0; else IQ <= D; end
assign Q = IQ;
assign QN = IQN;
endmodule
module DFFX1(Q,QN,CK,D);
output Q;
output QN;
input CK;
input D;
reg IQ;
wire IQN = ~IQ;
always @(posedge CK) begin IQ <= D; end
assign Q = IQ;
assign QN = IQN;
endmodule
module INVX1(Y,A);
output Y;
input A;
assign Y = ~A;
endmodule
module INVX2(Y,A);
output Y;
input A;
assign Y = ~A;
endmodule
module MX2X1(Y,A,B,S0);
output Y;
input A;
input B;
input S0;
assign Y = (A & ~S0) | (B & S0);
endmodule
module MX4X1(Y,A,B,C,D,S0,S1);
output Y;
input A;
input B;
input C;
input D;
input S0;
input S1;
assign Y = (A & ~S0 & ~S1) | (B & S0 & ~S1) | (C & ~S0 & S1) | (D & S0 & S1);
endmodule
module NAND2X1(Y,A,B);
output Y;
input A;
input B;
assign Y = (~A) | (~B);
endmodule
module NAND3X1(Y,A,B,C);
output Y;
input A;
input B;
input C;
assign Y = (~A) | (~B) | (~C);
endmodule
module NOR2X1(Y,A,B);
output Y;
input A;
input B;
assign Y = (~A & ~B);
endmodule
module NOR2X2(Y,A,B);
output Y;
input A;
input B;
assign Y = (~A & ~B);
endmodule
module NOR3X1(Y,A,B,C);
output Y;
input A;
input B;
input C;
assign Y = (~A & ~B & ~C);
endmodule
module NOR4X2(Y,A,B,C,D);
output Y;
input A;
input B;
input C;
input D;
assign Y = (~A & ~B & ~C & ~D);
endmodule
module OAI211X1(Y,A0,A1,B0,C0);
output Y;
input A0;
input A1;
input B0;
input C0;
assign Y = (~A0 & ~A1) | (~B0) | (~C0);
endmodule
module OAI21X1(Y,A0,A1,B0);
output Y;
input A0;
input A1;
input B0;
assign Y = (~A0 & ~A1) | (~B0);
endmodule
module OAI221X1(Y,A0,A1,B0,B1,C0);
output Y;
input A0;
input A1;
input B0;
input B1;
input C0;
assign Y = (~A0 & ~A1) | (~B0 & ~B1) | (~C0);
endmodule
module OAI22X1(Y,A0,A1,B0,B1);
output Y;
input A0;
input A1;
input B0;
input B1;
assign Y = (~A0 & ~A1) | (~B0 & ~B1);
endmodule
module OR2X1(Y,A,B);
output Y;
input A;
input B;
assign Y = (A) | (B);
endmodule
module ANTENNA(A,VDD,VSS); input A,VDD,VSS; endmodule
