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
module controller(clk, rst_n, enable_i, trace_i, hit_o, capture_o,
     win_o, gate_o, load_o, seed_o, publish_o, done_o);
  input clk, rst_n, enable_i;
  input [5:0] trace_i;
  output [7:0] hit_o;
  output capture_o, win_o, gate_o, load_o, seed_o, publish_o, done_o;
  wire clk, rst_n, enable_i;
  wire [5:0] trace_i;
  wire [7:0] hit_o;
  wire capture_o, win_o, gate_o, load_o, seed_o, publish_o, done_o;
  wire [3:0] col;
  wire UNCONNECTED, UNCONNECTED0, n_0, n_1, n_2, n_3, n_5, n_6;
  wire n_7, n_8, n_9, n_10, n_12, n_14, n_16, n_19;
  wire n_20, n_22, n_23, n_24, n_28, n_29, n_30, n_31;
  wire n_38, shift;
  BUFX2 seed_copy(.A(hit_o[0]),.Y(seed_o));
  DFFRX1 shift_reg(.RN (rst_n), .CK (clk), .D (n_38), .Q (shift), .QN
       (UNCONNECTED));
  DFFSX4 \col_reg[3] (.SN (rst_n), .CK (clk), .D (n_31), .Q (load_o),
       .QN (n_23));
  DFFSX1 \col_reg[0] (.SN (rst_n), .CK (clk), .D (n_24), .Q (col[0]),
       .QN (n_2));
  DFFRX1 \col_reg[1] (.RN (rst_n), .CK (clk), .D (n_30), .Q (col[1]),
       .QN (n_12));
  OAI211X1 g920__5107(.A0 (n_23), .A1 (n_7), .B0 (n_20), .C0 (n_29), .Y
       (n_31));
  OAI21X1 g922__6260(.A0 (n_2), .A1 (gate_o), .B0 (n_29), .Y (n_30));
  AOI222X1 g919__4319(.A0 (trace_i[5]), .A1 (hit_o[2]), .B0
       (trace_i[0]), .B1 (hit_o[1]), .C0 (trace_i[1]), .C1 (hit_o[3]),
       .Y (n_28));
  OAI222X1 g917__8428(.A0 (n_23), .A1 (n_9), .B0 (shift), .B1 (n_19),
       .C0 (n_8), .C1 (gate_o), .Y (n_24));
  AOI22X1 g923__5526(.A0 (n_14), .A1 (n_3), .B0 (trace_i[3]), .B1
       (hit_o[6]), .Y (n_22));
  NAND2X1 g926__6783(.A (trace_i[0]), .B (hit_o[3]), .Y (n_29));
  OR3X1 g929__3680(.A (trace_i[5]), .B (load_o), .C (n_10), .Y (n_20));
  DFFRX1 \col_reg[2] (.RN (rst_n), .CK (clk), .D (n_16), .Q (col[2]),
       .QN (n_5));
  NOR2X1 g925__1617(.A (hit_o[6]), .B (hit_o[0]), .Y (n_19));
  AND2X2 g924__2802(.A (load_o), .B (hit_o[0]), .Y (win_o));
  DFFRX1 done_o_reg(.RN (rst_n), .CK (clk), .D (publish_o), .Q
       (done_o), .QN (UNCONNECTED0));
  OAI22X1 g927__1705(.A0 (n_12), .A1 (gate_o), .B0 (n_1), .B1 (n_23),
       .Y (n_16));
  AND2X2 g933__5122(.A (col[1]), .B (n_14), .Y (hit_o[7]));
  AND2X2 g931__8246(.A (n_12), .B (n_14), .Y (hit_o[5]));
  CLKINVX1 g930(.A (n_10), .Y (hit_o[4]));
  AOI211X1 g928__7098(.A0 (n_0), .A1 (col[0]), .B0 (col[1]), .C0 (n_6),
       .Y (n_9));
  NOR2X2 g937__6131(.A (col[1]), .B (n_8), .Y (hit_o[1]));
  NOR2X2 g940__1881(.A (n_12), .B (n_8), .Y (hit_o[3]));
  NAND2X1 g934__5115(.A (col[2]), .B (n_7), .Y (n_10));
  AND2X2 g935__7482(.A (n_5), .B (n_7), .Y (hit_o[0]));
  AND2X1 g938__4733(.A (n_6), .B (col[1]), .Y (hit_o[2]));
  NOR3X2 g939__6161(.A (col[0]), .B (n_5), .C (n_12), .Y (hit_o[6]));
  NOR2X4 g946__9315(.A (n_5), .B (n_23), .Y (capture_o));
  NAND2X1 g943__9945(.A (col[0]), .B (n_5), .Y (n_8));
  MX2X1 g936__2883(.A (trace_i[4]), .B (trace_i[2]), .S0 (col[1]), .Y
       (n_3));
  NOR2X4 g941__2346(.A (n_23), .B (n_12), .Y (publish_o));
  NOR2X1 g944__1666(.A (n_2), .B (n_5), .Y (n_14));
  NOR2X1 g947__7410(.A (col[0]), .B (col[2]), .Y (n_6));
  NOR2X1 g942__6417(.A (col[0]), .B (col[1]), .Y (n_7));
  NAND2X1 g945__5477(.A (enable_i), .B (col[0]), .Y (n_1));
  OR2X2 g948__2398(.A (shift), .B (load_o), .Y (gate_o));
  CLKINVX1 g950(.A (enable_i), .Y (n_0));
  AOI21X1 g2(.A0 (n_28), .A1 (n_22), .B0 (gate_o), .Y (n_38));
endmodule
module viterbi_top (
    // Request and input
    input wire clk,
    input wire rstn,
    input wire viterbi_enable,
    input wire [15:0] input_data,

    // Result
    output wire [7:0] output_data,
    output wire output_done
);
    wire delayed_load;
    wire sync_n, synced;
    wire capture, win, gate, load, seed, publish;
    wire [7:0] hit, trace;
    wire [1:0] a, c, u, v;
    wire parity_n, parity, rx, flip, q;
    wire [1:0] winner;
    wire survivor;
    wire [15:0] frame;
    wire work_clk, clear_ctrl, clear_pm;

    reset_sync u_reset (
        .clk(work_clk),
        .rst_n(rstn),
        .sync_n_o(synced)
    );
    DLY1X1 sync_drv(.A(synced), .Y(sync_n));
    CLKBUFX8 clk_drv(.A(clk), .Y(work_clk));
    AND2X2 rst_ctrl(.A(rstn), .B(sync_n), .Y(clear_ctrl));
    AND2X2 rst_pm(.A(rstn), .B(sync_n), .Y(clear_pm));

    controller u_ctrl (
        .clk(work_clk),
        .rst_n(clear_ctrl),
        .enable_i(viterbi_enable),
        .trace_i(trace[5:0]),
        .hit_o(hit),
        .capture_o(capture),
        .win_o(win),
        .gate_o(gate),
        .load_o(load),
        .seed_o(seed),
        .publish_o(publish),
        .done_o(output_done)
    );

    iu u_iu (
        .clk(clk),
        .rst_n(rstn), .synced_i(sync_n),
        .capture_i(capture),
        .data_i(input_data),
        .frame_o(frame)
    );

    bmu u_bmu (
        .clk(clk),
        .rst_n(clear_pm),
        .frame_i(frame[13:0]),
        .hit_i({hit[2],hit[5],hit[6],hit[7],hit[3],hit[1],hit[0]}),
        .parity_o(parity),
        .parity_n_o(parity_n),
        .rx_o(rx)
    );

    acs_pmu u_pm (
        .clk(clk),
        .rst_n(clear_pm),
        .seed_i(seed),
        .prefix_i(frame[15:14]),
        .parity_i(parity),
        .parity_n_i(parity_n),
        .rx_i(rx),
        .a_o(a),
        .c_o(c),
        .q_o(q),
        .u_o(u),
        .v_o(v),
        .flip_o(flip)
    );

    decision u_dec (
        .a_i(a),
        .c_i(c),
        .u_i(u),
        .v_i(v),
        .target_i({trace[6],trace[7]}),
        .q_i(q),
        .flip_i(flip),
        .parity_i(parity),
        .winner_o(winner),
        .survivor_o(survivor)
    );

    DLY1X4 delay_load(.A(load), .Y(delayed_load));
    re_bank u_re (
        .clk(clk),
        .rst_n(rstn), .synced_i(sync_n),
        .gate_i(gate),
        .load_i(delayed_load),
        .win_i(win),
        .winner_i(winner),
        .survivor_i(survivor),
        .trace_o(trace)
    );

    result_bank u_ou (
        .clk(work_clk),
        .rst_n(rstn), .synced_i(sync_n),
        .publish_i(publish),
        .trial_i(trace),
        .data_o(output_data)
    );

endmodule
