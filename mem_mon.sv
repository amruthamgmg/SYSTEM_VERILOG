class mem_mon;
  mem_tx tx;
  virtual mem_inf vif;
    task run();
	  vif=top.pif;
	   forever begin
	      //tx=new();
		  @(vif.mon_cb);
		    if (vif.mon_cb.valid_i==1 && vif.mon_cb.ready_i==1)begin
		         tx=new();
		         tx.wr_rd = vif.mon_cb.wr_rd_i;
		         tx.addr  = vif.mon_cb.addr_i;
                   if(tx.wr_rd==1)begin 
                       tx.wdata = vif.mon_cb.wdata_i;
		               tx.rdata =0;
		            end
		          else begin
		            tx.wdata = 0;
		             @(vif.mon_cb)
		               tx.rdata = vif.mon_cb.rdata_i;
		           end
				 mem_common::mon2cov.put(tx);
				 mem_common::mon2sbd.put(tx);
                 tx.print("mem_mon_tx");
		    end
       end
    endtask
endclass
