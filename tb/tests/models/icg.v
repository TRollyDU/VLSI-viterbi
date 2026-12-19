// SCL9T Liberty ICGX4 CK/E statetable: transparent low, held high.
module ICGX4 (CK, E, ECK);
    input CK, E;
    output ECK;
    reg enable_latched;
    always @(CK or E)
        if (!CK)
            enable_latched <= E;
    assign ECK = CK & enable_latched;
endmodule
