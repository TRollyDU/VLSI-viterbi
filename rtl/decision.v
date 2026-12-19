// Find the winning state and select the requested survivor.
module decision (
    // Traceback operands
    input wire [1:0] a_i,
    input wire [1:0] c_i,
    input wire [1:0] u_i,
    input wire [1:0] v_i,
    input wire [1:0] target_i,
    input wire q_i,
    input wire flip_i,
    input wire parity_i,

    // Decision
    output wire [1:0] winner_o,
    output wire survivor_o
);
    wire gt, lt, odd_sel, even_sel, cheap_u, cheap_c;
    wire nu, nv, nc;

    assign nu = |u_i;
    assign nv = |v_i;
    assign nc = |c_i;

    // On traceback take the survivor_o for the requested destination.
    // Strict comparison selects predecessor bit zero on ties.
    // Survivor is consumed for stages 3..8 only.
    assign gt = (nv & ~nc) | (v_i[1] & ~c_i[1]);
    assign lt = (nc & ~nv) | (c_i[1] & (~v_i[1] | ~c_i[0]));
    assign odd_sel = q_i ? lt : gt;
    assign cheap_u = q_i ? ~(u_i[1] & ~nc) : (u_i == 2'b10 && ~nc);
    assign cheap_c = q_i ? (c_i == 2'b10 && ~nu) : ~(c_i[1] & ~nu);
    assign even_sel = (target_i[1] ^ flip_i) ? cheap_c : cheap_u;
    assign survivor_o = (target_i[0] ^ parity_i) ? odd_sel : even_sel;

    // At least one metric is zero. Lowest-index state wins a_i tie.
    assign winner_o[1] = (|a_i) & nc;
    assign winner_o[0] = q_i ? nc : (|a_i) & ~nc;
endmodule
