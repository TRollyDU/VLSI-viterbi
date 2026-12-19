// Functional models from SCL9T Liberty equations. No timing arcs.
module ADDHX1(output CO,S,input A,B);
  assign CO=A & B;
  assign S=(A & ~B) | (~A & B);
endmodule
module OR3X1(output Y,input A,B,C);
  assign Y=A | B | C;
endmodule
module CLKBUFX2(output Y,input A);
  assign Y=A;
endmodule
module NOR3X2(output Y,input A,B,C); assign Y=~(A|B|C); endmodule
module AOI21X2(output Y,input A0,A1,B0); assign Y=~((A0&A1)|B0); endmodule
module CLKINVX4(output Y,input A); assign Y=~A; endmodule
