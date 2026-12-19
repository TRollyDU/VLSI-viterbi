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
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            data_o <= 8'd0;
        end else if (publish_i) begin
            data_o <= trial_i;
        end
    end
endmodule
