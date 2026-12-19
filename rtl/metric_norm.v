// Gray-coded normalized metric bank; same E1 seed and E2-E7 update schedule.
module metric_norm (
    input clk,
    input init,
    input update,
    input [3:0] first_pairs,
    input [1:0] pair_bits,
    output wire [3:0] decisions,
    output wire [1:0] winner
);
    reg [1:0] pm_s0;
    reg [1:0] pm_s1;
    reg [1:0] pm_s2;
    reg [1:0] pm_s3;
    wire [2:0] therm_s0;
    wire [2:0] therm_s1;
    wire [2:0] therm_s2;
    wire [2:0] therm_s3;
    wire [1:0] next_s0;
    wire [1:0] next_s1;
    wire [1:0] next_s2;
    wire [1:0] next_s3;
    wire [1:0] bm_00;
    wire [1:0] bm_10;
    wire normalize;
    wire low_choice;
    wire high_choice;
    wire choose_high;
    wire [2:0] low_metric;
    wire [2:0] high_metric;
    wire [7:0] seed_metrics;



    assign therm_s0 = {pm_s0[1] & ~pm_s0[0], pm_s0[1], pm_s0[1] | pm_s0[0]};
    assign therm_s1 = {pm_s1[1] & ~pm_s1[0], pm_s1[1], pm_s1[1] | pm_s1[0]};
    assign therm_s2 = {pm_s2[1] & ~pm_s2[0], pm_s2[1], pm_s2[1] | pm_s2[0]};
    assign therm_s3 = {pm_s3[1] & ~pm_s3[0], pm_s3[1], pm_s3[1] | pm_s3[0]};
    assign bm_00 = {pair_bits[1] & pair_bits[0], pair_bits[1] ^ pair_bits[0]};
    assign bm_10 = {~pair_bits[1] & pair_bits[0], ~(pair_bits[1] ^ pair_bits[0])};
    assign normalize = bm_00[0] ? ((|pm_s2) & (|pm_s3)) : ((|pm_s0) & (|pm_s1));
    assign low_choice = |(therm_s0 & ~therm_s1);
    assign high_choice = |(therm_s2 & ~therm_s3);
    assign low_metric = therm_s0 & therm_s1;
    assign high_metric = therm_s2 & therm_s3;
    assign choose_high = |(low_metric & ~high_metric);
    assign winner = {choose_high, choose_high ? high_choice : low_choice};
    assign seed_metrics[0] = ((first_pairs[0] | first_pairs[1] | first_pairs[2]) & (first_pairs[0] | first_pairs[1] | first_pairs[3]) & (first_pairs[0] | first_pairs[2] | first_pairs[3]) & (first_pairs[1] | first_pairs[2] | first_pairs[3]) & (~(first_pairs[0]) | ~(first_pairs[2]) | ~(first_pairs[3])) & (~(first_pairs[1]) | ~(first_pairs[2]) | ~(first_pairs[3])));
    assign seed_metrics[1] = ((first_pairs[0] & first_pairs[1]) | (first_pairs[0] & first_pairs[2] & first_pairs[3]) | (first_pairs[1] & first_pairs[2] & first_pairs[3]));
    assign seed_metrics[2] = ((first_pairs[0] & first_pairs[2] & ~(first_pairs[1])) | (first_pairs[0] & first_pairs[2] & ~(first_pairs[3])) | (first_pairs[0] & first_pairs[3] & ~(first_pairs[2])) | (first_pairs[2] & ~(first_pairs[1]) & ~(first_pairs[3])) | (first_pairs[3] & ~(first_pairs[1]) & ~(first_pairs[2])) | (first_pairs[1] & ~(first_pairs[0]) & ~(first_pairs[2]) & ~(first_pairs[3])));
    assign seed_metrics[3] = ((first_pairs[0] & ~(first_pairs[1])) | (first_pairs[0] & ~(first_pairs[2]) & ~(first_pairs[3])) | (~(first_pairs[1]) & ~(first_pairs[2]) & ~(first_pairs[3])));
    assign seed_metrics[4] = ((first_pairs[2] | first_pairs[3] | ~(first_pairs[0])) & (first_pairs[2] | first_pairs[3] | ~(first_pairs[1])) & (first_pairs[0] | ~(first_pairs[2]) | ~(first_pairs[3])) & (first_pairs[1] | ~(first_pairs[2]) | ~(first_pairs[3])) & (first_pairs[2] | ~(first_pairs[0]) | ~(first_pairs[1])) & (first_pairs[3] | ~(first_pairs[0]) | ~(first_pairs[1])));
    assign seed_metrics[5] = ((~(first_pairs[0]) & ~(first_pairs[1])) | (first_pairs[2] & first_pairs[3] & ~(first_pairs[0])) | (first_pairs[2] & first_pairs[3] & ~(first_pairs[1])));
    assign seed_metrics[6] = ((first_pairs[1] & first_pairs[2] & ~(first_pairs[0])) | (first_pairs[1] & first_pairs[2] & ~(first_pairs[3])) | (first_pairs[1] & first_pairs[3] & ~(first_pairs[2])) | (first_pairs[2] & ~(first_pairs[0]) & ~(first_pairs[3])) | (first_pairs[3] & ~(first_pairs[0]) & ~(first_pairs[2])) | (first_pairs[0] & ~(first_pairs[1]) & ~(first_pairs[2]) & ~(first_pairs[3])));
    assign seed_metrics[7] = ((first_pairs[1] & ~(first_pairs[0])) | (first_pairs[1] & ~(first_pairs[2]) & ~(first_pairs[3])) | (~(first_pairs[0]) & ~(first_pairs[2]) & ~(first_pairs[3])));

    always @(posedge clk) begin
        if (init) begin
            pm_s0 <= seed_metrics[1:0];
            pm_s1 <= seed_metrics[3:2];
            pm_s2 <= seed_metrics[5:4];
            pm_s3 <= seed_metrics[7:6];
        end else if (update) begin
            pm_s0 <= next_s0;
            pm_s1 <= next_s1;
            pm_s2 <= next_s2;
            pm_s3 <= next_s3;
        end
    end

    compact_gray_pair pair_02 (
        .pm_a(pm_s0),
        .pm_b(pm_s1),
        .metric(bm_00),
        .normalize(normalize),
        .next_0(next_s0),
        .next_1(next_s2),
        .dec_0(decisions[0]),
        .dec_1(decisions[2])
    );
    compact_gray_pair pair_13 (
        .pm_a(pm_s2),
        .pm_b(pm_s3),
        .metric(bm_10),
        .normalize(normalize),
        .next_0(next_s1),
        .next_1(next_s3),
        .dec_0(decisions[1]),
        .dec_1(decisions[3])
    );
endmodule
