// Update normalized path costs and expose the operands for traceback.
module acs_pmu (
    // Clock and reset
    input wire clk,
    input wire rst_n,

    // Branch information
    input wire seed_i,
    input wire [1:0] prefix_i,
    input wire parity_i,
    input wire rx_i,

    // Path metrics
    output reg [1:0] a_o,
    output reg [1:0] c_o,
    output reg q_o,

    // Traceback operands
    output wire [1:0] u_o,
    output wire [1:0] v_o,
    output wire flip_o
);
    // States {0,q_o} and {1,q_o} cost A and B. The other two both
    // cost C, since their incoming branches both cost one.
    reg [1:0] b;
    wire [1:0] straight, cross_pm, common;
    wire nu, nv, nc, offset;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            q_o <= 1'b0;
        end else begin
            q_o <= seed_i ? 1'b0 : parity_i;
        end
    end

    assign u_o = parity_i ? b : a_o;
    assign v_o = parity_i ? a_o : b;
    assign flip_o = rx_i ^ q_o;
    assign nu = |u_o;
    assign nv = |v_o;
    assign nc = |c_o;
    assign offset = nu & nc;

    // Subtract the same offset (0 or 1) from all four candidates.
    // straight = min(U,C+2), cross_pm = min(U+2,C),
    // common = min(V,C)+1, each minus offset.
    // A or B = 3 with C = 3 denotes (2,infinity) on step two.
    assign straight = {u_o[1] & ~offset, u_o[1] | (u_o[0] & ~offset)};
    assign cross_pm = {c_o[1] & (~offset | ~c_o[0]),
                       offset ? (c_o[1] & u_o[0]) : nc};
    assign common = {nc & nv, ~offset & ~(c_o[1] & v_o[1])};

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            a_o <= 2'b0;
            b <= 2'b0;
            c_o <= 2'b0;
        end else if (seed_i) begin
            a_o <= {&prefix_i, 1'b0};
            b <= {~|prefix_i, 1'b0};
            c_o <= 2'b10;
        end else begin
            a_o <= flip_o ? cross_pm : straight;
            b <= flip_o ? straight : cross_pm;
            c_o <= common;
        end
    end
endmodule
