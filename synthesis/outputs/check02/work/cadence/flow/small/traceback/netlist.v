module traceback (
	clk, result_west_ck, 
	rst_n, 
	finish_i, 
	winner_i, 
	history_s0_i, 
	history_s1_i, 
	history_s2_i, 
	history_s3_i, 
	result_o);
   input clk, result_west_ck;
   input rst_n;
   input finish_i;
   input [1:0] winner_i;
   input [5:0] history_s0_i;
   input [5:0] history_s1_i;
   input [5:0] history_s2_i;
   input [5:0] history_s3_i;
   output [7:0] result_o;

   // Internal wires
   wire UNCONNECTED;
   wire UNCONNECTED0;
   wire UNCONNECTED1;
   wire UNCONNECTED2;
   wire UNCONNECTED3;
   wire UNCONNECTED4;
   wire UNCONNECTED5;
   wire UNCONNECTED6;
   wire n_0;
   wire n_1;
   wire n_2;
   wire n_3;
   wire n_4;
   wire n_5;
   wire n_6;
   wire n_7;
   wire n_8;
   wire n_9;
   wire n_10;
   wire n_11;
   wire n_12;
   wire n_13;
   wire n_14;
   wire n_15;
   wire n_16;
   wire n_17;
   wire n_18;
   wire n_19;
   wire n_20;
   wire n_21;
   wire n_22;
   wire n_23;
   wire n_24;
   wire n_25;
   wire n_26;
   wire n_27;
   wire n_28;
   wire n_29;

   // Module instantiations
   DFFX1 \result_o_reg[7]  (
	.Q(result_o[7]),
	.QN(UNCONNECTED),
	.CK(result_west_ck),
	.D(n_29));
   NOR2X1 g701__2398 (
	.Y(n_29),
	.A(n_8),
	.B(n_28));
   DFFX1 \result_o_reg[6]  (
	.Q(result_o[6]),
	.QN(UNCONNECTED0),
	.CK(result_west_ck),
	.D(n_27));
   AOI22X1 g702__5107 (
	.Y(n_28),
	.A0(finish_i),
	.A1(n_25),
	.B0(n_5),
	.B1(result_o[7]));
   CLKINVX1 g704 (
	.Y(n_27),
	.A(n_26));
   AOI22X1 g705__6260 (
	.Y(n_26),
	.A0(n_22),
	.A1(n_19),
	.B0(n_20),
	.B1(result_o[6]));
   DFFX1 \result_o_reg[5]  (
	.Q(result_o[5]),
	.QN(UNCONNECTED1),
	.CK(clk),
	.D(n_24));
   MX4X1 g706__4319 (
	.Y(n_25),
	.A(n_1),
	.B(n_2),
	.C(n_3),
	.D(n_0),
	.S0(n_21),
	.S1(n_18));
   CLKINVX1 g708 (
	.Y(n_24),
	.A(n_23));
   AOI22X1 g709__8428 (
	.Y(n_23),
	.A0(n_22),
	.A1(n_21),
	.B0(n_20),
	.B1(result_o[5]));
   MX4X1 g710__5526 (
	.Y(n_19),
	.A(history_s0_i[4]),
	.B(history_s2_i[4]),
	.C(history_s1_i[4]),
	.D(history_s3_i[4]),
	.S0(n_18),
	.S1(n_21));
   DFFX1 \result_o_reg[4]  (
	.Q(result_o[4]),
	.QN(UNCONNECTED2),
	.CK(clk),
	.D(n_17));
   CLKINVX1 g712 (
	.Y(n_17),
	.A(n_16));
   AOI22X1 g713__6783 (
	.Y(n_16),
	.A0(n_22),
	.A1(n_18),
	.B0(n_20),
	.B1(result_o[4]));
   DFFX1 \result_o_reg[3]  (
	.Q(result_o[3]),
	.QN(UNCONNECTED3),
	.CK(clk),
	.D(n_15));
   MX4X1 g714__3680 (
	.Y(n_21),
	.A(history_s0_i[3]),
	.B(history_s2_i[3]),
	.C(history_s1_i[3]),
	.D(history_s3_i[3]),
	.S0(n_13),
	.S1(n_18));
   CLKINVX1 g716 (
	.Y(n_15),
	.A(n_14));
   AOI22X1 g717__1617 (
	.Y(n_14),
	.A0(n_22),
	.A1(n_13),
	.B0(n_20),
	.B1(result_o[3]));
   DFFX1 \result_o_reg[2]  (
	.Q(result_o[2]),
	.QN(UNCONNECTED4),
	.CK(clk),
	.D(n_12));
   MX4X1 g718__2802 (
	.Y(n_18),
	.A(history_s0_i[2]),
	.B(history_s2_i[2]),
	.C(history_s1_i[2]),
	.D(history_s3_i[2]),
	.S0(n_10),
	.S1(n_13));
   CLKINVX1 g720 (
	.Y(n_12),
	.A(n_11));
   AOI22X1 g721__1705 (
	.Y(n_11),
	.A0(n_22),
	.A1(n_10),
	.B0(n_20),
	.B1(result_o[2]));
   MX4X1 g722__5122 (
	.Y(n_13),
	.A(history_s0_i[1]),
	.B(history_s2_i[1]),
	.C(history_s1_i[1]),
	.D(history_s3_i[1]),
	.S0(winner_i[0]),
	.S1(n_10));
   DFFX1 \result_o_reg[0]  (
	.Q(result_o[0]),
	.QN(UNCONNECTED5),
	.CK(result_west_ck),
	.D(n_9));
   DFFX1 \result_o_reg[1]  (
	.Q(result_o[1]),
	.QN(UNCONNECTED6),
	.CK(result_west_ck),
	.D(n_7));
   NOR2X1 g726__8246 (
	.Y(n_9),
	.A(n_8),
	.B(n_6));
   NOR2X1 g727__7098 (
	.Y(n_7),
	.A(n_8),
	.B(n_4));
   MX4X1 g725__6131 (
	.Y(n_10),
	.A(history_s0_i[0]),
	.B(history_s2_i[0]),
	.C(history_s1_i[0]),
	.D(history_s3_i[0]),
	.S0(winner_i[1]),
	.S1(winner_i[0]));
   AOI22X1 g728__1881 (
	.Y(n_6),
	.A0(n_5),
	.A1(result_o[0]),
	.B0(winner_i[1]),
	.B1(finish_i));
   AOI22X1 g729__5115 (
	.Y(n_4),
	.A0(n_5),
	.A1(result_o[1]),
	.B0(winner_i[0]),
	.B1(finish_i));
   MX2X1 g730__7482 (
	.Y(n_3),
	.A(history_s0_i[5]),
	.B(history_s1_i[5]),
	.S0(history_s2_i[4]));
   MX2X1 g731__4733 (
	.Y(n_2),
	.A(history_s2_i[5]),
	.B(history_s3_i[5]),
	.S0(history_s1_i[4]));
   MX2X1 g732__6161 (
	.Y(n_1),
	.A(history_s0_i[5]),
	.B(history_s1_i[5]),
	.S0(history_s0_i[4]));
   MX2X1 g733__9315 (
	.Y(n_0),
	.A(history_s2_i[5]),
	.B(history_s3_i[5]),
	.S0(history_s3_i[4]));
   NOR2X1 g735__9945 (
	.Y(n_22),
	.A(n_8),
	.B(n_5));
   NOR2X1 g734__2883 (
	.Y(n_20),
	.A(finish_i),
	.B(n_8));
   CLKINVX2 g737 (
	.Y(n_5),
	.A(finish_i));
   CLKINVX2 g736 (
	.Y(n_8),
	.A(rst_n));
endmodule
