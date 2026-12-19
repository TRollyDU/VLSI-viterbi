module io_reset (
	clk, 
	rst_n, 
	enable_i, 
	ready_i, 
	finish_i, 
	start_o, 
	core_reset_n_o, 
	done_o);
   input clk;
   input rst_n;
   input enable_i;
   input ready_i;
   input finish_i;
   output start_o;
   output core_reset_n_o;
   output done_o;

   // Internal wires
   wire done_bar;
   wire UNCONNECTED2;
   wire core_done;
   wire n_0;
   wire reset_n;
   wire sync_bar ;
   wire \reset_ins/UNCONNECTED0 ;
   wire \reset_ins/meta_n ;

   // Module instantiations
   DFFRX1 \reset_ins/sync_n_reg  (
	.Q(reset_n),
	.QN(sync_bar),
	.CK(clk),
	.D(\reset_ins/meta_n ),
	.RN(rst_n));
   DFFRX1 \reset_ins/meta_n_reg  (
	.Q(\reset_ins/meta_n ),
	.QN(\reset_ins/UNCONNECTED0 ),
	.CK(clk),
	.D(1'b1),
	.RN(rst_n));
   NOR2X1 g37__2398 (
	.Y(done_o),
	.A(done_bar),
	.B(sync_bar));
   DFFX1 core_done_reg (
	.Q(core_done),
	.QN(done_bar),
	.CK(clk),
	.D(n_0));
   CLKAND2X2 g39__5107 (
	.Y(n_0),
	.A(core_reset_n_o),
	.B(finish_i));
   AND3X2 g40__6260 (
	.Y(start_o),
	.A(reset_n),
	.B(ready_i),
	.C(enable_i));
   DFFX1 core_reset_n_o_reg (
	.Q(core_reset_n_o),
	.QN(UNCONNECTED2),
	.CK(clk),
	.D(reset_n));
endmodule
