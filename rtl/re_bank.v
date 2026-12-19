// Load the winning state and shift one survivor per replay.
module re_bank (
    // Clock and reset
    input wire clk,
    input wire rst_n,

    // Replay control
    input wire gate_i,
    input wire load_i,
    input wire win_i,

    // Decision
    input wire [1:0] winner_i,
    input wire survivor_i,

    // Recovered bits
    output reg [7:0] trace_o
);
    wire shift_clk;

    ICGX1 u_shift (
        .CK(clk),
        .E(gate_i),
        .ECK(shift_clk)
    );

    always @(posedge shift_clk or negedge rst_n) begin
        if (!rst_n) begin
            trace_o <= 8'b0;
        end else begin
            trace_o[7] <= load_i ? winner_i[0] : survivor_i;
            trace_o[6] <= load_i ? winner_i[1] : trace_o[7];
            trace_o[5] <= load_i ? win_i : trace_o[6];
            trace_o[4:0] <= trace_o[5:1] & {5{~load_i}};
        end
    end
endmodule
