// Accept at E0, capture at E1 and publish at E43. Ignore requests while busy.
module controller (
    // Clock and reset
    input wire clk,
    input wire rst_n,

    // Requests and history
    input wire enable_i,
    input wire [5:0] trace_i,

    // Replay control
    output wire [7:0] hit_o,
    output wire capture_o,
    output wire win_o,
    output wire gate_o,
    output wire load_o,
    output wire seed_o,
    output wire publish_o,
    output reg done_o
);
    localparam [3:0] IDLE = 4'd9;
    localparam [3:0] CAPTURE = 4'd12, WIN = 4'd8, PUBLISH = 4'd10;
    localparam [3:0] C0 = 4'd0, C1 = 4'd1, C3 = 4'd3, C7 = 4'd7,
                     C6 = 4'd6, C5 = 4'd5, C2 = 4'd2, C4 = 4'd4;
    reg [3:0] col;
    reg shift;

    genvar i;

    // Column order 000 001 011 111 110 101 010 100.
    // The high bit separates idle, publish_o and terminal selection.
    wire [2:0] addr;
    wire replay_limit;
    assign addr = col[2:0];
    generate
        for (i=0;i<8;i=i+1) begin : g_decode
            assign hit_o[i] = addr == i;
        end
    endgenerate
    assign seed_o = hit_o[0];
    assign capture_o = col[3] & col[2];
    assign win_o = col == 4'd8;
    assign load_o = col[3];
    assign gate_o = col[3] | shift;

    assign publish_o = col[3] & col[1];
    // The first one from the LSB identifies the next replay limit.
    // Decode one stage ahead to register the shift enable.
    assign replay_limit = |({trace_i[2],trace_i[3],trace_i[4],1'b0,
                              trace_i[1],trace_i[5],trace_i[0],1'b0} & hit_o);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            shift <= 1'b0;
            done_o <= 1'b0;
        end else begin
            done_o <= publish_o;
            if (!shift && !col[3])
                shift <= replay_limit;
            else
                shift <= 1'b0;
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            col <= IDLE;
        else begin
            case (col)
                IDLE:    if (enable_i) col <= CAPTURE; else col <= IDLE;
                CAPTURE: col <= C0;
                C0:      col <= C1;
                C1:      col <= C3;
                C3:      if (trace_i[0]) col <= PUBLISH; else col <= C7;
                C7:      if (shift) col <= C0; else col <= C6;
                C6:      if (shift) col <= C0; else col <= C5;
                C5:      if (shift) col <= C0; else col <= C2;
                C2:      if (shift) col <= C0; else col <= C4;
                C4:      if (trace_i[5]) col <= C0; else col <= WIN;
                WIN:     col <= C1;
                // PUBLISH and unused codes return to IDLE.
                default: col <= IDLE;
            endcase
        end
    end
endmodule
