module acs_pmu(clk, rst_n, seed_i, prefix_i, parity_i, parity_n_i, rx_i, a_o, c_o,
     q_o, u_o, v_o, flip_o);
  input clk, rst_n, seed_i, parity_i, parity_n_i, rx_i;
  input [1:0] prefix_i;
  output [1:0] a_o, c_o, u_o, v_o;
  output q_o, flip_o;
  wire clk, rst_n, seed_i, parity_i, parity_n_i, rx_i;
  wire [1:0] prefix_i;
  wire [1:0] a_o, c_o, u_o, v_o;
  wire q_o, flip_o;
  wire [1:0] b;
  wire UNCONNECTED, UNCONNECTED0, UNCONNECTED1, UNCONNECTED2,
       UNCONNECTED3, UNCONNECTED4, n_0, n_1;
  wire n_2, n_3, n_7, n_8, n_9, n_10, n_12, n_13;
  wire n_14, n_15, n_16, n_17, n_19, n_20, n_21, n_22;
  wire n_23, n_24, n_25, n_26, n_27, n_28, n_29, n_30;
  wire n_31, n_32, n_33;
  DFFRX1 \b_reg[1] (.RN (rst_n), .CK (clk), .D (n_32), .Q (b[1]), .QN
       (UNCONNECTED));
  DFFRX1 \a_o_reg[1] (.RN (rst_n), .CK (clk), .D (n_33), .Q (a_o[1]),
       .QN (UNCONNECTED0));
  DFFRX1 \b_reg[0] (.RN (rst_n), .CK (clk), .D (n_27), .Q (b[0]), .QN
       (UNCONNECTED1));
  DFFRX1 \a_o_reg[0] (.RN (rst_n), .CK (clk), .D (n_26), .Q (a_o[0]),
       .QN (UNCONNECTED2));
  OAI221X1 g919__2398(.A0 (n_31), .A1 (n_28), .B0 (n_29), .B1 (n_30),
       .C0 (n_2), .Y (n_33));
  OAI222X1 g920__5107(.A0 (n_31), .A1 (n_30), .B0 (n_29), .B1 (n_28),
       .C0 (n_8), .C1 (n_0), .Y (n_32));
  OAI22X1 g921__6260(.A0 (n_31), .A1 (n_24), .B0 (n_29), .B1 (n_25), .Y
       (n_27));
  OAI22X1 g922__4319(.A0 (n_31), .A1 (n_25), .B0 (n_29), .B1 (n_24), .Y
       (n_26));
  AOI22X1 g926__8428(.A0 (n_23), .A1 (n_21), .B0 (rx_i), .B1 (n_20), .Y
       (n_25));
  AOI21X1 g923__5526(.A0 (rx_i), .A1 (n_22), .B0 (n_14), .Y (n_28));
  AOI21X1 g924__6783(.A0 (n_23), .A1 (n_22), .B0 (n_15), .Y (n_30));
  AOI22X1 g925__3680(.A0 (rx_i), .A1 (n_21), .B0 (n_23), .B1 (n_20), .Y
       (n_24));
  DFFRX1 \c_o_reg[0] (.RN (rst_n), .CK (clk), .D (n_19), .Q (c_o[0]),
       .QN (UNCONNECTED3));
  AOI211X1 g930__1617(.A0 (c_o[1]), .A1 (v_o[1]), .B0 (seed_i), .C0
       (n_17), .Y (n_19));
  AOI21X1 g928__2802(.A0 (c_o[0]), .A1 (n_17), .B0 (n_16), .Y (n_22));
  OAI22X1 g931__1705(.A0 (n_9), .A1 (n_17), .B0 (n_16), .B1 (n_12), .Y
       (n_20));
  NOR3X1 g934__5122(.A (n_23), .B (n_13), .C (n_17), .Y (n_15));
  NOR3X1 g935__8246(.A (rx_i), .B (n_13), .C (n_17), .Y (n_14));
  OAI21X1 g932__7098(.A0 (n_12), .A1 (n_17), .B0 (n_13), .Y (n_21));
  DFFRX1 \c_o_reg[1] (.RN (rst_n), .CK (clk), .D (n_10), .Q (c_o[1]),
       .QN (n_16));
  CLKXOR2X1 g937__6131(.A (q_o), .B (rx_i), .Y (flip_o));
  OAI21X1 g933__1881(.A0 (n_9), .A1 (n_7), .B0 (n_8), .Y (n_10));
  OR2X1 g940__5115(.A (seed_i), .B (q_o), .Y (n_31));
  NAND2X1 g938__7482(.A (n_8), .B (q_o), .Y (n_29));
  AOI21X2 g936__4733(.A0 (n_12), .A1 (n_13), .B0 (n_9), .Y (n_17));
  NOR2X1 g939__6161(.A (v_o[0]), .B (v_o[1]), .Y (n_7));
  DFFRX1 q_o_reg(.RN (rst_n), .CK (clk), .D (n_1), .Q (q_o), .QN
       (UNCONNECTED4));
  CLKINVX1 g944(.A (n_12), .Y (u_o[0]));
  CLKINVX1 g945(.A (n_13), .Y (u_o[1]));
  AOI22X2 g947__9315(.A0 (parity_n_i), .A1 (a_o[0]), .B0 (parity_i), .B1
       (b[0]), .Y (n_12));
  AOI22X2 g948__9945(.A0 (parity_n_i), .A1 (a_o[1]), .B0 (parity_i), .B1
       (b[1]), .Y (n_13));
  NAND3X1 g941__2883(.A (seed_i), .B (prefix_i[1]), .C (prefix_i[0]),
       .Y (n_2));
  MX2X1 g942__2346(.A (b[0]), .B (a_o[0]), .S0 (parity_i), .Y (v_o[0]));
  NOR2X1 g949__1666(.A (seed_i), .B (parity_n_i), .Y (n_1));
  MX2X1 g946__7410(.A (b[1]), .B (a_o[1]), .S0 (parity_i), .Y (v_o[1]));
  OR2X2 g950__6417(.A (prefix_i[0]), .B (prefix_i[1]), .Y (n_0));
  NOR2X1 g951__5477(.A (c_o[0]), .B (c_o[1]), .Y (n_9));
  CLKINVX1 g953(.A (seed_i), .Y (n_8));

  CLKINVX1 g955(.A (rx_i), .Y (n_23));
endmodule
