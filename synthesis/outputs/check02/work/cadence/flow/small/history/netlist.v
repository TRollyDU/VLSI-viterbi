module history (
	clk, shift_ck, shift_east_ck, 
	load, 
	update, 
	data_i, 
	decisions_i, 
	pair_bits_o, 
	decision_s0, 
	decision_s1, 
	decision_s2, 
	decision_s3);
   input clk, shift_ck, shift_east_ck;
   input load;
   input update;
   input [11:0] data_i;
   input [3:0] decisions_i;
   output [1:0] pair_bits_o;
   output [5:0] decision_s0;
   output [5:0] decision_s1;
   output [5:0] decision_s2;
   output [5:0] decision_s3;

   // Internal wires
   wire FE_OFN0_n_33;
   wire UNCONNECTED;
   wire UNCONNECTED0;
   wire UNCONNECTED1;
   wire UNCONNECTED2;
   wire UNCONNECTED3;
   wire UNCONNECTED4;
   wire UNCONNECTED5;
   wire UNCONNECTED6;
   wire UNCONNECTED7;
   wire UNCONNECTED8;
   wire UNCONNECTED9;
   wire UNCONNECTED10;
   wire UNCONNECTED11;
   wire UNCONNECTED12;
   wire UNCONNECTED13;
   wire UNCONNECTED14;
   wire UNCONNECTED15;
   wire UNCONNECTED16;
   wire UNCONNECTED17;
   wire UNCONNECTED18;
   wire UNCONNECTED19;
   wire UNCONNECTED20;
   wire UNCONNECTED21;
   wire UNCONNECTED22;
   wire n_0;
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
   wire n_30;
   wire n_31;
   wire n_32;
   wire n_33;
   wire n_34;
   wire n_35;
   wire n_36;
   wire n_37;
   wire n_38;

   assign pair_bits_o[1] = decision_s0[5];
   assign pair_bits_o[0] = decision_s1[5];

   // Module instantiations
   BUFX2 FE_OFC0_n_33 (
	.Y(FE_OFN0_n_33),
	.A(n_33));
   DFFX1 \decision_s0_reg[0]  (
	.Q(decision_s0[0]),
	.QN(UNCONNECTED),
	.CK(clk),
	.D(n_37));
   DFFX1 \decision_s1_reg[0]  (
	.Q(decision_s1[0]),
	.QN(UNCONNECTED0),
	.CK(clk),
	.D(n_38));
   DFFX1 \decision_s0_reg[4]  (
	.Q(decision_s0[4]),
	.QN(UNCONNECTED1),
	.CK(clk),
	.D(n_30));
   DFFX1 \decision_s0_reg[3]  (
	.Q(decision_s0[3]),
	.QN(UNCONNECTED2),
	.CK(clk),
	.D(n_31));
   DFFX1 \decision_s0_reg[2]  (
	.Q(decision_s0[2]),
	.QN(UNCONNECTED3),
	.CK(clk),
	.D(n_24));
   DFFX1 \decision_s0_reg[5]  (
	.Q(decision_s0[5]),
	.QN(UNCONNECTED4),
	.CK(clk),
	.D(n_32));
   DFFX1 \decision_s1_reg[1]  (
	.Q(decision_s1[1]),
	.QN(UNCONNECTED5),
	.CK(clk),
	.D(n_29));
   DFFX1 \decision_s1_reg[3]  (
	.Q(decision_s1[3]),
	.QN(UNCONNECTED6),
	.CK(clk),
	.D(n_26));
   DFFX1 \decision_s1_reg[2]  (
	.Q(decision_s1[2]),
	.QN(UNCONNECTED7),
	.CK(clk),
	.D(n_28));
   DFFX1 \decision_s0_reg[1]  (
	.Q(decision_s0[1]),
	.QN(UNCONNECTED8),
	.CK(clk),
	.D(n_27));
   DFFX1 \decision_s1_reg[4]  (
	.Q(decision_s1[4]),
	.QN(UNCONNECTED9),
	.CK(clk),
	.D(n_25));
   DFFX1 \decision_s1_reg[5]  (
	.Q(decision_s1[5]),
	.QN(UNCONNECTED10),
	.CK(clk),
	.D(n_23));
   CLKINVX1 g568 (
	.Y(n_38),
	.A(n_36));
   CLKINVX1 g582 (
	.Y(n_37),
	.A(n_35));
   AOI222X1 g574__2398 (
	.Y(n_36),
	.A0(data_i[0]),
	.A1(load),
	.B0(decisions_i[1]),
	.B1(n_34),
	.C0(FE_OFN0_n_33),
	.C1(decision_s1[0]));
   AOI222X1 g588__5107 (
	.Y(n_35),
	.A0(data_i[1]),
	.A1(load),
	.B0(decisions_i[0]),
	.B1(n_34),
	.C0(FE_OFN0_n_33),
	.C1(decision_s0[0]));
   INVX1 g567 (
	.Y(n_32),
	.A(n_20));
   INVX1 g565 (
	.Y(n_31),
	.A(n_16));
   INVX1 g566 (
	.Y(n_30),
	.A(n_17));
   INVX1 g569 (
	.Y(n_29),
	.A(n_18));
   INVX1 g570 (
	.Y(n_28),
	.A(n_15));
   INVX1 g577 (
	.Y(n_27),
	.A(n_14));
   INVX1 g578 (
	.Y(n_26),
	.A(n_13));
   INVX1 g579 (
	.Y(n_25),
	.A(n_21));
   INVX1 g580 (
	.Y(n_24),
	.A(n_22));
   INVX1 g581 (
	.Y(n_23),
	.A(n_19));
   AOI222X1 g586__6260 (
	.Y(n_22),
	.A0(FE_OFN0_n_33),
	.A1(decision_s0[2]),
	.B0(load),
	.B1(data_i[5]),
	.C0(n_34),
	.C1(decision_s0[1]));
   AOI222X1 g585__4319 (
	.Y(n_21),
	.A0(FE_OFN0_n_33),
	.A1(decision_s1[4]),
	.B0(load),
	.B1(data_i[8]),
	.C0(n_34),
	.C1(decision_s1[3]));
   AOI222X1 g573__8428 (
	.Y(n_20),
	.A0(n_34),
	.A1(decision_s0[4]),
	.B0(FE_OFN0_n_33),
	.B1(decision_s0[5]),
	.C0(load),
	.C1(data_i[11]));
   AOI222X1 g587__5526 (
	.Y(n_19),
	.A0(n_34),
	.A1(decision_s1[4]),
	.B0(FE_OFN0_n_33),
	.B1(decision_s1[5]),
	.C0(load),
	.C1(data_i[10]));
   AOI222X1 g575__6783 (
	.Y(n_18),
	.A0(FE_OFN0_n_33),
	.A1(decision_s1[1]),
	.B0(load),
	.B1(data_i[2]),
	.C0(n_34),
	.C1(decision_s1[0]));
   AOI222X1 g572__3680 (
	.Y(n_17),
	.A0(FE_OFN0_n_33),
	.A1(decision_s0[4]),
	.B0(load),
	.B1(data_i[9]),
	.C0(n_34),
	.C1(decision_s0[3]));
   AOI222X1 g571__1617 (
	.Y(n_16),
	.A0(FE_OFN0_n_33),
	.A1(decision_s0[3]),
	.B0(load),
	.B1(data_i[7]),
	.C0(n_34),
	.C1(decision_s0[2]));
   AOI222X1 g576__2802 (
	.Y(n_15),
	.A0(FE_OFN0_n_33),
	.A1(decision_s1[2]),
	.B0(load),
	.B1(data_i[4]),
	.C0(n_34),
	.C1(decision_s1[1]));
   AOI222X1 g583__1705 (
	.Y(n_14),
	.A0(FE_OFN0_n_33),
	.A1(decision_s0[1]),
	.B0(load),
	.B1(data_i[3]),
	.C0(n_34),
	.C1(decision_s0[0]));
   AOI222X1 g584__5122 (
	.Y(n_13),
	.A0(FE_OFN0_n_33),
	.A1(decision_s1[3]),
	.B0(load),
	.B1(data_i[6]),
	.C0(n_34),
	.C1(decision_s1[2]));
   DFFX1 \decision_s2_reg[5]  (
	.Q(decision_s2[5]),
	.QN(UNCONNECTED11),
	.CK(shift_ck),
	.D(decision_s2[4]));
   DFFX1 \decision_s3_reg[4]  (
	.Q(decision_s3[4]),
	.QN(UNCONNECTED12),
	.CK(shift_east_ck),
	.D(decision_s3[3]));
   DFFX1 \decision_s3_reg[0]  (
	.Q(decision_s3[0]),
	.QN(UNCONNECTED13),
	.CK(shift_east_ck),
	.D(decisions_i[3]));
   DFFX1 \decision_s2_reg[3]  (
	.Q(decision_s2[3]),
	.QN(UNCONNECTED14),
	.CK(shift_ck),
	.D(decision_s2[2]));
   DFFX1 \decision_s2_reg[4]  (
	.Q(decision_s2[4]),
	.QN(UNCONNECTED15),
	.CK(shift_ck),
	.D(decision_s2[3]));
   DFFX1 \decision_s2_reg[2]  (
	.Q(decision_s2[2]),
	.QN(UNCONNECTED16),
	.CK(shift_ck),
	.D(decision_s2[1]));
   DFFX1 \decision_s3_reg[5]  (
	.Q(decision_s3[5]),
	.QN(UNCONNECTED17),
	.CK(shift_east_ck),
	.D(decision_s3[4]));
   DFFX1 \decision_s3_reg[1]  (
	.Q(decision_s3[1]),
	.QN(UNCONNECTED18),
	.CK(shift_east_ck),
	.D(decision_s3[0]));
   DFFX1 \decision_s3_reg[3]  (
	.Q(decision_s3[3]),
	.QN(UNCONNECTED19),
	.CK(shift_east_ck),
	.D(decision_s3[2]));
   DFFX1 \decision_s3_reg[2]  (
	.Q(decision_s3[2]),
	.QN(UNCONNECTED20),
	.CK(shift_east_ck),
	.D(decision_s3[1]));
   DFFX1 \decision_s2_reg[0]  (
	.Q(decision_s2[0]),
	.QN(UNCONNECTED21),
	.CK(shift_ck),
	.D(decisions_i[2]));
   DFFX1 \decision_s2_reg[1]  (
	.Q(decision_s2[1]),
	.QN(UNCONNECTED22),
	.CK(shift_ck),
	.D(decision_s2[0]));
   AND2X2 g614__7482 (
	.Y(n_34),
	.A(update),
	.B(n_0));
   NOR2X1 g613__7410 (
	.Y(n_33),
	.A(load),
	.B(update));
   INVX2 g615 (
	.Y(n_0),
	.A(load));
endmodule
