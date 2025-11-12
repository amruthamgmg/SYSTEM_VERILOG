class mem_bfm;
  virtual mem_inf vif;
  mem_tx tx;
     task run();
	     vif = top.pif;
		 forever begin 
            mem_common::gen2bfm.get(tx);
			mem_common::bfm_count++;
            drive_tx(tx);
			tx.print("mem_tx_bfm");
		 end
	 endtask
	 
     task drive_tx (mem_tx tx);
	     @(vif.bfm_cb)
		   vif.bfm_cb.wr_rd_i   <=  tx.wr_rd;
		   vif.bfm_cb.addr_i    <=  tx.addr;
		       
   		        if(tx.wr_rd==1)
		    	    vif.bfm_cb.wdata_i   <=  tx.wdata;
				else vif.bfm_cb.wdata_i <= 0;

		    	 vif.bfm_cb.valid_i   <=  1;
		    	 wait(vif.bfm_cb.ready_i == 1);
		                           
		        if(tx.wr_rd==0)begin
			         @(vif.bfm_cb)
			   //if (tx.wr_rd ==0)begin
		             tx.rdata <= vif.bfm_cb.rdata_i;
		         
				end
				else tx.rdata <= 0;
				
             @( vif.bfm_cb)
		        vif.bfm_cb.wr_rd_i <= 0;
		        vif.bfm_cb.addr_i <= 0;
		        //vif.bfm_cb.wdata_i <= 0;
		       
		        vif.bfm_cb.valid_i <= 0;
		       
	endtask

endclass

