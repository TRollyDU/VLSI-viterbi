// Assert immediately and release through two rising edges.
module reset_sync (
    // Asynchronous input
    input wire clk,
    input wire rst_n,

    // Local reset
    output reg sync_n_o
);
    reg meta;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            meta <= 1'b0;
            sync_n_o <= 1'b0;
        end else begin
            meta <= 1'b1;
            sync_n_o <= meta;
        end
    end
endmodule
