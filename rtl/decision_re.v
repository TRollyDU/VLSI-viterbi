// Combine survivor selection and the traceback register bank.
module decision_re (
    // Clock and reset
    input wire clk,
    input wire rst_n,

    // Replay control
    input wire gate_i,
    input wire load_i,
    input wire win_i,

    // Traceback operands
    input wire [1:0] a_i,
    input wire [1:0] c_i,
    input wire [1:0] u_i,
    input wire [1:0] v_i,
    input wire [1:0] target_i,
    input wire q_i,
    input wire flip_i,
    input wire parity_i,

    // Recovered bits
    output wire [7:0] trace_o
);
    wire [1:0] winner;
    wire survivor;

    decision u_decision (
        .a_i(a_i),
        .c_i(c_i),
        .u_i(u_i),
        .v_i(v_i),
        .target_i(target_i),
        .q_i(q_i),
        .flip_i(flip_i),
        .parity_i(parity_i),
        .winner_o(winner),
        .survivor_o(survivor)
    );

    re_bank u_re (
        .clk(clk),
        .rst_n(rst_n),
        .gate_i(gate_i),
        .load_i(load_i),
        .win_i(win_i),
        .winner_i(winner),
        .survivor_i(survivor),
        .trace_o(trace_o)
    );
endmodule
