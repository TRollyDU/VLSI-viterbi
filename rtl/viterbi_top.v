//E0 reserve, E1 input, E11 result, II12.
module viterbi_top (
    input clk,
    input rstn,

    input viterbi_enable,
    input [15:0] input_data,

    output wire [7:0] output_data,
    output wire       output_done
);

    // Reset and frame control
    wire  reset_n;
    wire  core_start;
    reg   core_done;
    wire  step_en;
    wire  sample_en;
    wire  ready;
    wire  re_en;
    wire  finish_en;
    wire  smu_select_en;
    wire  piso_load;
    wire  piso_shift;
    reg   core_reset_n;

    // Input and branch metrics
    wire [1:0] queued_pair;
    wire [1:0] prefetch_pair;
    wire       bm_parity_next;
    wire       bm_00_carry_next;
    wire       bm_10_carry_next;
    reg        bm_parity;
    reg        bm_00_carry;
    reg        bm_10_carry;
    wire [1:0] bm_00;
    wire [1:0] bm_10;

    // Path metrics
    wire [2:0] pm_s0;
    wire [2:0] pm_s1;
    wire [2:0] pm_s2;
    wire [2:0] pm_s3;
    wire [2:0] next_s0;
    wire [2:0] next_s1;
    wire [2:0] next_s2;
    wire [2:0] next_s3;

    // Survivor decisions
    wire       decision_s0;
    wire       decision_s1;
    wire       decision_s2;
    wire       decision_s3;
    reg  [3:0] decisions_q;

    assign core_start  = viterbi_enable && reset_n && ready;
    assign output_done = core_done && reset_n;

    r_sync u_reset (
        .clk     (clk),
        .rst_n   (rstn),
        .reset_n (reset_n)
    );

    // Reset must span two rising edges.
    always @(posedge clk) begin
        core_reset_n <= reset_n;
    end

    controller u_controller (
        .clk        (clk),
        .rst_n      (core_reset_n),
        .start      (core_start),
        .ready      (ready),
        .step_en    (step_en),
        .sample_en  (sample_en),
        .re_en      (re_en),
        .finish_en  (finish_en),
        .select_en  (smu_select_en),
        .piso_load  (piso_load),
        .piso_shift (piso_shift)
    );

    piso14_7 u_piso (
        .clk    (clk),
        .load   (piso_load),
        .shift  (piso_shift),
        .data_i (input_data[13:0]),
        .data_o (queued_pair)
    );

    assign prefetch_pair = sample_en ? input_data[15:14] : queued_pair;
    
    bmu u_bmu (
        .data_in  (prefetch_pair),
        .parity   (bm_parity_next),
        .carry_00 (bm_00_carry_next),
        .carry_10 (bm_10_carry_next)
    );

    // Two metrics share parity
    always @(posedge clk) begin
        if (sample_en || step_en) begin
            bm_parity   <= bm_parity_next;
            bm_00_carry <= bm_00_carry_next;
            bm_10_carry <= bm_10_carry_next;
        end
    end
    assign bm_00 = {bm_00_carry, bm_parity};
    assign bm_10 = {bm_10_carry, ~bm_parity};

    acs u_acs (
        .pm_s0       (pm_s0),
        .pm_s1       (pm_s1),
        .pm_s2       (pm_s2),
        .pm_s3       (pm_s3),
        .bm_00       (bm_00),
        .bm_10       (bm_10),
        .next_s0     (next_s0),
        .next_s1     (next_s1),
        .next_s2     (next_s2),
        .next_s3     (next_s3),
        .decision_s0 (decision_s0),
        .decision_s1 (decision_s1),
        .decision_s2 (decision_s2),
        .decision_s3 (decision_s3)
    );

    //  ACS decisions FF
    always @(posedge clk) begin
        if (step_en) begin
            decisions_q <= {decision_s3,
                            decision_s2, 
                            decision_s1, 
                            decision_s0};
        end
    end

    pmu u_pmu (
        .clk        (clk),
        .init       (sample_en),
        .update     (step_en),
        .pm_new_s0  (next_s0),
        .pm_new_s1  (next_s1),
        .pm_new_s2  (next_s2),
        .pm_new_s3  (next_s3),
        .pm_prev_s0 (pm_s0),
        .pm_prev_s1 (pm_s1),
        .pm_prev_s2 (pm_s2),
        .pm_prev_s3 (pm_s3)
    );

    smu u_smu (
        .clk       (clk),
        .rst_n     (core_reset_n),
        .update    (re_en),
        .select_en (smu_select_en),
        .finish    (finish_en),
        .decisions (decisions_q),
        .pm_s0     (pm_s0),
        .pm_s1     (pm_s1),
        .pm_s2     (pm_s2),
        .pm_s3     (pm_s3),
        .result    (output_data)
    );

    always @(posedge clk) begin
        if (!core_reset_n) begin
            core_done <= 1'b0;
        end else begin
            core_done <= finish_en;
        end
    end
endmodule