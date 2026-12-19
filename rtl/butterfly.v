module butterfly (
    input [2:0] pm_a,
    input [2:0] pm_b,
    input [1:0] metric,

    output wire [2:0] next_0,
    output wire [2:0] next_1,

    // 0: selects A, 1: selects B
    output reg   dec_0,
    output reg   dec_1
);
    // Hamming branch costs
    wire [1:0] opposite_metric;

    // Compare difference
    wire signed [3:0] path_delta;

    // Selected operands
    wire [2:0] selected_path_0;
    wire [2:0] selected_path_1;
    wire [1:0] selected_branch_0;
    wire [1:0] selected_branch_1;

    assign opposite_metric = 2'd2 - metric;

    assign path_delta = $signed({1'b0, pm_a}) - $signed({1'b0, pm_b});

    always @* begin
        dec_0 = 1'b0;
        dec_1 = 1'b0;
        //Table 3.12 specification
        case (metric)
            2'd0: begin
                dec_0 = path_delta > 4'sd2;
                dec_1 = path_delta > -4'sd2;
            end
            2'd1: begin
                dec_0 = path_delta > 4'sd0;
                dec_1 = path_delta > 4'sd0;
            end
            2'd2: begin
                dec_0 = path_delta > -4'sd2;
                dec_1 = path_delta > 4'sd2;
            end
            default: begin
                dec_0 = 1'b0;
                dec_1 = 1'b0;
            end
        endcase
    end

    // Select
    assign selected_path_0   = dec_0 ? pm_b : pm_a;
    assign selected_path_1   = dec_1 ? pm_b : pm_a;
    assign selected_branch_0 = dec_0 ? opposite_metric : metric;
    assign selected_branch_1 = dec_1 ? metric : opposite_metric;

    // Add
    assign next_0 = selected_path_0 + {1'b0, selected_branch_0};
    assign next_1 = selected_path_1 + {1'b0, selected_branch_1};
endmodule

`default_nettype wire
