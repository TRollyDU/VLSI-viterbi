// Select the received symbol and encode the two branch classes.
module bmu (
    // Pipeline clock
    input wire clk,
    input wire rst_n,

    // Symbol selection
    input wire [13:0] frame_i,
    input wire [6:0] hit_i,

    // Branch information
    output reg parity_o,
    output reg rx_o
);
    wire [1:0] pair_in;

    // Prepare the next symbol while the current column is evaluated.
    // During seed, capture symbol two. No extra cycle is needed.
    assign pair_in = ({2{hit_i[0]}} & frame_i[13:12]) |
                     ({2{hit_i[1]}} & frame_i[11:10]) |
                     ({2{hit_i[2]}} & frame_i[9:8]) |
                     ({2{hit_i[3]}} & frame_i[7:6]) |
                     ({2{hit_i[4]}} & frame_i[5:4]) |
                     ({2{hit_i[5]}} & frame_i[3:2]) |
                     ({2{hit_i[6]}} & frame_i[1:0]);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            parity_o <= 1'b0;
            rx_o <= 1'b0;
        end else begin
            parity_o <= ^pair_in;
            rx_o <= pair_in[0];
        end
    end
endmodule
