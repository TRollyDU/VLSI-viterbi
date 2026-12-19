"""Deterministic ECO for the provided pipelined RTL and Cadence Genus 21.19.
Only read RTL and current Genus results. Reject a different graph before editing."""
from pathlib import Path as P
import re, difflib, hashlib, json
dirs=dict(acs_pmu='aspx0',re_bank='aspd1',decision='aspl2',bmu='aspn3',result_bank='aspd5',iu='aspi5')
def body(s):
    return re.sub(r'//[^\n]*','',s).strip()+'\n'
def digest(s):
    return hashlib.sha256(' '.join(body(s).split()).encode()).hexdigest()
def change(t,x,y,k=1):
    if t.count(x)!=k:raise ValueError(f'{x!r}: expected {k}, found {t.count(x)}')
    return t.replace(x,y)
def storage(s):
    # Keep Genus ports. Decompose the 16 enabled flops into two implementations.
    s=s.split('  wire UNCONNECTED')[0]
    s=change(s,'clk, rst_n, capture_i,','clk, rst_n, synced_i, capture_i,')
    s=change(s,'input clk, rst_n, capture_i;','input clk, capture_i;\n  input rst_n, synced_i;')
    s=change(s,'wire clk, rst_n, capture_i;','wire clk, capture_i;\n  wire rst_n, synced_i;\n  wire [7:0] clear;')
    s+='  wire [15:0] hold_d, inv_q;\n  wire retain;\n'
    for j in range(8):
        s+=f'  AND2X2 rst_bank{j}(.A(rst_n), .B(synced_i), .Y(clear[{j}]));\n'
    s+='  CLKINVX4 retain_drv(.A(capture_i),.Y(retain));\n'
    for i in range(16):
        if i<14:
            s+=f'  AOI22X1 hold_{i}(.A0(data_i[{i}]),.A1(capture_i),.B0(frame_o[{i}]),.B1(retain),.Y(hold_d[{i}]));\n'
            s+=f'  DFFSX1 bit_{i}(.CK(clk),.SN(clear[{i//2}]),.D(hold_d[{i}]),.Q(inv_q[{i}]),.QN(frame_o[{i}]));\n'
        else:
            s+=f'  MX2X1 hold_{i}(.A(frame_o[{i}]),.B(data_i[{i}]),.S0(capture_i),.Y(hold_d[{i}]));\n'
            s+=f'  DFFRX1 bit_{i}(.CK(clk),.RN(clear[{i//2}]),.D(hold_d[{i}]),.QN(inv_q[{i}]),.Q(frame_o[{i}]));\n'
    return s+'endmodule\n'
def eco(b,s):
    if b=='iu':return storage(s)
    if b in ['re_bank','result_bank']:
        s=change(s,'clk, rst_n,','clk, rst_n, synced_i,',3)
        s=change(s,'.RN (rst_n)', '.RN (reset_local)',8)
        s=change(s,'  ICGX1 ','  wire reset_local;\n  AND2X2 rst_local(.A(rst_n),.B(synced_i),.Y(reset_local));\n  ICGX4 ')
    if b=='bmu':
        s=change(s,'parity_o, rx_o','parity_o, parity_n_o, rx_o',3)
        s=change(s,'DFFRX1 parity_o_reg','DFFRX4 parity_o_reg')
        s=change(s,'.QN (UNCONNECTED)', '.QN (parity_n_o)')
        s=change(s,'CLKXOR2X1','XOR2X2')
        s=change(s,'NAND3X1','NAND3X2',2)
    if b=='acs_pmu':
        s=change(s,'parity_i, rx_i','parity_i, parity_n_i, rx_i',3)
        s=change(s,'  CLKINVX1 g954(.A (parity_i), .Y (n_3));','')
        s=change(s,'(n_3)','(parity_n_i)',3)
        for gate,i in [('AOI21',936),('AOI22',947),('AOI22',948)]:
            s=change(s,f'{gate}X1 g{i}',f'{gate}X2 g{i}')
    if b=='controller':
        # Match the deterministic names used by the placement constraints.
        s=re.sub(r'\bg(9\d\d)',lambda m:'g'+str(int(m[1])+8),s)
        s=change(s,'assign seed_o = hit_o[0];','BUFX2 seed_copy(.A(hit_o[0]),.Y(seed_o));')
        s=change(s,r'DFFSX1 \col_reg[3]',r'DFFSX4 \col_reg[3]')
        for i,k in [(937,2),(940,2),(939,2),(946,4),(941,4),(948,2)]:
            s=change(s,'X1 g'+str(i),'X'+str(k)+' g'+str(i))
    return s
def wrap(i):
    # Specialize only the two generate branches selected by MERGE_RE=0.
    t=P('rtl/viterbi_top.v').read_text()
    head='module viterbi_top ('+t.split(') (',1)[1].split('    reset_sync u_reset')[0]
    head=head.replace('wire sync_n;','wire delayed_load;\n    wire sync_n, synced;').replace('wire parity,','wire parity_n, parity,').replace('wire reset_n;','wire work_clk, clear_ctrl, clear_pm;')
    if not i:head=head.replace('    wire [15:0] frame;\n','')
    for u in ['reset','ctrl']+(['iu'] if i else [])+['bmu','pm','dec','re','ou']:
        part=re.search(r'\b\w+ u_'+u+r' \(.*?\);',t,re.S)[0]
        part=re.sub(r'\n +', '\n        ',part).replace('\n        );','\n    );')
        if u=='reset' or (i and u in ['ctrl','ou']):part=part.replace('.clk(clk)','.clk(work_clk)')
        if u=='reset':
            part=part.replace('sync_n_o(sync_n)','sync_n_o(synced)')
            part+=f'\n    DLY1X{1 if i else 4} sync_drv(.A(synced), .Y(sync_n));\n'
            part+='    CLKBUFX8 clk_drv(.A(clk), .Y(work_clk));\n    AND2X2 rst_ctrl(.A(rstn), .B(sync_n), .Y(clear_ctrl));\n    AND2X2 rst_pm(.A(rstn), .B(sync_n), .Y(clear_pm));'
        if u in ['ctrl','pm','bmu']:part=part.replace('(reset_n)','(clear_ctrl)' if u=='ctrl' else '(clear_pm)')
        if u in ['re','ou','iu']:part=part.replace('.rst_n(reset_n)','.rst_n(rstn), .synced_i(sync_n)')
        if u=='re':part='DLY1X4 delay_load(.A(load), .Y(delayed_load));\n    '+part.replace('load_i(load)','load_i(delayed_load)')
        if u=='bmu':part=part.replace('.parity_o(parity),','.parity_o(parity),\n        .parity_n_o(parity_n),')
        if u=='pm':part=part.replace('.parity_i(parity),','.parity_i(parity),\n        .parity_n_i(parity_n),')
        if not i:part=part.replace('frame[','input_data[')
        head+='    '+part+'\n\n'
    return head+'endmodule\n'
def main():
    check=json.loads(P('genus_sha.json').read_text())
    P('changes').mkdir(exist_ok=True)
    nets={}
    for b in list(dirs)+['controller','reset_sync']:
        raw=body(P(b+'/genus.v').read_text())
        original=raw
        # Inlining the replay mask changes only the Genus name of shift_reg.D.
        if b=='controller' and 'n_38' not in raw:
            raw=re.sub(r'\bn_44\b','n_38',raw)
        if b=='acs_pmu' and digest(raw)=='27a9fd15d4b764575ce28067bbcfffbfaccc296a50da1d25b9e2aabec9571c64':
            # Genus at 280 MHz swapped four equivalent internal net labels.
            swap={'28':'30','30':'28','29':'31','31':'29'}
            raw=re.sub(r'\(n_(28|29|30|31)\)',lambda m:'(n_'+swap[m[1]]+')',raw)
            raw=change(raw,'g920__5107(.A0 (n_29), .A1 (n_28), .B0 (n_31), .B1 (n_30),','g920__5107(.A0 (n_31), .A1 (n_30), .B0 (n_29), .B1 (n_28),')
        if digest(raw)!=check[b]:raise SystemExit('Genus graph differs: '+b+'; compare before applying ECO.')
        nets[b]=eco(b,raw)
        P('changes/'+b+'.diff').write_text(''.join(difflib.unified_diff(original.splitlines(True),nets[b].splitlines(True),'genus/'+b,'eco/'+b)))
        path=P('blocks')/dirs[b] if b in dirs else P(b)
        path.mkdir(exist_ok=True,parents=True)
        (path/'mapped.v').write_text(nets[b])
        print('ECO',b,digest(nets[b])[:12])
    for i in [1]:
        p=P('hard/A'+str(i));p.mkdir(parents=True,exist_ok=True)
        allb=[b for b in dirs if b!='iu' or i]
        wrapper=nets['reset_sync']+nets['controller']+wrap(i)
        (p/'wrapper.v').write_text(wrapper)
        (p/'blocks.txt').write_text(''.join(dirs[b]+'\n' for b in allb))
        (p/'synth.v').write_text(wrapper+''.join(nets[b] for b in allb))
        print('WRAPPER',p,len(allb))
if __name__=='__main__':main()

