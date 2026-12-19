module re_bank(clk, rst_n, synced_i, gate_i, load_i, win_i, winner_i, survivor_i,
     trace_o);
  input clk, rst_n, synced_i, gate_i, load_i, win_i, survivor_i;
  input [1:0] winner_i;
  output [7:0] trace_o;
  wire clk, rst_n, synced_i, gate_i, load_i, win_i, survivor_i;
  wire [1:0] winner_i;
  wire [7:0] trace_o;
  wire UNCONNECTED, UNCONNECTED0, UNCONNECTED1, UNCONNECTED2,
       UNCONNECTED3, UNCONNECTED4, UNCONNECTED5, UNCONNECTED6;
  wire n_0, n_1, n_2, n_3, n_4, n_5, n_6, n_7;
  wire n_8, shift_clk;
  wire reset_local;
  AND2X2 rst_local(.A(rst_n),.B(synced_i),.Y(reset_local));
  ICGX4 u_shift(.E (gate_i), .CK (clk), .ECK (shift_clk));
  DFFRX1 \trace_o_reg[0] (.RN (reset_local), .CK (shift_clk), .D (n_8), .Q
       (trace_o[0]), .QN (UNCONNECTED));
  CLKAND2X2 g184__2398(.A (n_0), .B (trace_o[1]), .Y (n_8));
  DFFRX1 \trace_o_reg[1] (.RN (reset_local), .CK (shift_clk), .D (n_7), .Q
       (trace_o[1]), .QN (UNCONNECTED0));
  CLKAND2X2 g186__5107(.A (n_0), .B (trace_o[2]), .Y (n_7));
  DFFRX1 \trace_o_reg[2] (.RN (reset_local), .CK (shift_clk), .D (n_6), .Q
       (trace_o[2]), .QN (UNCONNECTED1));
  CLKAND2X2 g188__6260(.A (n_0), .B (trace_o[3]), .Y (n_6));
  DFFRX1 \trace_o_reg[3] (.RN (reset_local), .CK (shift_clk), .D (n_5), .Q
       (trace_o[3]), .QN (UNCONNECTED2));
  CLKAND2X2 g190__4319(.A (n_0), .B (trace_o[4]), .Y (n_5));
  DFFRX1 \trace_o_reg[4] (.RN (reset_local), .CK (shift_clk), .D (n_4), .Q
       (trace_o[4]), .QN (UNCONNECTED3));
  CLKAND2X2 g192__8428(.A (n_0), .B (trace_o[5]), .Y (n_4));
  DFFRX1 \trace_o_reg[5] (.RN (reset_local), .CK (shift_clk), .D (n_3), .Q
       (trace_o[5]), .QN (UNCONNECTED4));
  MX2X1 g194__5526(.A (win_i), .B (trace_o[6]), .S0 (n_0), .Y (n_3));
  DFFRX1 \trace_o_reg[6] (.RN (reset_local), .CK (shift_clk), .D (n_2), .Q
       (trace_o[6]), .QN (UNCONNECTED5));
  MX2X1 g196__6783(.A (winner_i[1]), .B (trace_o[7]), .S0 (n_0), .Y
       (n_2));
  DFFRX1 \trace_o_reg[7] (.RN (reset_local), .CK (shift_clk), .D (n_1), .Q
       (trace_o[7]), .QN (UNCONNECTED6));
  MX2X1 g198__3680(.A (survivor_i), .B (winner_i[0]), .S0 (load_i), .Y
       (n_1));
  INVX2 g199(.A (load_i), .Y (n_0));
endmodule
