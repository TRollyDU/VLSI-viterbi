// Keep the previous result throughout the search.
module result_bank (
    // Commit controls and trial
    input wire clk,
    input wire rst_n,
    input wire publish_i,
    input wire [7:0] trial_i,

    // Captured result
    output reg [7:0] data_o
);
    wire result_clk;

    ICGX1 u_gate (
        .CK(clk),
        .E(publish_i),
        .ECK(result_clk)
    );

    always @(posedge result_clk or negedge rst_n) begin
        if (!rst_n) begin
            data_o <= 8'd0;
        end else begin
            data_o <= trial_i;
        end
    end
endmodule
