class mem_sbd;
    mem_tx tx;
	bit [`WIDTH-1:0] mem [int]; //associative array 
    task run();
	    forever begin 
	         mem_common::mon2sbd.get(tx);
		     tx.print("mem_sbd_tx");
		     if (tx.wr_rd==1) 
			     mem[tx.addr] = tx.wdata;
		     else begin
		        if(tx.rdata==mem[tx.addr]) 
		          mem_common::num_matches++;
		        else mem_common::num_mismatches++;
		     end
		$display("num_matches = %0d",mem_common::num_matches);
		$display("num_mismatches = %0d",mem_common::num_mismatches);

		end
	endtask
endclass
