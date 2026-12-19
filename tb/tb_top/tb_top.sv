// Decoder protocol and exhaustive score check.
`timescale 1ns/100fs
module tb;
    // Test plan
    bit seen[65536], produced[256];
    int unique_in, unique_out;
`ifdef FCOV
    covergroup decode_cg with function sample(bit [15:0] w, bit [7:0] result, int cycles, bit continuous);
        option.per_instance = 1;
        inputs_cp: coverpoint w { bins frames[] = {[0:65535]}; }
        results_cp: coverpoint result { bins bytes_out[] = {[0:255]}; }
        latency_cp: coverpoint cycles { bins normal = {43}; illegal_bins wrong = default; }
        busy_cp: coverpoint continuous { bins pulses = {0}; bins held_high = {1}; }
    endgroup
    covergroup reset_cg with function sample(int phase);
        option.per_instance = 1;
        point_cp: coverpoint phase { bins phases[] = {[0:5]}; }
    endgroup
    decode_cg dec=new;
    reset_cg resets=new;
`endif
    // T1 asynchronous abort, inhibit during two release edges.
    // T2 capture at E1, changing bus afterward, previous output and busy requests.
    // T3 all 65536 words versus independent golden data, immediate restart.
    // T4 one-cycle done and no queued request.
    logic clk, rstn, en;
    logic [15:0] din;
    wire [7:0] dout;
    wire done;
    logic [7:0] oracle [0:65535];
    logic [7:0] held;
    integer i, j, word, n, lim, longest, total;

    integer expected_edge;

    localparam bit IU=0;
    viterbi_top
    dut (
        .clk(clk),
        .rstn(rstn),
        .viterbi_enable(en),
        .input_data(din),
        .output_data(dout),
        .output_done(done)
    );

    // The 1 ns asynchronous assertion checks are kept from the original TB.
`ifdef CHECK_FRAME
    always @(negedge rstn) begin
        #0.999;
        if (dut.frame !== 16'd0) begin
            $display("FAIL input register reset t=%t frame=%h",$time,dut.frame);
            $fatal(1,"checker");
        end
    end
`endif

    always #1.7857 clk = ~clk;

    task fail;
        input [255:0] tag;
        begin
            $display("FAIL %s word=%h got=%h expect=%h n=%d",tag,word[15:0],dout,oracle[word],n);
            $fatal(1,"checker");
        end
    endtask

    initial begin
        clk = 0;
        rstn = 1;
        en = 0;
        din = 0;
        total = 0;
        longest = 0;
        if (!$value$plusargs("N=%d",lim)) begin
            lim = 65536;
        end
        $readmemh("oracle.hex",oracle);
        if ($test$plusargs("DUMP")) begin
            $dumpfile("wave.vcd");
            $dumpvars(0,tb.dut);
        end
        // Abort at every busy edge, including capture and terminal selection.
        for (j=0; j<43; j=j+1) begin
            #1 rstn = 0;
            #1;
            if ({done,dout} !== 9'd0) fail("reset sweep");
            repeat (2) @(negedge clk);
            rstn = 1;
            repeat (3) @(negedge clk);
            din = 16'h5c36;
            en = 1;
            @(negedge clk);
            en = 0;
            repeat (j) @(negedge clk);
            if (done !== 1'b0) fail("early completion before abort");
        end
        // T1
        for (j=0;j<4;j=j+1) begin
            #1 rstn = 0;
            #1;
            if ({done,dout} !== 9'd0) begin
                fail("T1 assert");
            end
`ifdef FCOV
            resets.sample(j);
`endif
            repeat (2) @(negedge clk);
            rstn = 1;
            en = 1;
            repeat (2) @(negedge clk);
            en = 0;
            repeat (50) begin
                @(negedge clk);
                if ({done,dout} !== 9'd0) begin
                    fail("T1 release");
                end
            end
            en = 1;
            @(negedge clk);
            en = 0;
            din = 16'h5c36;
            repeat (3+j*13) @(negedge clk);
        end
        #1 rstn = 0;
        repeat (2) @(negedge clk);
        rstn = 1;
        repeat (3) @(negedge clk);
        assert ({done,dout} === 9'b0) else $fatal(1,"abort");
`ifdef FCOV
        resets.sample(4);
`endif
        assert (lim inside {[1:65536]}) else $fatal(1,"N");
        held = 0;
        // T2/T3. Odd multiplier visits every word once.
        for (i=0;i<lim;i=i+1) begin
            word = (i*40503+65535)&65535;
            en = 1;
            @(negedge clk);
            if ({done,dout} !== {1'b0,held}) begin
                fail("T2 accept");
            end
            din = word[15:0];
            expected_edge = 43;
            n = 0;
            while (done === 1'b0 && n<100) begin
                en = ((n%13)==4) || (i==1) || (n==expected_edge-1);
                @(negedge clk);
                n = n+1;
                // Change every bit on the first falling edge after capture.
                if (IU) din = ~din;
`ifdef CHECK_FRAME
                if (dut.frame !== word[15:0]) begin
                    fail("E1 capture or hold");
                end
`endif
                if (!done && dout !== held) begin
                    fail("T2 hold");
                end
            end
            if (done !== 1'b1 || dout !== oracle[word] || ^dout === 1'bx) begin
                fail("T3 oracle");
            end
            if (n != expected_edge) begin
                fail("T3 timing");
            end
            assert (!seen[word]) else $fatal(1,"duplicate");
            seen[word]=1;
            unique_in++;
            if (!produced[dout]) unique_out++;
            produced[dout]=1;
`ifdef FCOV
            dec.sample(word[15:0],dout,n,i==1);
`endif
            held = dout;
            total = total+n;
            if (n>longest) begin
                longest = n;
            end
            if (i%4096==0) begin
                $display("T3 frames=%d n=%d",i+1,n);
            end
        end
        // T4
        en = 0;
        repeat ($test$plusargs("VCD") ? 2 : 100) begin
            @(negedge clk);
            if ({done,dout} !== {1'b0,held}) begin
                fail("T4 idle");
            end
        end
        // T1 cancel a published result between clock edges.
        #1 rstn = 0;
        #1;
        if ({done,dout} !== 9'd0) begin
            fail("T1 result reset");
        end
`ifdef FCOV
        resets.sample(5);
        $display("FCOV decode=%0.6f reset=%0.6f",dec.get_inst_coverage(),resets.get_inst_coverage());
        if (lim==65536 && (dec.get_inst_coverage()!=100.0 || resets.get_inst_coverage()!=100.0))
            $fatal(1,"functional coverage");
`endif
        $display("UNIQUE input=%0d output=%0d",unique_in,unique_out);
        if (lim==65536 && (unique_in!=65536 || unique_out!=256)) $fatal(1,"incomplete");
        $display("PASS frames=%d max=%d sum=%d",lim,longest,total);
        $finish;
    end
endmodule
