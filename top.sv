module top;
    mem_env env;
	reg clk,res;
	mem_inf pif(clk,res);
    memory dut(.clk(pif.clk_i),
	            .res (pif.res_i) ,
				.valid(pif.valid_i),
				.ready(pif.ready_i),
				.wdata(pif.wdata_i),
				.rdata(pif.rdata_i),
				.wr_rd(pif.wr_rd_i),
				.addr(pif.addr_i) 
				);
    mem_assertion uut(.clk(pif.clk_i),
	            .res (pif.res_i) ,
				.valid(pif.valid_i),
				.ready(pif.ready_i),
				.wdata(pif.wdata_i),
				.rdata(pif.rdata_i),
				.wr_rd(pif.wr_rd_i),
				.addr(pif.addr_i) 
				);	
	 always #5 clk=~clk;
	 initial begin
        clk=0;
		res=1;
		repeat(2)@(posedge clk);
		res=0;
		if($value$plusargs("test_name=%0s",mem_common::test_name));
		if($value$plusargs("N=%0d",mem_common::N));
        env=new();
		env.run();
	//	$display("tb is happened");
	 end
	 initial begin
	  #20; //atleast start after 20ns because after 2 clk cycle only res=0
	  wait (mem_common::gen_count == mem_common::bfm_count);
       #500;
	   $finish;
	 end
endmodule
