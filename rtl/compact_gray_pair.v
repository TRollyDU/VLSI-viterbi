module compact_gray_pair (
    input [1:0] pm_a,
    input [1:0] pm_b,
    input [1:0] metric,
    input normalize,
    output wire [1:0] next_0,
    output wire [1:0] next_1,
    output wire dec_0,
    output wire dec_1
);
    wire gt_zero;
    wire gt_plus2;
    wire gt_minus2;
    wire clamp_b;
    wire [1:0] minimum;
    wire [1:0] odd;
    wire [1:0] even_a;
    wire [1:0] even_b;

    assign gt_zero = (pm_a[1] & ~pm_b[1]) |
                     ((pm_a[1] | pm_a[0]) & ~(pm_b[1] | pm_b[0])) |
                     ((pm_a[1] & ~pm_a[0]) & ~(pm_b[1] & ~pm_b[0]));
    assign gt_plus2 = pm_a[1] & ~pm_a[0] & ~pm_b[1] & ~pm_b[0];
    assign gt_minus2 = pm_a[1] | ~pm_b[1] | (pm_a[0] & pm_b[0]);
    assign clamp_b = pm_b[1] & ~pm_b[0] & ~pm_a[1] & ~pm_a[0];
    assign minimum = gt_zero ? pm_b : pm_a;
    assign odd = normalize ? minimum : {minimum[0], ~minimum[1]};
    assign even_a = normalize ? {pm_a[1] & ~pm_a[0], pm_a[1]} :
                               {pm_a[1], pm_a[0] | gt_plus2};
    assign even_b = normalize ? {pm_b[1] & ~pm_b[0], pm_b[1]} :
                               {pm_b[1], pm_b[0] | clamp_b};
    assign next_0 = metric[0] ? odd : (metric[1] ? even_b : even_a);
    assign next_1 = metric[0] ? odd : (metric[1] ? even_a : even_b);
    assign dec_0 = metric[0] ? gt_zero : (metric[1] ? gt_minus2 : gt_plus2);
    assign dec_1 = metric[0] ? gt_zero : (metric[1] ? gt_plus2 : gt_minus2);
endmodule
