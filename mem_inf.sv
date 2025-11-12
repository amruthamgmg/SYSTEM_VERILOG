interface mem_inf(input reg clk_i,res_i);
 logic wr_rd_i;
 logic [`ADDR_WIDTH-1:0]addr_i;
 logic [`WIDTH-1:0]wdata_i;
 logic [`WIDTH-1:0]rdata_i;
 logic ready_i;
 logic valid_i;

//bfm clocking block
  clocking bfm_cb @(posedge clk_i);
     default input #0 output #1;
	 //wrt to bfm
	 input ready_i,rdata_i;
	 output valid_i,wdata_i,wr_rd_i,addr_i;
  endclocking

//mon clocking block
  clocking mon_cb @(posedge clk_i);
     default input #1;
	  input ready_i,rdata_i,valid_i,wdata_i,wr_rd_i,addr_i;
  endclocking

endinterface
