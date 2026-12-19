module bmu(clk, rst_n, frame_i, hit_i, parity_o, parity_n_o, rx_o);
  input clk, rst_n;
  input [13:0] frame_i;
  input [6:0] hit_i;
  output parity_o, parity_n_o, rx_o;
  wire clk, rst_n;
  wire [13:0] frame_i;
  wire [6:0] hit_i;
  wire parity_o, parity_n_o, rx_o;
  wire UNCONNECTED, UNCONNECTED0, n_0, n_1, n_2, n_3, n_4, n_5;
  wire n_6, n_7, n_8;
  DFFRX4 parity_o_reg(.RN (rst_n), .CK (clk), .D (n_8), .Q (parity_o),
       .QN (parity_n_o));
  XOR2X2 g464__2398(.A (n_7), .B (n_6), .Y (n_8));
  DFFRX1 rx_o_reg(.RN (rst_n), .CK (clk), .D (n_7), .Q (rx_o), .QN
       (UNCONNECTED0));
  NAND3X2 g467__5107(.A (n_0), .B (n_3), .C (n_5), .Y (n_7));
  NAND3X2 g466__6260(.A (n_2), .B (n_1), .C (n_4), .Y (n_6));
  AOI222X1 g468__4319(.A0 (frame_i[12]), .A1 (hit_i[0]), .B0
       (frame_i[2]), .B1 (hit_i[5]), .C0 (hit_i[2]), .C1 (frame_i[8]),
       .Y (n_5));
  AOI222X1 g469__8428(.A0 (frame_i[7]), .A1 (hit_i[3]), .B0
       (frame_i[5]), .B1 (hit_i[4]), .C0 (hit_i[0]), .C1 (frame_i[13]),
       .Y (n_4));
  AOI22X1 g470__5526(.A0 (frame_i[6]), .A1 (hit_i[3]), .B0 (hit_i[4]),
       .B1 (frame_i[4]), .Y (n_3));
  AOI22X1 g471__6783(.A0 (frame_i[9]), .A1 (hit_i[2]), .B0 (hit_i[6]),
       .B1 (frame_i[1]), .Y (n_2));
  AOI22X1 g472__3680(.A0 (frame_i[11]), .A1 (hit_i[1]), .B0 (hit_i[5]),
       .B1 (frame_i[3]), .Y (n_1));
  AOI22X1 g473__1617(.A0 (frame_i[10]), .A1 (hit_i[1]), .B0 (hit_i[6]),
       .B1 (frame_i[0]), .Y (n_0));
endmodule
