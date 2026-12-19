module reset_sync(clk, rst_n, sync_n_o);
  input clk, rst_n;
  output sync_n_o;
  wire clk, rst_n;
  wire sync_n_o;
  wire UNCONNECTED, UNCONNECTED0, meta;
  DFFRX1 sync_n_o_reg(.RN (rst_n), .CK (clk), .D (meta), .Q (sync_n_o),
       .QN (UNCONNECTED));
  DFFRX1 meta_reg(.RN (rst_n), .CK (clk), .D (1'b1), .Q (meta), .QN
       (UNCONNECTED0));
endmodule
