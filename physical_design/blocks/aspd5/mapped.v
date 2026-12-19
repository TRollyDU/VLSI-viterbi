module result_bank(clk, rst_n, synced_i, publish_i, trial_i, data_o);
  input clk, rst_n, synced_i, publish_i;
  input [7:0] trial_i;
  output [7:0] data_o;
  wire clk, rst_n, synced_i, publish_i;
  wire [7:0] trial_i;
  wire [7:0] data_o;
  wire UNCONNECTED, UNCONNECTED0, UNCONNECTED1, UNCONNECTED2,
       UNCONNECTED3, UNCONNECTED4, UNCONNECTED5, UNCONNECTED6;
  wire result_clk;
  wire reset_local;
  AND2X2 rst_local(.A(rst_n),.B(synced_i),.Y(reset_local));
  ICGX4 u_gate(.E (publish_i), .CK (clk), .ECK (result_clk));
  DFFRX1 \data_o_reg[7] (.RN (reset_local), .CK (result_clk), .D
       (trial_i[7]), .Q (data_o[7]), .QN (UNCONNECTED));
  DFFRX1 \data_o_reg[6] (.RN (reset_local), .CK (result_clk), .D
       (trial_i[6]), .Q (data_o[6]), .QN (UNCONNECTED0));
  DFFRX1 \data_o_reg[4] (.RN (reset_local), .CK (result_clk), .D
       (trial_i[4]), .Q (data_o[4]), .QN (UNCONNECTED1));
  DFFRX1 \data_o_reg[0] (.RN (reset_local), .CK (result_clk), .D
       (trial_i[0]), .Q (data_o[0]), .QN (UNCONNECTED2));
  DFFRX1 \data_o_reg[3] (.RN (reset_local), .CK (result_clk), .D
       (trial_i[3]), .Q (data_o[3]), .QN (UNCONNECTED3));
  DFFRX1 \data_o_reg[5] (.RN (reset_local), .CK (result_clk), .D
       (trial_i[5]), .Q (data_o[5]), .QN (UNCONNECTED4));
  DFFRX1 \data_o_reg[2] (.RN (reset_local), .CK (result_clk), .D
       (trial_i[2]), .Q (data_o[2]), .QN (UNCONNECTED5));
  DFFRX1 \data_o_reg[1] (.RN (reset_local), .CK (result_clk), .D
       (trial_i[1]), .Q (data_o[1]), .QN (UNCONNECTED6));
endmodule
