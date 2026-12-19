// Sequence one sample, six updates, three wait clocks and one finish.
module controller (
    // Clock and request
    input wire  clk,
    input wire  rst_n,
    input wire  start,

    // Frame controls
    output wire ready,
    output wire step_en,
    output wire sample_en,
    output wire finish_en
);

    // Frame phase
    localparam [3:0] IDLE   = 4'd0;
    localparam [3:0] SAMPLE = 4'd1;
    localparam [3:0] FINISH = 4'd11;

    reg  [3:0] current_state;
    wire [3:0] next_state;
    wire       carry;
    wire       idle_now;

    // Synchronous reset
    always @(posedge clk) begin
        if (!rst_n) begin
            current_state <= IDLE;
        end else begin
            current_state <= next_state;
        end
    end

    // Count modulo twelve
    // The high pair advances through 00, 01, 10 on every fourth clock.
    assign idle_now      = current_state == IDLE;
    assign carry         = &current_state[1:0];
    assign next_state[0] = !current_state[0] && (start || !idle_now);
    assign next_state[1] = current_state[1] ^ current_state[0];
    assign next_state[2] = !current_state[3] && (current_state[2] ^ carry);
    assign next_state[3] = carry ? current_state[2] : current_state[3];

    // Control strobes
    assign ready     = rst_n && idle_now;
    assign sample_en = current_state == SAMPLE;
    assign step_en   = !current_state[3] && (|current_state[2:1]);
    assign finish_en = current_state == FINISH;

endmodule
