// Synchronize reset and manage frame acceptance and completion.
module io_reset (
    input wire clk,
    input wire rst_n,
    input wire enable_i,
    input wire ready_i,
    input wire finish_i,
    output wire start_o,
    output reg core_reset_n_o,
    output wire done_o
);
    wire reset_n;
    reg core_done;

    assign start_o = enable_i && reset_n && ready_i;
    assign done_o = core_done && reset_n;

    r_sync reset_ins (
        .clk(clk),
        .rst_n(rst_n),
        .reset_n(reset_n)
    );

    always @(posedge clk) begin
        core_reset_n_o <= reset_n;
        if (!core_reset_n_o) begin
            core_done <= 1'b0;
        end else begin
            core_done <= finish_i;
        end
    end
endmodule
