`timescale 1ns/1ps
module tb_blocks;
  bit clk, rst, en, load, win, seed, parity, rx;
  bit [15:0] word;
  bit [6:0] hit;
  bit [1:0] prefix;
  wire sync, bp, br, q, flip, survivor;
  wire [15:0] frame;
  wire [1:0] a,c,u,v,winner;
  wire [7:0] trace, merged, result;
  wire [7:0] col;
  wire capture,select_win,shift,ld,init,publish,done;
  bit start;
  bit [5:0] hist;
  reset_sync rs(clk,rst,sync);
  iu input_unit(clk,rst,en,word,frame);
  bmu bm(clk,rst,word[13:0],hit,bp,br);
  acs_pmu pm(clk,rst,seed,prefix,parity,rx,a,c,q,u,v,flip);
  decision dec(word[1:0],word[3:2],word[5:4],word[7:6],word[9:8],word[10],word[11],word[12],winner,survivor);
  re_bank re(clk,rst,en,load,win,winner,survivor,trace);
  decision_re macro_dut(clk,rst,en,load,win,word[1:0],word[3:2],word[5:4],word[7:6],word[9:8],word[10],word[11],word[12],merged);
  result_bank rb(clk,rst,en,word[7:0],result);
  controller ctrl(clk,rst,start,hist,col,capture,select_win,shift,ld,init,publish,done);
  task tick;
    #2 clk=1; #1 clk=0; #1;
  endtask
  integer i,j;
  logic [7:0] expected;
  logic [15:0] saved;
  logic [1:0] pairbits,ew;
  logic es,odd,cheap;
  integer ca,cc,cu,cv;
  initial begin
    $dumpfile("blocks.vcd"); $dumpvars(0,tb_blocks);
    tick(); rst=1; tick();
    if(sync!==0) $fatal(1,"early reset release");
    tick(); if(sync!==1) $fatal(1,"late reset release");
    saved=0; expected=0;
    for(i=0;i<65536;i++) begin
      word=i; en=!(i%5==0); load=(i%3==0); win=i[3];
      j=i%7; hit=1<<j; pairbits=word>>(12-2*j);
      seed=(i%2==0); prefix=word[2:1]; parity=word[3]; rx=word[4];
      ca=word[1:0]; cc=word[3:2]; cu=word[5:4]; cv=word[7:6];
      ew[1]=(ca!=0 && cc!=0); ew[0]=word[10] ? cc!=0 : (ca!=0 && cc==0);
      odd=word[10] ? ((cc>0 && cv==0)||cc==2||(cc==3 && cv<2)) :
                     ((cv>0 && cc==0)||(cv>=2 && cc<2));
      if(word[9]^word[11]) cheap=word[10] ? (cc==2 && cu==0) : !(cc>=2 && cu==0);
      else cheap=word[10] ? !(cu>=2 && cc==0) : (cu==2 && cc==0);
      es=(word[8]^word[12]) ? odd : cheap;
      #1;
      if({winner,survivor}!=={ew,es}) $fatal(1,"decision %d",i);
      if(en) begin
        saved=word;
        expected=load ? {ew[0],ew[1],win,5'b0} : {es,expected[7:1]};
      end
      tick();
      if({bp,br}!=={^pairbits,pairbits[0]}) $fatal(1,"bmu");
      if(frame!==saved || result!==saved[7:0]) $fatal(1,"iu/result");
      if(trace!==expected || merged!==expected) $fatal(1,"re/decision_re");
      if(seed && (a!==(prefix==3 ? 2 : 0) || c!==2 || q!==0 || pm.b!==(prefix==0 ? 2 : 0))) $fatal(1,"seed");
      if(!seed && (q!==parity || flip!==(rx^parity))) $fatal(1,"pm");
    end
    start=1; tick(); start=0;
    if(capture!==1) $fatal(1,"controller capture");
    rst=0; #1;
    if({sync,frame,result,trace,merged,done,a,c,q,bp,br}!==0) $fatal(1,"async reset");
    $display("BLOCK_PASS vectors=65536");
    $finish;
  end
endmodule
