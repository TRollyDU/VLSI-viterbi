module decision(a_i, c_i, u_i, v_i, target_i, q_i, flip_i, parity_i,
     winner_o, survivor_o);
  input [1:0] a_i, c_i, u_i, v_i, target_i;
  input q_i, flip_i, parity_i;
  output [1:0] winner_o;
  output survivor_o;
  wire [1:0] a_i, c_i, u_i, v_i, target_i;
  wire q_i, flip_i, parity_i;
  wire [1:0] winner_o;
  wire survivor_o;
  wire n_0, n_1, n_2, n_3, n_4, n_5, n_6, n_7;
  wire n_9, n_10, n_11, n_12, n_13, n_14, n_15, n_16;
  wire n_17, n_18, n_20, n_21, n_22, n_23, n_24;
  OAI221X1 g681__2398(.A0 (n_13), .A1 (n_22), .B0 (n_5), .B1 (n_24),
       .C0 (n_23), .Y (survivor_o));
  AOI221X1 g683__5107(.A0 (v_i[0]), .A1 (n_10), .B0 (q_i), .B1 (n_21),
       .C0 (n_2), .Y (n_24));
  OAI21X1 g682__6260(.A0 (n_20), .A1 (n_15), .B0 (q_i), .Y (n_23));
  AOI21X1 g684__4319(.A0 (u_i[1]), .A1 (n_17), .B0 (n_18), .Y (n_22));
  OAI22X1 g687__8428(.A0 (v_i[1]), .A1 (n_9), .B0 (c_i[0]), .B1 (n_6),
       .Y (n_21));
  NOR2X1 g689__5526(.A (c_i[0]), .B (n_12), .Y (n_20));
  OAI22X1 g688__6783(.A0 (n_7), .A1 (n_16), .B0 (n_1), .B1 (n_14), .Y
       (winner_o[0]));
  NOR3X1 g686__3680(.A (q_i), .B (n_4), .C (n_11), .Y (n_18));
  NOR2X1 g690__1617(.A (u_i[0]), .B (n_16), .Y (n_17));
  AOI211X1 g685__2802(.A0 (u_i[1]), .A1 (n_14), .B0 (n_3), .C0 (n_13),
       .Y (n_15));
  CLKINVX1 g691(.A (n_11), .Y (n_12));
  CLKINVX1 g692(.A (n_16), .Y (n_10));
  AOI21X1 g699__1705(.A0 (c_i[0]), .A1 (n_0), .B0 (c_i[1]), .Y (n_9));
  NOR2X1 g693__5122(.A (n_7), .B (n_14), .Y (winner_o[1]));
  NOR3X1 g694__8246(.A (u_i[1]), .B (u_i[0]), .C (n_6), .Y (n_11));
  CLKINVX1 g697(.A (n_13), .Y (n_5));
  CLKINVX1 g696(.A (n_3), .Y (n_4));
  AND3X2 g698__7098(.A (v_i[1]), .B (n_1), .C (n_6), .Y (n_2));
  NAND2X1 g695__6131(.A (n_1), .B (n_14), .Y (n_16));
  CLKXOR2X1 g700__1881(.A (target_i[1]), .B (flip_i), .Y (n_3));
  CLKXOR2X1 g701__5115(.A (target_i[0]), .B (parity_i), .Y (n_13));
  NOR2X1 g702__7482(.A (a_i[1]), .B (a_i[0]), .Y (n_7));
  NOR2X1 g703__4733(.A (c_i[1]), .B (c_i[0]), .Y (n_14));
  CLKINVX1 g704(.A (v_i[0]), .Y (n_0));
  CLKINVX1 g705(.A (c_i[1]), .Y (n_6));
  CLKINVX1 g706(.A (q_i), .Y (n_1));
endmodule
