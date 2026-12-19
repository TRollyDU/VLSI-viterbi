from pathlib import Path as P
for i in range(2):
 s=P('rtl/viterbi_top.v').read_text().replace('wire reset_n;', 'wire reset_n, reset_ctrl, reset_ou;')
 s=s.replace('assign reset_n = rstn & sync_n;', 'AND2X2 reset_gate(.A(rstn),.B(sync_n),.Y(reset_n));\n    AND2X2 rstctrl(.A(rstn),.B(sync_n),.Y(reset_ctrl));\n    AND2X2 rstou(.A(rstn),.B(sync_n),.Y(reset_ou));')
 for block,net in [('controller u_ctrl','reset_ctrl'),('result_bank u_ou','reset_ou')]:
  a,b=s.split(block)
  s=a+block+b.replace('.rst_n(reset_n)',f'.rst_n({net})',1)
 if i: s=s.replace('assign frame = input_data;', 'iu u_iu (.clk(clk), .rst_n(reset_n), .capture_i(capture), .data_i(input_data), .frame_o(frame));')
 for block in ['acs_pmu','bmu','controller','decision_re']+(['iu'] if i else [])+['reset_sync','result_bank']:
  assert 'SYNTH_OK' in P(block,'map.log').read_text()
  s+=P(block,'genus.v').read_text()
 P('B'+str(i),'mapped.v').write_text(s)
