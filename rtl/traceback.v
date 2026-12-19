// Register the decoded byte on the original finish edge.
module traceback (
    input wire clk,
    input wire rst_n,
    input wire finish_i,
    input wire [1:0] winner_i,
    input wire [5:0] history_s0_i,
    input wire [5:0] history_s1_i,
    input wire [5:0] history_s2_i,
    input wire [5:0] history_s3_i,
    output reg [7:0] result_o
);
    wire [7:0] decoded;

    function [7:0] trace_history;
        input [1:0] endpoint;
        input [5:0] d0;
        input [5:0] d1;
        input [5:0] d2;
        input [5:0] d3;
        reg [1:0] state;
        reg choice;
        integer depth;
        begin
            state = endpoint;
            trace_history = 8'd0;
            trace_history[0] = endpoint[1];
            trace_history[1] = endpoint[0];
            for (depth = 0; depth < 6; depth = depth + 1) begin
                case (state)
                    2'd0: choice = d0[depth];
                    2'd1: choice = d1[depth];
                    2'd2: choice = d2[depth];
                    default: choice = d3[depth];
                endcase
                trace_history[depth+2] = choice;
                state = {state[0], choice};
            end
        end
    endfunction

    assign decoded = trace_history(winner_i, history_s0_i, history_s1_i,
                                   history_s2_i, history_s3_i);

    always @(posedge clk) begin
        if (!rst_n) begin
            result_o <= 8'd0;
        end else if (finish_i) begin
            result_o <= decoded;
        end
    end
endmodule
