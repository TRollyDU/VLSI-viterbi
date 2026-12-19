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
    reg [3:0] col;
    reg shift;
    wire idle, take;
    genvar i;

    // Column order 000 001 011 111 110 101 010 100.
    // The high bit separates idle, publish_o and terminal selection.
    wire [2:0] addr;
    wire waiting, last, advance, terminal;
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
    assign idle = col[3] & col[0];
    assign publish_o = col[3] & col[1];
    // The first one from the LSB identifies the next replay limit.
    // Decode one stage ahead so the ICG does not wait for a mux.
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            shift <= 1'b0;
        end else begin
            shift <= advance && (|({trace_i[2],trace_i[3],trace_i[4],1'b0,trace_i[1],trace_i[5],trace_i[0],1'b0} & hit_o));
        end
    end
    assign take = shift;
    assign waiting = publish_o || (idle && !enable_i);
    assign last = hit_o[3] && trace_i[0];
    assign advance = !take && !col[3];
    assign terminal = !col[3] && hit_o[4] && !trace_i[5];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            col <= IDLE;
            done_o <= 1'b0;
        end else begin
            done_o <= publish_o;
            // 9 idle, 12 capture, 8 terminal selection, 10 publish_o.
            // WIN also seeds replay one, keeping the E43 result.
            col[3] <= publish_o || idle || last || terminal;
            col[2] <= (advance && col[1]) || (idle && enable_i);
            col[1] <= (advance && col[0]) || last;
            col[0] <= win_o || waiting || (advance &&
                       (col[2] ~^ (col[1] & ~col[0])));
        end
    end
endmodule
