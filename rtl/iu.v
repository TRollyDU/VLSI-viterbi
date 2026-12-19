// Capture the whole word at E1. Hold until reset or the next E1.
module iu (
    // Clock and reset
    input wire clk,
    input wire rst_n,

    // Frame input
    input wire capture_i,
    input wire [15:0] data_i,

    // Stored word
    output reg [15:0] frame_o
);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            frame_o <= 16'd0;
        end else if (capture_i) begin
            frame_o <= data_i;
        end
    end
endmodule
