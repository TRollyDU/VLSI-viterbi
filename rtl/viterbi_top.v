// A word is captured at E1 with USE_IU, otherwise hold the bus until done.
module viterbi_top #(
    parameter USE_IU = 1,
    parameter MERGE_RE = 0
) (
    // Request and input
    input wire clk,
    input wire rstn,
    input wire viterbi_enable,
    input wire [15:0] input_data,

    // Result
    output wire [7:0] output_data,
    output wire output_done
);
    wire sync_n;
    wire capture, win, gate, load, seed, publish;
    wire [7:0] hit, trace;
    wire [1:0] a, c, u, v;
    wire parity, rx, flip, q;
    wire [1:0] winner;
    wire survivor;
    wire [15:0] frame;
    wire reset_n;

    reset_sync u_reset (
        .clk(clk),
        .rst_n(rstn),
        .sync_n_o(sync_n)
    );

    assign reset_n = rstn & sync_n;

    controller u_ctrl (
        .clk(clk),
        .rst_n(reset_n),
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

    generate
        if (USE_IU) begin : g_use_iu
            iu u_iu (
                .clk(clk),
                .rst_n(reset_n),
                .capture_i(capture),
                .data_i(input_data),
                .frame_o(frame)
            );
        end else begin : g_no_use_iu
            assign frame = input_data;
        end
    endgenerate

    bmu u_bmu (
        .clk(clk),
        .rst_n(reset_n),
        .frame_i(frame[13:0]),
        .hit_i({hit[2],hit[5],hit[6],hit[7],hit[3],hit[1],hit[0]}),
        .parity_o(parity),
        .rx_o(rx)
    );

    acs_pmu u_pm (
        .clk(clk),
        .rst_n(reset_n),
        .seed_i(seed),
        .prefix_i(frame[15:14]),
        .parity_i(parity),
        .rx_i(rx),
        .a_o(a),
        .c_o(c),
        .q_o(q),
        .u_o(u),
        .v_o(v),
        .flip_o(flip)
    );

    generate
        if (MERGE_RE) begin : g_merge_re
            decision_re u_comb (
                .clk(clk),
                .rst_n(reset_n),
                .gate_i(gate),
                .load_i(load),
                .win_i(win),
                .a_i(a),
                .c_i(c),
                .u_i(u),
                .v_i(v),
                .target_i({trace[6],trace[7]}),
                .q_i(q),
                .flip_i(flip),
                .parity_i(parity),
                .trace_o(trace)
            );
        end else begin : g_no_merge_re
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

            re_bank u_re (
                .clk(clk),
                .rst_n(reset_n),
                .gate_i(gate),
                .load_i(load),
                .win_i(win),
                .winner_i(winner),
                .survivor_i(survivor),
                .trace_o(trace)
            );
        end
    endgenerate

    result_bank u_ou (
        .clk(clk),
        .rst_n(reset_n),
        .publish_i(publish),
        .trial_i(trace),
        .data_o(output_data)
    );
endmodule
