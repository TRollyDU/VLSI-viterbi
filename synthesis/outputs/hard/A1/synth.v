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
module iu(clk, rst_n, synced_i, capture_i, data_i, frame_o);
  input clk, capture_i;
  input rst_n, synced_i;
  input [15:0] data_i;
  output [15:0] frame_o;
  wire clk, capture_i;
  wire rst_n, synced_i;
  wire [7:0] clear;
  wire [15:0] data_i;
  wire [15:0] frame_o;
  wire [15:0] hold_d, inv_q;
  wire retain;
  AND2X2 rst_bank0(.A(rst_n), .B(synced_i), .Y(clear[0]));
  AND2X2 rst_bank1(.A(rst_n), .B(synced_i), .Y(clear[1]));
  AND2X2 rst_bank2(.A(rst_n), .B(synced_i), .Y(clear[2]));
  AND2X2 rst_bank3(.A(rst_n), .B(synced_i), .Y(clear[3]));
  AND2X2 rst_bank4(.A(rst_n), .B(synced_i), .Y(clear[4]));
  AND2X2 rst_bank5(.A(rst_n), .B(synced_i), .Y(clear[5]));
  AND2X2 rst_bank6(.A(rst_n), .B(synced_i), .Y(clear[6]));
  AND2X2 rst_bank7(.A(rst_n), .B(synced_i), .Y(clear[7]));
  CLKINVX4 retain_drv(.A(capture_i),.Y(retain));
  AOI22X1 hold_0(.A0(data_i[0]),.A1(capture_i),.B0(frame_o[0]),.B1(retain),.Y(hold_d[0]));
  DFFSX1 bit_0(.CK(clk),.SN(clear[0]),.D(hold_d[0]),.Q(inv_q[0]),.QN(frame_o[0]));
  AOI22X1 hold_1(.A0(data_i[1]),.A1(capture_i),.B0(frame_o[1]),.B1(retain),.Y(hold_d[1]));
  DFFSX1 bit_1(.CK(clk),.SN(clear[0]),.D(hold_d[1]),.Q(inv_q[1]),.QN(frame_o[1]));
  AOI22X1 hold_2(.A0(data_i[2]),.A1(capture_i),.B0(frame_o[2]),.B1(retain),.Y(hold_d[2]));
  DFFSX1 bit_2(.CK(clk),.SN(clear[1]),.D(hold_d[2]),.Q(inv_q[2]),.QN(frame_o[2]));
  AOI22X1 hold_3(.A0(data_i[3]),.A1(capture_i),.B0(frame_o[3]),.B1(retain),.Y(hold_d[3]));
  DFFSX1 bit_3(.CK(clk),.SN(clear[1]),.D(hold_d[3]),.Q(inv_q[3]),.QN(frame_o[3]));
  AOI22X1 hold_4(.A0(data_i[4]),.A1(capture_i),.B0(frame_o[4]),.B1(retain),.Y(hold_d[4]));
  DFFSX1 bit_4(.CK(clk),.SN(clear[2]),.D(hold_d[4]),.Q(inv_q[4]),.QN(frame_o[4]));
  AOI22X1 hold_5(.A0(data_i[5]),.A1(capture_i),.B0(frame_o[5]),.B1(retain),.Y(hold_d[5]));
  DFFSX1 bit_5(.CK(clk),.SN(clear[2]),.D(hold_d[5]),.Q(inv_q[5]),.QN(frame_o[5]));
  AOI22X1 hold_6(.A0(data_i[6]),.A1(capture_i),.B0(frame_o[6]),.B1(retain),.Y(hold_d[6]));
  DFFSX1 bit_6(.CK(clk),.SN(clear[3]),.D(hold_d[6]),.Q(inv_q[6]),.QN(frame_o[6]));
  AOI22X1 hold_7(.A0(data_i[7]),.A1(capture_i),.B0(frame_o[7]),.B1(retain),.Y(hold_d[7]));
  DFFSX1 bit_7(.CK(clk),.SN(clear[3]),.D(hold_d[7]),.Q(inv_q[7]),.QN(frame_o[7]));
  AOI22X1 hold_8(.A0(data_i[8]),.A1(capture_i),.B0(frame_o[8]),.B1(retain),.Y(hold_d[8]));
  DFFSX1 bit_8(.CK(clk),.SN(clear[4]),.D(hold_d[8]),.Q(inv_q[8]),.QN(frame_o[8]));
  AOI22X1 hold_9(.A0(data_i[9]),.A1(capture_i),.B0(frame_o[9]),.B1(retain),.Y(hold_d[9]));
  DFFSX1 bit_9(.CK(clk),.SN(clear[4]),.D(hold_d[9]),.Q(inv_q[9]),.QN(frame_o[9]));
  AOI22X1 hold_10(.A0(data_i[10]),.A1(capture_i),.B0(frame_o[10]),.B1(retain),.Y(hold_d[10]));
  DFFSX1 bit_10(.CK(clk),.SN(clear[5]),.D(hold_d[10]),.Q(inv_q[10]),.QN(frame_o[10]));
  AOI22X1 hold_11(.A0(data_i[11]),.A1(capture_i),.B0(frame_o[11]),.B1(retain),.Y(hold_d[11]));
  DFFSX1 bit_11(.CK(clk),.SN(clear[5]),.D(hold_d[11]),.Q(inv_q[11]),.QN(frame_o[11]));
  AOI22X1 hold_12(.A0(data_i[12]),.A1(capture_i),.B0(frame_o[12]),.B1(retain),.Y(hold_d[12]));
  DFFSX1 bit_12(.CK(clk),.SN(clear[6]),.D(hold_d[12]),.Q(inv_q[12]),.QN(frame_o[12]));
  AOI22X1 hold_13(.A0(data_i[13]),.A1(capture_i),.B0(frame_o[13]),.B1(retain),.Y(hold_d[13]));
  DFFSX1 bit_13(.CK(clk),.SN(clear[6]),.D(hold_d[13]),.Q(inv_q[13]),.QN(frame_o[13]));
  MX2X1 hold_14(.A(frame_o[14]),.B(data_i[14]),.S0(capture_i),.Y(hold_d[14]));
  DFFRX1 bit_14(.CK(clk),.RN(clear[7]),.D(hold_d[14]),.QN(inv_q[14]),.Q(frame_o[14]));
  MX2X1 hold_15(.A(frame_o[15]),.B(data_i[15]),.S0(capture_i),.Y(hold_d[15]));
  DFFRX1 bit_15(.CK(clk),.RN(clear[7]),.D(hold_d[15]),.QN(inv_q[15]),.Q(frame_o[15]));
endmodule
