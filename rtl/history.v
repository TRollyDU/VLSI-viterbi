// Shared input and survivor decision storage.
module history (
    input wire clk,
    input wire load,
    input wire update,
    input wire [11:0] data_i,
    input wire [3:0] decisions_i,
    output wire [1:0] pair_bits_o,
    output reg [5:0] decision_s0,
    output reg [5:0] decision_s1,
    output reg [5:0] decision_s2,
    output reg [5:0] decision_s3
);
    assign pair_bits_o = {decision_s0[5], decision_s1[5]};

    // Incoming raw bits are consumed before these lanes fill with decisions.
    always @(posedge clk) begin
        if (load) begin
            decision_s0 <= {data_i[11], data_i[9], data_i[7], data_i[5], data_i[3], data_i[1]};
            decision_s1 <= {data_i[10], data_i[8], data_i[6], data_i[4], data_i[2], data_i[0]};
        end else if (update) begin
            decision_s0 <= {decision_s0[4:0], decisions_i[0]};
            decision_s1 <= {decision_s1[4:0], decisions_i[1]};
        end
        if (update) begin
            decision_s2 <= {decision_s2[4:0], decisions_i[2]};
            decision_s3 <= {decision_s3[4:0], decisions_i[3]};
        end
    end

endmodule
